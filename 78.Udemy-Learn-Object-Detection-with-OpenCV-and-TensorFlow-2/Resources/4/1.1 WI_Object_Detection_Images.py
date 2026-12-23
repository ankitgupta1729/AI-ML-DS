#!/usr/bin/env python
# coding: utf-8

# # WizInsights Object Detection In Images 
# Object Detection In Images 
# We are using the pretrained model

# # Imports

# In[111]:


#!/usr/bin/env python
# coding: utf-8

# In[63]:


#!/usr/bin/env python
# -*- coding: utf-8 *-*

# Copyright 2019

# Licensed under the Apache License, Version 2.0 (the "License"); you may not
# use this file except in compliance with the License. You may obtain a copy
# of the License at

#   http://www.apache.org/licenses/LICENSE-2.0

# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the
# License for the specific language governing permissions and limitations
# under the License.

__author__ = 'WizInsights by Nasrullah Mahar<nasr@wizinsights.com>'
__version__ = '0.2'
__routine_name__ = 'WI_Object_Detection_Images.py'
__doc__ = 'Object detection for Images'


# In[112]:


# TF_CPP_MIN_LOG_LEVEL set the environment logged level 
# 0 = all messages are logged (default behavior)
# 1 = INFO messages are not printed
# 2 = INFO and WARNING messages are not printed
# 3 = INFO, WARNING, and ERROR messages are not printed


# In[113]:


import numpy as np
import os
import six.moves.urllib as urllib
import sys
import tarfile
import tensorflow as tf
import zipfile
from distutils.version import StrictVersion
from collections import defaultdict
from io import StringIO
from matplotlib import pyplot as plt
from PIL import Image

os.environ['TF_CPP_MIN_LOG_LEVEL']='2'


# In[114]:


# Here we required since the notebook is stored in the object_detection folder.
sys.path.append("..")
from object_detection.utils import ops as utils_ops


# In[115]:


# To display the images.
get_ipython().run_line_magic('matplotlib', 'inline')


# In[116]:


#imports for object detection 

from utils import label_map_util

from utils import visualization_utils as vis_util


# # Preparing Model
# #Using the pretrained model - ssd_mobilenet_v1_coco_2017_11_17
# #Export any model export_inference_graph.py tool
# #Just need to point the new .pb file 

# In[117]:


# The pretrained model we need to download.
MODEL = 'ssd_mobilenet_v1_coco_2017_11_17'
FILE = MODEL + '.tar.gz'
DOWNLOAD_URL = 'http://download.tensorflow.org/models/object_detection/'

# Actual model used for object detection and Path to frozen detection graph. 
PATH_TO_FROZEN_DETECTION_GRAPH = MODEL + '/frozen_inference_graph.pb'

# Label strings which used for each box.
PATH_TO_BOX_LABELS = os.path.join('data', 'mscoco_label_map.pbtxt')


#Download the model 

opener = urllib.request.URLopener()
opener.retrieve(DOWNLOAD_URL + FILE, FILE)
tar_file = tarfile.open(FILE)
for file in tar_file.getmembers():
  file_name = os.path.basename(file.name)
  if 'frozen_inference_graph.pb' in file_name:
    tar_file.extract(file, os.getcwd())
    

#Load the tensorflow model into memory 
detection_graph = tf.Graph()
with detection_graph.as_default():
  od_graph_def = tf.GraphDef()
  with tf.gfile.GFile(PATH_TO_FROZEN_DETECTION_GRAPH, 'rb') as fid:
    serialized_graph = fid.read()
    od_graph_def.ParseFromString(serialized_graph)
    tf.import_graph_def(od_graph_def, name='')


# # Labeling and Map Loading
# 

# In[118]:


category_index = label_map_util.create_category_index_from_labelmap(PATH_TO_BOX_LABELS, use_display_name=True)

# utility function 
def load_image_into_numpy_array(image):
  (im_width, im_height) = image.size
  return np.array(image.getdata()).reshape(
      (im_height, im_width, 3)).astype(np.uint8)


# # Functionality - Object Detection in Images

# In[119]:


# We are using here 5 images and also use one direct download and 
#use it img1.jpb,img2.jpb,img3.jpg, img4.jpg, img5.jpg, img6.jpg
IMAGES_DIR = 'test_images'
IMAGE_PATHS = [ os.path.join(IMAGES_DIR, 'img{}.jpg'.format(i)) for i in range(1, 6) ]

# Size for images in inches direct output.
IMAGE_SIZE = (12, 8)

# inference for single image 
def run_inference_for_single_image(image, graph):
  with graph.as_default():
    with tf.Session() as sess:
      # Get handles to input and output tensors
      ops = tf.get_default_graph().get_operations()
      all_tensor_names = {output.name for op in ops for output in op.outputs}
      tensor_dict = {}
      for key in [
          'num_detections', 'detection_boxes', 'detection_scores',
          'detection_classes', 'detection_masks'
      ]:
        tensor_name = key + ':0'
        if tensor_name in all_tensor_names:
          tensor_dict[key] = tf.get_default_graph().get_tensor_by_name(
              tensor_name)
      if 'detection_masks' in tensor_dict:
        # Processing for single image 
        detection_boxes = tf.squeeze(tensor_dict['detection_boxes'], [0])
        detection_masks = tf.squeeze(tensor_dict['detection_masks'], [0])
        # We need to translate mask from box coordinates to image coordinates and get fit the image size.
        real_num_detection = tf.cast(tensor_dict['num_detections'][0], tf.int32)
        detection_boxes = tf.slice(detection_boxes, [0, 0], [real_num_detection, -1])
        detection_masks = tf.slice(detection_masks, [0, 0, 0], [real_num_detection, -1, -1])
        detection_masks_reframed = utils_ops.reframe_box_masks_to_image_masks(
            detection_masks, detection_boxes, image.shape[1], image.shape[2])
        detection_masks_reframed = tf.cast(
            tf.greater(detection_masks_reframed, 0.5), tf.uint8)
        # Adding the back batch dimension 
        tensor_dict['detection_masks'] = tf.expand_dims(
            detection_masks_reframed, 0)
      image_tensor = tf.get_default_graph().get_tensor_by_name('image_tensor:0')

      # executing the inference
      output_dict = sess.run(tensor_dict,
                             feed_dict={image_tensor: image})

      # all outputs are float32 numpy arrays, so convert types as appropriate
      output_dict['num_detections'] = int(output_dict['num_detections'][0])
      output_dict['detection_classes'] = output_dict[
          'detection_classes'][0].astype(np.int64)
      output_dict['detection_boxes'] = output_dict['detection_boxes'][0]
      output_dict['detection_scores'] = output_dict['detection_scores'][0]
      if 'detection_masks' in output_dict:
        output_dict['detection_masks'] = output_dict['detection_masks'][0]
  return output_dict


# # Output - For all Images

# In[120]:


for image_path in IMAGE_PATHS:
  image = Image.open(image_path)
  image_np = load_image_into_numpy_array(image)
  # Expand dimensions model expecting the sampe in format: [1, None, None, 3]
  image_np_expanded = np.expand_dims(image_np, axis=0)
  # Real object detection detection.
  output_dict = run_inference_for_single_image(image_np_expanded, detection_graph)
  # Showing the boxes 
  vis_util.visualize_boxes_and_labels_on_image_array(
      image_np,
      output_dict['detection_boxes'],
      output_dict['detection_classes'],
      output_dict['detection_scores'],
      category_index,
      instance_masks=output_dict.get('detection_masks'),
      use_normalized_coordinates=True,
      line_thickness=8)
  plt.figure(figsize=IMAGE_SIZE)
  plt.imshow(image_np)

