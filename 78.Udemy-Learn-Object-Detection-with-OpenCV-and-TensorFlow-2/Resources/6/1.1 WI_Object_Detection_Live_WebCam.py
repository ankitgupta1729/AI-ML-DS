#!/usr/bin/env python
# coding: utf-8

# # WizInsights Object Detection In Live Streaming Video 
# Object Detection In Live Streaming Video 
# We are using the pretrained model

# # Imports

# In[58]:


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
__version__ = '0.1'
__routine_name__ = 'WI_Object_Detection_WebCam.py'
__doc__ = 'Object detection for Live WebCam'


# In[59]:


try:
    import argparse
    import time
    import cv2
    import logging
    import json
    import gluoncv
    import matplotlib.pyplot as plt
    import mxnet as mx
    import numpy as np
    import requests
    import os
    import uuid
    import ftplib
except ImportError as error:
    print(error)


# # Log Information and Set Variables

# In[60]:


#log information
_log = logging.getLogger('object_detect')

#required variables
local_img_path = '/WizInsights/Courses/ObjectDetection/Code/images/'
ftp_user = 'devaccount'
ftp_pwd = '@dev786!'
ftp_server = '182.50.135.95'

#Object data to return 
data = {}


# # Argument Parameters

# In[61]:


#parse the arguments 
def parse_args():

    argp = argparse.ArgumentParser(description=__doc__)
    frm = argp.add_argument_group('Frames')
    frm.add_argument('-nf', '--num_frames', type=int, default=5,
                      help='Number of frames to run the demo for. -1 means infinite')
    return argp.parse_args()


# # Object Class Names

# In[62]:


#get the Class Names 
def get_object_classname(x, y):
   final_objects = []
   selected_objects = np.unique(np.asarray(x))
   class_names = np.asarray(y)
   selected_objects = selected_objects.astype(np.uint8)
   
   for idx in selected_objects:
       if idx != 255 : final_objects.extend(class_names[idx])
   data['name'] = final_objects[1]
   #print(json.dumps(final_objects))


# # Calculate the Object Size

# In[63]:


#calculate size of the object 
def get_object_size(x):
   final_objects_boxes = []
   selected_objects_boxes = np.unique(np.asarray(x))
   # We are calculating the width and height 
   width = x[0][2] - x[0][0]
   height = x[0][3] - x[0][1]
   #we are calculating the like area = width * height
   area = width * height

   data['width'] = float(width.asnumpy())
   data['height'] = float(height.asnumpy())
   data['area'] = float(area.asnumpy())
   #print("Area of the rectangle", area)
   if area < 40000:
       objcode = "small"
       data['size'] = "small"
   elif area < 60000:
       objcode = "medium"
       data['size'] = "medium"
   elif area > 60000:
       objcode = "large"
       data['size'] = "large"
   post_desobj(objcode, data["name"], data["picture"], data["area"], data["width"], data["height"])
   post_ftp_image()


# # Publish the Data to Server

# In[64]:



#post the object details with image to web service 
def post_desobj(a,b,c,d,e,f):
   url = 'http://dev.maharsol.com/objdet/adddesobj.php'
   data = {"code": a , "name": b, "picture": c, "area": d, "width": e, "height": f}
   params = {"code": a , "name": b, "picture": c, "area": d, "width": e, "height": f}
   requests.post(url, params=params, json=data)
   print("Data posted to database server successfully....")

#post the image through ftp to web server 
def post_ftp_image():
    session = ftplib.FTP(ftp_server,ftp_user,ftp_pwd)
    img_file = os.path.join(local_img_path , data["picture"])
    file = open(img_file,'rb')                  # file to send
    filename = data["picture"]
    session.storbinary('STOR ' + filename, file)      # send the file
    file.close()                                    # close file and FTP
    session.quit()


# # Main Function 

# In[65]:


#main function 
def main():
    #args = parse_args()

    # Load the model; we are using ssd_512_resnet50_v1_coco; we can try more
    network = gluoncv.model_zoo.get_model('ssd_512_resnet50_v1_coco', pretrained=True)

    # load the webcam handler; 0 for by default webcam of machine 
    cap = cv2.VideoCapture(0)

    #camera autofocus 
    time.sleep(1)

    #object list of the model 
    object_list = []
    object_list = list(enumerate(network.classes))
    

    #detected Object list
    detected_object_list = []
    
    #detected object box list 
    detected_object_box_list = []

    axes = None

    imgname = uuid.uuid4().hex[:6].upper()

    # number of frames used to perform the iterations for camera view 
    num_frames = 1
    #print("Number of Frames", num_frames)
    i = 0
    while i < num_frames or num_frames == -1:
        i += 1

        # load frame from the camera
        ret, img = cap.read()
        
        cv2.imwrite(os.path.join(local_img_path , "%s_detected.png"%imgname), img)
        cv2.waitKey(0)
        data['picture'] = "%s_detected.png"%imgname
        
        # image pre-processing
        img = mx.nd.array(cv2.cvtColor(img, cv2.COLOR_BGR2RGB)).astype('uint8')
        rgb_nd, img = gluoncv.data.transforms.presets.ssd.transform_test(img, short=512, max_size=700)
        
        # run the frame through network and get the classids, scores and bounding boxes
        class_IDs, scores, bounding_boxes = network(rgb_nd)
        
        #add the unique class_IDs of detected object list
        detected_object_list.extend(np.unique(class_IDs[0].asnumpy()[0]))
        #add the unique boundingbox of detected object list
        detected_object_box_list.extend(bounding_boxes[0])
        #print(len(bounding_boxes[0]))
        plt.cla()
        axes = gluoncv.utils.viz.plot_bbox(img, bounding_boxes[0], scores[0], class_IDs[0], class_names=network.classes, ax=axes)
       
        plt.draw()
        # pause the screen 
        plt.pause(0.001)
        
    #release the webcam before exiting the script 
    cap.release()

    # get the classes names which return the array of detected objects 
    get_object_classname(detected_object_list, object_list)

    # get the object sizes which return the xmin, ymin, xmax and ymax values for detected object 
    get_object_size(detected_object_box_list)
    
    #return Json object
    print(data)

if __name__ == '__main__':
    main()

