## 1. Introduction and Course Overview

1. Introduction and Course Overview
===================================

![1.png](./images/1.png)
![2.png](./images/2.png)
![3.png](./images/3.png)
![4.png](./images/4.png)
![5.png](./images/5.png)
![6.png](./images/6.png)
![7.png](./images/7.png)
![8.png](./images/8.png)
![9.png](./images/9.png)

Hello and welcome to our new course, Object Detection with OpenCV and TensorFlow. This course on object detection includes the following topics.

We will brief you with an object detection overview. We will perform the installation and environment setup. You will learn why OpenCV and why TensorFlow. Practically, you will learn object detection for images, object detection for videos, and object detection for live streaming videos with the webcam. So all these are the major components of this course.

What exactly will you learn in this course? First, a complete, brief introduction to object detection and its usage will be included in this course. We will perform the installation of all prerequisites to write the code for object detection on a Mac machine. Also, you will learn why we are using OpenCV for object detection, and you will learn why we are using the TensorFlow library for object detection. You will learn how to write and run the code for object detection in images. Also, you will learn how to write and run the code for object detection in videos, and we will do the same, writing the code for live streaming video with the webcam as well. Another thing which is very important in this course: we will write the code to get the object size and positioning in images, videos and live streaming.

Let's move forward. Why do you need to learn this course? It is very important to know about it. After learning this course, you will be able to work on projects that involve computer vision and virtual reality, and particularly you can work on the object detection sections of them. There are a lot of project examples where you can apply the skills which you will learn in this course: tracking objects, video surveillance, pedestrian detection, anomaly detection, people counting, self-driving cars and face detection. Ultimately, you will gain one saleable skill and add it to your resume, to maximize your chances of getting a good job in companies that are using these skills.

There are very big companies which are using this technology in their own products and their client products: Facebook, Amazon, Microsoft, Alibaba, IBM, Apple, Google and eBay. They are using similar technology to develop their products.

You can download all the resources of this course from this URL, and all the resources will be available on Udemy as well. So I hope you understood the introduction and overview of the course. I will be back with the next lecture, and we will move forward. Thanks for watching. Bye for now.

2. Overview of Object Detection
===============================

![10.png](./images/10.png)
![11.png](./images/11.png)
![12.png](./images/12.png)
![13.png](./images/13.png)
![14.png](./images/14.png)
![15.png](./images/15.png)
![16.png](./images/16.png)
![17.png](./images/17.png)
![18.png](./images/18.png)
![19.png](./images/19.png)

Hello and welcome. Today we will discuss a brief overview of object detection in our Object Detection with OpenCV and TensorFlow course.

What exactly will you learn in this lesson? What object detection is, its definition, and why we need object detection, the need for object detection. You will also learn about the applications of object detection. I will tell you about the ways to achieve object detection, and we will look through the OpenCV and TensorFlow short definitions. In this module you will set up the environment and perform all installations of the prerequisites; the installation will be in the next lecture. The rest of the things will be covered in the current lecture.

Let's move to what object detection is, its definition. Object detection is a computer technology related to computer vision and image processing that deals with detecting instances of semantic objects of a certain class, such as humans, buildings, cars, boxes and different objects, in digital images, videos and live streaming. In simple words, we can see object detection as a way to find the objects in images, videos and live streams. If we see the example, this is one image where there is a person's hand with a cell phone in it, and you can see how the code is working: it is detecting the cell phone and the person.

So why do we need object detection; what is the need for object detection in the current era? Basically, object detection is detecting the instances of objects from a particular class in an image, video or live stream. So the goal of object detection is to detect all instances of objects from a known class, such as people, cars, vehicles, faces, et cetera. As you know, advanced development is in progress on self-driving cars, and real-time object detection is massively used in a number of projects which are going on.

Let's see the applications of object detection. Tracking objects is a very important application currently, and we can use object detection for it. Video surveillance is also important from a security perspective and in a lot of other ways. Pedestrian detection, again, is a very good feature which is helpful in the self-driving cars functionality. Then anomaly detection. Also, we can count people in public places through the object detection functionality. Another one is self-driving cars, which itself is a huge implementation of object detection. Face detection is used on the security side for access control, and in a lot of other ways where object detection is applied. And there are many more applications as well.

So how do we achieve object detection; what are the ways of object detection? If we see the modern and current way of detecting objects, it is through deep learning, and TensorFlow is used in deep learning and machine learning as well. Viola-Jones is another way to achieve object detection. And you can also detect the objects through feature-based methods: SVM classification using HOG features is another way to detect objects. In our example, in our practice, we will use deep learning, and possibly Viola-Jones. So OpenCV is a very important part of this course.

So let's see the definition of OpenCV. OpenCV is a library of programming functions mainly aimed at real-time computer vision, originally developed by Intel, and it was later supported by Willow Garage and then Itseez. The library is cross-platform and free for use under the open-source BSD license. You can see the website, opencv.org, and download it from there. A lot of help is available on the website, and the official documentation of OpenCV is available there as well.

What is TensorFlow? TensorFlow is another big part of this course, which we use for object detection. TensorFlow is a free and open-source software library for dataflow and differentiable programming across a range of tasks. It is a symbolic math library, and it is also used for machine learning applications such as neural networks. You can see TensorFlow in detail at this URL, and you can also download it from there and get the installation instructions as well.

In our coming lecture, we will perform the installation and prepare the setup for development purposes. So thank you, guys. I'll be back with the next lecture.

## 2. Environment Setup - Installation

1. Environment Setup - Installation - Step-01
=============================================

![20.png](./images/20.png)
![21.png](./images/21.png)

Hello and welcome. We are going to proceed with the installation in this lecture. The installation will be covered in two lectures: one is step one, and the second one is step two. In step one, we will see how we can install Anaconda, how to create the environment, and how to install the dependencies. So let's move forward.

The first step is Anaconda. You just need to download Anaconda and install it on your machine. If we see here, from anaconda.com/distribution you can download Anaconda for your required machine; Windows, macOS and Linux versions are available. We are using a Mac, so we will just download it and install it. It's very easy to install; it's straightforward, just click on it. We have already installed Anaconda, so just click on Anaconda Navigator, and it will start opening, like this. Let's see the other commands until the application loads, because it is sometimes heavy, so it takes some time.

So now it's ready. These are the environments, as you can see. There are multiple environments already. We have created them for different purposes. tf_cpu is the one we can use now for our object detection coding, but I would like to show you the steps for how you can create the environment for yourself.

So here is the command: conda create -n tf_cpu pip python=3.6. Let's open the terminal and run conda create -n tf_cpu pip python=3.6. Then you see it is collecting the package metadata, and it will create the environment for us. This is a time-taking process; it will take some time, and then it will get ready. In the next step we will activate that environment and then install the dependencies as well, with these commands. So let's wait and watch for the completion of the creation of the environment. You can see that this is how it is creating the environment and fulfilling all the stuff which is required here. It's installing Python 3.6.9.

So now it has created the environment. To activate this environment, we need to run the command conda activate tf_cpu. So if you see here, now the environment is activated: tf_cpu. I would also like to show you in Anaconda Navigator: if we see here, it is loading the environments, and the environment which we created, tf_cpu, appears here. And in the terminal we can activate it like this.

So now let's move to the next step, which is the installation of TensorFlow in this environment. So: pip install --ignore-installed --upgrade tensorflow==1.9, in this tf_cpu environment. This again takes some time; it will collect TensorFlow 1.9 and then perform the installation. After the completion of this, we will go for the installation of the dependencies, including Pillow, lxml, Jupyter, Matplotlib and opencv-python, or you can install OpenCV from the menpo channel through this command as well. Again it will take time, and then the installation of TensorFlow will be completed, but the dependencies are the next step which we need to install as well.

Here there are some messages saying that things like jupyter-client and notebook are not installed, and we don't need them right now; we will install Jupyter Notebook later on. The packages like setuptools, protobuf, absl-py, Markdown, wheel, NumPy, TensorBoard and others are being installed, and it just takes some time. And here it shows our TensorFlow is successfully installed, with these details.

So let us move forward and install the dependencies. Here I'm just clearing the screen for your understanding. It is collecting the package metadata, and then you can see that it is solving the environment, and it will install the dependencies in this environment as well. And now it is successfully done: we have installed lxml. We will also use Jupyter, Matplotlib and OpenCV from menpo. Those packages are required in our coding, so we are installing them in our environment, so there is no need to install those libraries, packages and dependencies later on. We are installing all this stuff in one go.

And here, again, we need to install Jupyter Notebook, because we want to work in it as well. So here it is installing Jupyter. And for Matplotlib, in the next step, it is solving the environment and installing it; a lot of stuff needs to be installed, and now it's done. Then we need to run the Matplotlib installation. The installation is taking a long time; it depends on the resources, your machine specs, and the internet speed as well. It is again taking some time. Here we go. And now we need to run this command for the OpenCV installation.

So we have done the Anaconda installation, the environment creation, TensorFlow, and also the dependencies: Pillow, lxml, Jupyter, Matplotlib and OpenCV. Thank you, guys. I'll be back with the next lecture, and we'll move forward to step two. Bye for now.

2. Environment Setup - Installation - Step-02
=============================================

Hello and welcome. In installation step two, we need to download the TensorFlow models from this URL and save them into a folder. We need to create one folder with the name TensorFlow, which I have already created here in my WizInsights folder. This is the TensorFlow folder. And you just need to download the models from here. I have already downloaded models-master; when you extract it, the models folder will be created, and all the models will be like this.

Another thing is that we must download protobuf for the Mac, and we can download it from this URL, which I have already done; I'm showing you here, so you can download it from here: protobuf for Mac OS X. This is the version for 64-bit, and this is for 32-bit. You just need to download it; I have already downloaded it, and this is the download here with me. You can download the latest version of protobuf as well.

Now you need to extract this protobuf, and you just need to copy and paste the bin and include folders into the research folder, alongside the object_detection folder. You need to put the bin and include folders there. Then you need to move to this research directory, like this. And now you need to run this command, which compiles the protos: protoc object_detection/protos/*.proto --python_out=. I would like to show you what this command does: if you look in the protos folder, it has created all these Python files, the _pb2.py files, from the .proto files. These protos generated the Python files through this command.

Then you also need to export the PYTHONPATH as well. And if the above command does not work, then you can use this other command to set the path.

Now you just need to open Jupyter Notebook from this research folder, and it will open here: the Jupyter Notebook tool, where you can create the files and write the code, from here, with Python 3, or a terminal. So like here, you can write the code for object detection.

The installation is done, and we have successfully done all the steps. We will write the code in our coming lecture. These commands will be available to you, so you can perform all these steps as well. So that's it, guys. I'll be back with the next lecture. Bye for now.

## 3. Object Detection Workflow

1. Object Detection Workflow
============================

![22.png](./images/22.png)
![23.png](./images/23.png)
![24.png](./images/24.png)
![25.png](./images/25.png)
![26.png](./images/26.png)

Hello and welcome to today's lecture. We are going to discuss the workflow of object detection here in our course, Object Detection with OpenCV and TensorFlow.

The object detection principle: all object detection algorithms work in different ways, but they follow the same principle. So what is that principle? I will explain it to you here: the generic principle of object detection. First of all, we have the training data; suppose we have images of cars and vehicles, and those images are the training data. Then we perform feature extraction from the existing data. After the feature extraction, we perform the classification and identify the specific object; in our example right now, that specific object is a bike, a motorbike. So after the classification we get that result, and then we test the data and see the output: motorbike. So this is the generic principle of object detection.

I would also like to tell you here about the TensorFlow object detection workflow, which you can see here: how TensorFlow works. Suppose we have input data. We put that input data into the specific model, which creates multiple tensors from it in the model, and then we get the testing data, and ultimately we generate the output result of the object detection. So this is the workflow of TensorFlow object detection as well.

I hope you got the idea of the workflow. Let's move forward to the exercise of object detection in images, which we will do in the next module. Thank you, and bye for now.

## 4. Object Detection In Images

1. Practice Object Detection in Images
======================================

See the code [here](./1.ipynb)

Hello and welcome to our exercise for object detection in images. This is the Jupyter file, and the code is written in Python. This file is used for object detection in images. Before moving forward, I would like to tell you that we are using a pretrained model in this code.

This is pretty simple; this is just the information part: the Apache license for the Python code, and the author, version and routine name information here. In this cell, I'm just explaining the TF_CPP_MIN_LOG_LEVEL, the environment log level. If you set 0, then all messages are logged. If 1, then INFO messages are not printed. If 2, then INFO and WARNING messages are not printed. And if 3, then INFO, WARNING and ERROR messages are not printed. So we set the level to 2 for the logs.

And these are the import sections; it's very important to know about them. This is NumPy, and os. We are also importing six.moves.urllib; we are using urllib because we will download the models and some stuff. We are using sys, and also tarfile, because we will get the models in a compressed file format and then we need to extract them as well. We are using TensorFlow, which we have already installed; zipfile; collections; io; Matplotlib; and also Image from the PIL library. Here we are setting the os environment TF_CPP_MIN_LOG_LEVEL equal to 2.

And here, basically, this is required since the notebook is stored in the object_detection folder, so we are just appending the path. I would like to show you here: this is the file which we are seeing over here, and you can see this is the path, and it is saved in the object_detection folder. matplotlib inline we are using to display the images, so that they will be shown. And here we are importing the utils: label_map_util and visualization_utils. label_map_util is used to add the labels of the detected objects on the image.

Here we are preparing the model, using a pretrained model. We are using the ssd_mobilenet_v1_coco_2017_11_17 model. You can also export any model with the export_inference_graph.py tool, and then you just need to point to the new .pb file. If you see here, this is the model name and the file type, .tar.gz, and the download URL: we are downloading from download.tensorflow.org/models/object_detection. Then the path to the frozen detection graph: model/frozen_inference_graph.pb. And the path to the box labels: in the data folder, mscoco_label_map.pbtxt. I would like to show you these files here. If we see here in the data folder, there is the mscoco_label_map.pbtxt file. And in the model folder, after downloading, there will be the frozen_inference_graph.pb model; after downloading, it will look like this.

So here we are downloading the model. This is the URL opener, and the retrieve request from here. Then it takes the file names, and if this file name exists, it extracts that file into the current working directory. And here we are loading the TensorFlow model into memory: the detection graph. We are creating a tf.Graph, and a GraphDef, and here we are reading that file from the frozen detection graph path, loading the TensorFlow model into memory, and importing the graph definition here. So this is an important section from a performance perspective, for loading the TensorFlow model, since we are using a pretrained model.

So here, in this section, labeling and map loading: basically, label_map_util creates the category index from the label map, and we are passing the path to the box labels and use_display_name. And this is a utility function, load_image_into_numpy_array, which basically loads the images into a NumPy array. We pass the image, and we will call this function later on; I will show you how we use it.

So now here is the functionality, the object detection in images section. This section is very important, because the same functionality will be used for videos and live streaming as well. So here we are using five images, and we also use one direct download from here. I would like to show you these images which we will use here for testing; if we see, these are the images we will use for object detection, and the code will be executed on them. So here, IMAGE_SIZE is the size in inches for the direct output; this is the size at which the images will appear. This is the image directory path, and here we are basically building the image paths through the loop, from 1 to 6, that is, range(1, 6).

Then the inference for a single image. This is the function, run_inference_for_single_image, which basically is used for the core part. We pass the image and the graph; with graph.as_default, we get the session from TensorFlow, and we handle the input and output tensors as well. Here we get all the tensor names from it, and then the keys: num_detections, detection_boxes, detection_scores, detection_classes and detection_masks. These are the important keys which we use in the identification within the images. So here we are basically calling it and getting the default graph and the tensor by name. And then we are processing the images one by one, single image by single image; this process is applied to all images one by one.

So you can see that we are squeezing the detection boxes and detection masks. We need to translate the masks from box coordinates to image coordinates and fit them to the image size. Here the detection boxes and then the detection masks are sliced, and then we use reframe_box_masks_to_image_masks to get the reframed masks, and then threshold them. Then we add back the batch dimension, get the image tensor, and execute the inference here with sess.run and the feed dictionary, and that generates the output. All outputs are float32 NumPy arrays, so we convert the types as appropriate here, set all these values, and return them as the output dictionary. So this is the functionality.

And output for all images: this section basically generates the outputs for all images. So for each image path, we open the image, and then load the image into a NumPy array; we are using the utility function here. Then we expand the dimensions, since the model expects the shape in the format [1, None, None, 3]. Then we need to run the inference for a single image. We have the loop over the number of images, and we are calling run_inference_for_single_image, passing the expanded image and the detection graph. Then we show the boxes on it, with visualize_boxes_and_labels_on_image_array, passing the output dictionary, the category index, the line thickness and so on, and then we set the figure size and show the image.

So let's execute the code. Here I clear the output, and now we need to run all these cells. It will take some time, and then it will show the output to us. Here we go; we see the output like this. If we see here, it detected the laptop, the person's hands, so it detects the person, and the cell phone. It detected the dog; and here, if we see, a dog and a cat, something like that. And this is the person, but it could not detect the dog here. If we see here, in this one it detected the person, and this dog was detected.

So this is our code for object detection in images, and you can use it. Thank you, and bye for now. I'll be back with the next lecture.

## 5. Object Detection in Videos

1. Practice Object Detection in Videos
======================================

See the code [here](./2.ipynb)

Hello and welcome to this lecture of WizInsights: object detection in videos. The code is pretty much similar to the object detection in images, as we can see. Our code converts the video into multiple images, and the same logic executes as for images. So let's move forward and see what the code is and how it is working.

This is WizInsights Object Detection in Videos. The import section is pretty much similar to the one for images. Here we are using OpenCV, cv2, which is already installed. That is the extra thing which we are using over here, because cv2 will be used for capturing the video and converting it into multiple slices of images. So if we see the import section, the whole import section is the same except this cv2.

So here we are calling the cv2.VideoCapture function and passing the video which we need to process in our code. I would like to tell you that this video must be in the same directory where you are using it, or you need to provide the path for the specific video which you want to pass to it. This is the same code as before: it's required since the notebook is stored in the object_detection folder, so we are appending it to the path. Then displaying the images inline, and these are the usual functions for visualization and the label maps.

Preparing the model: we are using the same pretrained model which we used before. Here we are using the ssd_mobilenet_v1_coco_2017_11_17 model. This is the same model download file here, the actual model used for object detection is frozen_inference_graph.pb, and also the label strings which are used for each box are already here. So, download the model: this is the same code which we used in the last lecture. And this is the same code to load the TensorFlow model into memory as well.

Here is the labeling, and this is the same code for the path to the box labels and use_display_name as true. And here you basically reshape the images as per the width and height of each image; this will be used at the end, when we convert these images into NumPy arrays.

So here is the functionality, object detection in video. This is the same run_inference_for_single_image function which we discussed in our last lecture as well; absolutely the same. So you just need to copy and paste it here and then move on.

So here is the output for objects in videos. This is important: here there is a little bit of change in the logic. Here we will loop through the video. We are reading from cap, the video capture, and we get the image, image_np. Here we are expanding the dimensions, since the model expects that shape, with axis zero, and then we are calling run_inference_for_single_image with the image which we read from the frames, passing it in, and then passing the detection graph. And then here, visualize_boxes_and_labels_on_image_array: we are passing that image and the detected boxes, classes and scores. These are the three things which we are basically showing on the detected object. The score is the accuracy: how sure and how accurate the detection is. The detection class is basically the name of the object, which is defined in our label map text file, for understanding. And the detection boxes are the boundaries which we draw around the detected objects. This is the same logic. And here we are passing the instance masks, use_normalized_coordinates, and the line thickness; you can decrease or increase it as per how thick a border you are looking for.

So here, cv2.imshow: we are calling this image show function, which will show the resized image, with the detected objects, and you can exit the program simply with the q key.

So there are multiple videos which we will run through this code, and you will test the functionality. If I show you here, this is the Paris.mp4 file, which we already put into the folder. And if you see here, there are a number of MP4 files we have, such as Bike.mp4, Paris.mp4 and Cars.mp4. Before selecting it, I would like to show you how the video looks. So we are going to select Cars.mp4 here and then run through the code. The code will run in a Python window, and you will see the frames and the image with the objects detected in the video shown on it. It takes some time for processing, and then you will see the output.

Yeah, here the output is generating. So here is the car: fifty-seven percent. Car, fifty-eight percent. Car. It is showing a cell phone and a car: eighty-five percent, it looks like a cell phone, and now it's ninety-one percent. And sixty-nine percent, it looks like a car. And also, if you see here, it is detecting automatically, because here it is reading through the video frame by frame and detecting the objects. Now it's showing car at fifty-nine percent, and cell phone at 60 percent. Now it's car at 70 percent, and the car is moving, and car at 51 percent; it's showing a car. So in this way it will detect the objects from the video. The performance depends on your machine, how fast it is. So in a similar way we can detect the objects.

I will select another video and then show you the output. Suppose we have this video, Bike.mp4; we just need to set it, so here we are going to run it. It's processing, and it will show you the video. Here we are waiting for the output, and it will appear shortly. So here, if we see, in this video it detects the person and the bicycle as well. Here it is detecting the bicycle, and then the person again. So this is how our code works.

So I hope you got the idea about object detection with videos and images as well. We will move forward with live streaming object detection, and we will get the size of the object and also its position, and also we can directly display all this detection on a web application as well, through RESTful APIs. So that's it. I'll be back with the next lecture, and we will move forward. So thank you, and bye for now.

## 6. Object Detection in Live Streaming Videos with WebCam

1. Object Detection In Live Streaming - Part-01
===============================================

See the code [here](./3.ipynb)

Hello and welcome. We are here in the lecture for WizInsights object detection in live streaming video practice. Here I'm changing the code a little bit, and you will see the changes in the code as well.

So this is a similar header: the author's name, the version, the routine name and the doc. The imports are a little bit different from the previous ones. If we see here, we are importing argparse: if we want to pass some arguments to our code, then we can use this. Also time, cv2, logging, and json. JSON is used because we want to create the output of the detected object and create a JSON object for it at the end. And we are using GluonCV, the GluonCV pretrained model. If I show you from here, this is GluonCV with MXNet, and the official documentation; all the installation processes are here, so you can install it as well, and you can download the pretrained SSD models from here. We will use SSD 512 ResNet50 v1, and there is also a VOC version of it. Also, you can use SSD 512 MobileNet as well. So these are some of the faster pretrained SSD models which you can use.

The other things: Matplotlib we are using, and we are importing MXNet as well, and requests, os, and uuid. uuid we use basically to generate unique names for the detected images from the video. And then ftplib, for FTP access, to publish the images to a specific website through FTP.

Then the log information and set variables. Basically, this is the logger we are using for the object detection, and the local image path. When we detect objects, we save the images locally through this path, and then we will use the FTP information to publish these images to the server. And here we are just creating the object data to return: the variable to which all the data will be added.

Then the argument parameters. This is the number of frames, which is an optional parameter. The default is 5, and if you pass the parameter through the command prompt or in the code, then it will read up to that number of frames for the demo; otherwise, by default, it will automatically take 5.

Another function, which is very important, is the object class names. This is a custom function written to get the class names, and we are passing two parameters. We declare the final objects array and the selected objects. The selected objects are the unique elements of x, the array of detected elements, and these selected objects are converted to an unsigned integer type. Then, for each index, we extend the final objects with the class names. So we are passing the class names to it, and that is how we look up and assign the particular class to the object in this function. Then we add the name into our data object, and set it to final_objects[1], the top object. You can also print it as JSON and see what the final objects are, what object class name was detected.

There is also another function to calculate the object size. Again we are passing the object, and we are basically calculating the size of the object. So here are the final object boxes, and again we generate a NumPy unique array from what is passed in. We calculate the width and height of the object, and on the basis of the width and height we can calculate the area of the object. So we define the width, height and total area, so that we can categorize the object size. Here, suppose we have set 40,000 and 60,000 pixels for the object size: if the area is less than 40,000, then it is small; if it is less than 60,000, then it is medium; and if it is greater than 60,000, then it is large. You can write custom logic for that as well, and you can calculate the size and set the ranges as you need.

And then here we are calling post_desobj to post this object's details: the object code, name, picture, area, width and height. And also here we are posting the image to the FTP server as well. So this is basically calculating the size, and then we are posting the data through these. These two functions are written below; I will explain them in the coming lecture. So thank you, I'll be back with the next lecture, and we'll move forward and continue the code exploration.

2. Object Detection In Live Streaming - Part-02
===============================================

See the code [here](./3.ipynb)

Welcome back. Let's continue the code from the last point. Here are these two methods to publish the data to the server.

So here is post_desobj, which posts the object details with the image to the web service. We are passing these six parameters. These are the parameters used for code, name, picture, area, width and height, and we are passing them to this URL; the data will be these, and the params will be these as well. So we are passing them through requests.post to this URL. Here, basically, the web service has been written to add these values into the database and save them, and then you can use them.

And here, this function is basically for when we want to push the images through FTP as well, from the Python script. So we are using ftplib, with the FTP username and password information we have, the local path, and the picture name. We build the path and we pass it through FTP: it opens the session, opens the file, and this is the file name. And now session.storbinary: basically, this is sending the file to the server, and then closing the file, and also quitting the session after the image is posted successfully.

This is the main function. Here in the main function there is args = parse_args(); if we just uncomment it, then parse_args will be called, and whatever arguments we pass will work here in that way.

Here we are loading the model; we are using ssd_512_resnet50_v1_coco, and you can try more as well. I showed you these pretrained SSD models earlier, and you can download one directly through gluoncv.model_zoo.get_model with the model name and pretrained=True; it will automatically download the pretrained model for you, to use in the code.

Then we load the webcam handler for the default webcam. Here, in cv2.VideoCapture, we are passing a zero parameter, so it will automatically use the built-in webcam of your machine. If you want to use an external camera on a USB port, then you can select one, two, three, four or five, as per the port you use, and you can capture the video from that as well.

Here, for the camera autofocus, we are sleeping for some time, so that the camera can autofocus on the object. And these are helper objects. The object list is basically network.classes, all the class names which are available for this pretrained model; we are enumerating them and creating the object list. This is the detected object list; it is also a helper array. And this is the detected object box list; this is also a helper. And axes is a helper variable which we are setting to None; it will be used later on.

And here we are creating a unique image name with the help of uuid4, taking the first six hex characters in upper case. This will be used as the image name for the images which will be created; I will show you the detected image later on, when we execute and run this code.

The number of frames: here we are passing one by default. If you pass the arguments, then it will be defined by them, so you can set it to two, three or five, as per your need. With more frames, like two thousand, it will take more time, and it will generate the frames and process them through your loop.

So this is the logic which will run through our loop. Here we are loading the frame from the camera with cap.read, and we are writing the image to the local image path which we have already given above, with the image name plus _detected. It will save this image locally. And the image name we get from above as well; we will use this image name when saving it here. data['picture'] is the image name with _detected.png. So we pass this image name to our data object's picture, so it will be used with the same name.

And here is the image pre-processing; this is the functionality. Basically, the image is converted into an MXNet array with cv2.cvtColor, using cv2.COLOR_BGR2RGB, and then we use GluonCV, which transforms it through the SSD transform_test preset and shrinks its size as well, like this. Then we run the frame through the network and get the class IDs, scores and bounding boxes. These we get through this network.

Then the unique class IDs for the detected object list. Basically, when we are detecting the objects, there are a lot of detections in the scene, so to make it accurate we keep the unique objects; we use this to avoid repetition of the objects. And we add the bounding boxes to the detected object box list as well. Here we are printing the length; that was just for testing purposes. And here we are just plotting the boxes which have been created: we plot the boxes on the image with the scores, alongside the class names, and then draw, and then plt.pause, to pause the screen for one millisecond, just to show it.

And after detecting and showing it, we are releasing the camera. Here we are calling these two methods. To get the class names, we are passing the detected object list and the object list, the list of all class names, so we are just assigning those names. And here we are getting the size of the object, which uses the xmin, ymin, xmax and ymax values for the detected object. So we are calculating the width and height, and then categorically assigning it as small, medium or large. And here we are printing the data object. And here we are calling main. I will be back with the next lecture, and we will run the code and execute it, and you will see the output. Thank you, and bye for now.

3. Object Detection In Live Streaming - Part-03
===============================================

See the code [here](./3.ipynb)

Let's execute the code and see how it is detecting the objects. Currently the web page with the detected objects is loading like this. So let's see. Let's execute the code, show it the object, and see what it detects.

If we see here the output, it says "Data posted to database server successfully", and it's detecting this; let's see what it looks like: a stop sign. It's saying that the object detected is a stop sign. The image posting takes some time; the image will be uploaded successfully and it will appear on the web. Here we just need to wait for the complete execution of this and the posting, and then the JSON object will appear. So let's wait and watch. If we see here, this is the picture of this object: the name is stop sign, with this width, this height, this area, and the size is large. So if we see here, it is loading the image which has been detected, as well as the previously detected objects, like a book and a cell phone.

Let's clear it and then execute the code again, and we need to check the output of the code again for another object. If we see here, now it detected a remote control, and the probability of that, the score, is 0.68, so 68 percent, that it is the remote. It also detected a cell phone as well. This looks like a cell phone, and it's the same object, but it's showing both. So these are the detections: it detected the cell phone as well, showing remote and cell phone, both covering the same object; this object was detected twice.

So this is how this code works, and we can see it appear on the web as well: saving it and showing it on the web. So this is the execution of this code. As your exercise, you can write the API code for saving the data on the web and in the database, and showing it, like I'm showing you the output. Here, the remote is the top layer and behind that is the cell phone. This is the width; the score is higher for the remote. And this is the height, this is the area, and the size is large.

So thank you, and bye for now. I hope you enjoyed this course.

