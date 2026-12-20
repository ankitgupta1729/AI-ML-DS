## 1. About the Program

1. Course Introduction
======================

![1.png](./images/1.png)
![2.png](./images/2.png)
![3.png](./images/3.png)
![4.png](./images/4.png)
![5.png](./images/5.png)
![6.png](./images/6.png)
![7.png](./images/7.png)
![8.png](./images/8.png)
![9.png](./images/9.png)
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
![20.png](./images/20.png)
![21.png](./images/21.png)
![22.png](./images/22.png)

Hello all! A warm welcome and a hearty congratulations for choosing this innovative and important technical course on Computer Vision. This will lay a great foundation for the studies of robotics and artificial intelligence. I am Prady, a seasoned robotics engineer from Prag Robotics Pvt Ltd, a center of excellence for studies in robotics, artificial intelligence and data science. Prag has established RoboLab 4.0, the ultimate technical lab equipped with all essential equipment, software and hardware to conduct industry-aligned tech-skill programs in various education institutions.

Year after year, trained and groomed thousands of engineers to develop their careers into robotics and artificial intelligence with terrific hands-on experience, both practically and logically. Also, train the working professionals for their career upgradation in technical aspects. I will be a coach and companion throughout this journey of learning computer vision technology. Now, let us understand the resemblance between human vision and computer vision.

We humans use vision sensors, our eyes, to see the world. An inverted image is formed in our retina and the optic nerve carries this to the brain. Here, the image is processed and we are able to recognize people, object and images like the ones you saw previously. This helps us navigate through obstacles and in day-to-day life. Now, considering machines, we will be using cameras and image capturing devices such as vision sensors. These will act as window to the world for them.

Similar to our brain, we will have processes running in the machines to get them to understand the world. Computer vision is an interdisciplinary field with a wide range of applications from object detection for identifying urban vehicles and humans. Autonomous cars to detect lane changes and image recognition using machine learning in mobile applications for faces, currency and more. Computer vision operations can also be applied on live feed from our default cameras or external ones.

The core topics of computer vision are image processing, feature extraction, image segmentation to morphological matching, motion detection and more. During this journey, we will be working with your own images and videos in addition to our resources which have been uploaded along with the respective topics. In this course, we will be using OpenCV in Python. OpenCV is one of the widely used tools for computer vision and as we all know, Python is one of the most popular programming languages.

Finally, let us understand the takeaway from this course. You will be getting hands-on experience in programming for the topics taken. You will be able to type along with me while I explain the codes. You will have sequence of quizzes after each module in a self-assessment format, which will reiterate what you have learnt and ensure the knowledge gets stored in your mind. Of course, needless to mention, you will have to take all the quizzes to obtain the course certificate.

At the end of each practical lecture, we will have activities which will give you more hands-on experience and impart the lecture topics. Last but not the least, at the time of completion, you would have laid a strong foundation of OpenCV, enabling you to spread your wings and glide into the fields of computer vision. Now, let us explore and experience all these features in our upcoming lectures. Thank you and see you in the next lecture.

2. Course Outline
=================

![23.png](./images/23.png)
![24.png](./images/24.png)
![25.png](./images/25.png)
![26.png](./images/26.png)
![27.png](./images/27.png)
![28.png](./images/28.png)
![29.png](./images/29.png)

Now, let's have a look at the course overview to understand what we are going to be learning in this course. Module 1 is going to be Introduction to Computer Vision. Here we are going to understand what is computer vision and have a look at different tools and applications of computer vision. In the second module, we will have a look at software installation. Here we will have a look at different softwares and the different tools that are needed in our system in order to work with computer vision.

Module 3 is going to be Fundamentals of OpenCV. Here we will have a look at basic operations of computer vision using the tool OpenCV. Reading images, loading videos, image resizing, a few basic operations which can be carried out using the tool OpenCV. In module 4 and module 5 are going to be on image processing. Here we will have a look at image manipulation and arithmetic operations. We will understand what are these operations and the different types of operations that can be carried out in computer vision.

Module 6 is going to be on edge detection. We will understand what is edge detection and how to carry out edge detection using OpenCV with hands-on experience. Module 7, we are going to have a look at morphological operations. We will understand what is morphological operations and have a look at how to work with morphological operations in computer vision with the tool OpenCV. In module 8, it is going to be image thresholding and filtering. First we will have a look at image thresholding.

We will understand what it is and the different operations that can be carried out. Then we will be working on image filtering. We will again understand what is image filtering and have a look at filtering operations which can be done on images. Module 9 is image segmentation. Over here, we will understand what is image segmentation and have a look in order to implement cluster-based segmentation in computer vision. Module 10 is going to be feature extraction.

Here we will have a look at feature extraction and have a look at the implementation of template matching and feature matching using HOG. In module 11, we will have a look at motion detection. Here we will understand what is motion detection and the implementation of sparse optical flow and dense optical flow will be understood. The 12th module is going to be a project. Here we will be touching upon all the previous modules we have learnt and using this knowledge in order to implement a particular task.

Now, without further ado, let's dive into the first lecture of computer vision with OpenCV. Thank you. See you guys in the next lecture.

## 2. Introduction to Computer Vision

1. What is Computer Vision
==========================

![30.png](./images/30.png)
![31.png](./images/31.png)
![32.png](./images/32.png)
![33.png](./images/33.png)
![34.png](./images/34.png)
![35.png](./images/35.png)
![36.png](./images/36.png)
![37.png](./images/37.png)
![38.png](./images/38.png)
![39.png](./images/39.png)
![40.png](./images/40.png)
![41.png](./images/41.png)
![42.png](./images/42.png)

Hello, everyone. Welcome to the first module of this course. In this lecture, we will have a look at what is computer vision. There is a very common saying, a picture is worth a thousand words. To be honest, my professors used to say drawing a technical image is always worth more than writing pages of explanation. I always wondered what they were talking about and why. this saying is so popular with everyone. An image contains so much information that we can extract and understand more than a detailed report.

So, when it comes to computer vision, these are the different segments which are present in it. Image processing, neuroscience, optics, mathematics, system architecture, cognitive services, algorithms, robotics, information retrieval, and machine learning. So, in computer vision, there are four steps. The first step is acquisition. This is nothing but getting images from the real world and these images are gotten based on the situation or the application.

The second step is processing of an image. This way, we can clean up the image and even apply operations based upon the need. The third step is analysis. Here, we will be having a look at the output of the image after processing. This is to identify and understand the different aspects of information we have gotten from this image. The last step is decision. So, over here, after the analysis of the information, we will have to come to a solution or a decision on what must be done in that particular situation.

So, at this point, let us have a quick understanding of image recognition and how it works with us, that is, human beings. So, first, we will have the input of our image. The input for us will be our eyes. This is a sensory device or organ which is responsible for capturing images of the environment. The next step is to interpret the image. For this, we will be processing the image using our brain. This is the interpreting device or organ which is responsible for understanding the image content.

Now, thanks to this, we can understand the output image. And, using the example you guys see on your screen, we are able to identify apple, orange, banana from the image. So, this is how humans see and identify an image. Now, let us understand how machine recognition process works. There are three steps over here. The first step is image capture. The second is image processing. And finally, recognized image. So, let us now have a look at these steps individually.

The first step is image capturing. This uses a sensing device. These devices capture a given input. It will capture all the data it can. These sensing devices can be like a camera or a sensor-based system. The next step is to process this image. So, the captured image is sent to an interpreting device which can extract the features, compare it with other details and clean the image up. The final step is a recognized image. After all the processing, the computer or machine will give us the output from the database.

In our case, the output for the example we saw before is, Bowl, Orange, Apples, Banana, Grapes, etc. Thank you. See you guys in the next lecture.

2. Applications of Computer Vision
==================================

![43.png](./images/43.png)
![44.png](./images/44.png)
![45.png](./images/45.png)
![46.png](./images/46.png)
![47.png](./images/47.png)
![48.png](./images/48.png)
![49.png](./images/49.png)
![50.png](./images/50.png)
![51.png](./images/51.png)
![52.png](./images/52.png)
![53.png](./images/53.png)
![54.png](./images/54.png)
![55.png](./images/55.png)
![56.png](./images/56.png)
![57.png](./images/57.png)
![58.png](./images/58.png)
![59.png](./images/59.png)
![60.png](./images/60.png)
![61.png](./images/61.png)
![62.png](./images/62.png)
![63.png](./images/63.png)
![64.png](./images/64.png)
![65.png](./images/65.png)
![66.png](./images/66.png)
![67.png](./images/67.png)
![68.png](./images/68.png)
![69.png](./images/69.png)
![70.png](./images/70.png)
![71.png](./images/71.png)
![72.png](./images/72.png)
![73.png](./images/73.png)
![74.png](./images/74.png)
![75.png](./images/75.png)
![76.png](./images/76.png)
![77.png](./images/77.png)
![78.png](./images/78.png)
![79.png](./images/79.png)
![80.png](./images/80.png)
![81.png](./images/81.png)
![82.png](./images/82.png)
![83.png](./images/83.png)
![84.png](./images/84.png)
![85.png](./images/85.png)
![86.png](./images/86.png)
![87.png](./images/87.png)
![88.png](./images/88.png)
![89.png](./images/89.png)
![90.png](./images/90.png)
![91.png](./images/91.png)
![92.png](./images/92.png)
![93.png](./images/93.png)
![94.png](./images/94.png)
![95.png](./images/95.png)
![96.png](./images/96.png)
![97.png](./images/97.png)
![98.png](./images/98.png)
![99.png](./images/99.png)
![100.png](./images/100.png)
![101.png](./images/101.png)
![102.png](./images/102.png)

Hello everyone. In this lecture, let us have a look at the different applications of Computer Vision or CV. We will be having a look at the six trending applications. The first application is the field of robotics. As you guys can see on your screen, almost all robots has a camera installed in it now. This helps us in basic object detection, obstacle avoidance and to recognize places or people. The next application is self-driving cars. This is a booming field thanks to Tesla.

CV is used in this to basically understand the surroundings and for key usages such as lane detection for movement, object or pedestrian tracking and for geo-tracking. The next application is medical imaging. This is another field where CV is wildly used. Here, CV is used to detect tumors and can even detect any irregular growth that seems to be present but cannot be detected by the human beings. This helps us reduce the time and pressure to give the reports to the patient.

It can even be used in nuclear medicine for remote radiation therapy. My favourite application is facial recognition. Using CV, we are able to match the facial features from a camera to a database. This way, we can track a person or even find someone. Most organizations have started to implement this for their employees' attendance, the in and out time and mainly used to restrict random people from entering the premises or the offices. The next application is machine vision.

Here, CV is used in the shop floors and wherever we have machines with a camera. This is used to check the different packages and also what process each of the machines are doing. This helps us check the flow of work and mainly used in inspection of quality of products. Last but not the least is the field of surveillance. Using CV, we are able to track and make sure all the rules are being followed by everyone. This is something which is very important in the current world situation and scenario.

Apart from this, detection of trespassing and threats can also be found. CV is used in almost all fields nowadays. So, why don't you guys go ahead and start exploring to find some more interesting applications other than the six we have mentioned over here. Thank you. See you guys in the next lecture.

3. Difference between Computer Vision & DIP
===========================================

![103.png](./images/103.png)
![104.png](./images/104.png)
![105.png](./images/105.png)
![106.png](./images/106.png)
![107.png](./images/107.png)
![108.png](./images/108.png)
![109.png](./images/110.png)

Hello everyone. In this lecture, we will understand the difference between Computer Vision, i.e. CV, and Digital Image Processing, i.e. D.I.P. Let us first see what happens in D.I.P. In general, some processing operations are applied to images. The output received will be a transformed image. For example, let us take this image. Image X is our input image. After some processing operations have been applied to it, the output is image Y. But the image transformation stops here.

There is no other processing operation that can be carried out on the image. That is, no other image processing operation can be carried out on image Y, the output image. Now, let us have a look at what happens in Computer Vision. Here, our input or source is either an image or a video format file. These source files can be original files or transformed files from different operations. The goal of these operations is to be able to interpret the image to the maximum capability.

So, for that, we will have to extract the information from the image to understand what is happening. In these operations, image processing is involved. But, it is not the primary objective of CV. Thank you. See you guys in the next lecture.

4. Tools for Computer Vision
============================

![111.png](./images/111.png)
![112.png](./images/112.png)
![113.png](./images/113.png)
![114.png](./images/114.png)
![115.png](./images/115.png)
![116.png](./images/116.png)
![117.png](./images/117.png)
![118.png](./images/118.png)
![119.png](./images/119.png)
![120.png](./images/120.png)
![121.png](./images/121.png)
![122.png](./images/122.png)
![123.png](./images/123.png)
![124.png](./images/124.png)
![125.png](./images/125.png)
![126.png](./images/126.png)
![127.png](./images/127.png)
![128.png](./images/128.png)
![129.png](./images/129.png)
![130.png](./images/130.png)
![131.png](./images/131.png)
![132.png](./images/132.png)
![133.png](./images/133.png)
![134.png](./images/134.png)
![135.png](./images/135.png)
![136.png](./images/136.png)
![137.png](./images/137.png)

Hello everyone. In this lecture, let us understand the different tools used for CV. There are different libraries and tools like OpenCV, TensorFlow, OpenVINO, MATLAB, Amazon Rekognition, etc. that can be used for computer vision. There are multiple operations that can be done using these functions, modules, and operations present inside these libraries and tools. Now, let us have a glimpse at the different operations that can be carried out in CV.

The first operation, Image Enhancement. This is a filtering operation where the image quality is improved using different operations such as noise removal, sharpening, and brightening, etc. Next, we have Image Restoration. This is able to estimate original image from a degraded data or an image like you see on your screen. It is used to improve the appearance of an image also. Morphological Process: This is a procedure to process the image based on the shapes.

It is used to extract image components based upon representation and description of the shape in an image. Image Segmentation. This is the process of partitioning an image. We will be creating a pixel-wise mask for all the objects present in the image. The process can be split into two parts. The first being semantic segmentation. The second being instance segmentation. Next, we will look at feature matching. This process is to detect a specific target in a cluttered scene.

This will help us focus on a single object instead of multiple objects. It can also be used to extract some features from a given object from multiple angles. Image Recognition. This process is used to detect or identify objects or features. It can assign label to objects based on their description. There are a number of algorithms for this process. I will now name a few of them. OCR, Pattern Matching, Face Recognition, and License Plate Matching. Now that you have seen a glimpse at the different operations that are that can be done.

Let us now have a look at what is OpenCV. This is an open source library which is available to everyone. This library is mainly used for computer vision and image processing. These we will be seeing in the upcoming lectures. This library was originally written in C or C++. But we shall be using this library in Python. Thank you. See you guys in the next lecture.

## 3. Software Installation

1. Installing Anaconda Distribution
===================================

![138.png](./images/138.png)
![139.png](./images/139.png)
![140.png](./images/140.png)
![141.png](./images/141.png)
![142.png](./images/142.png)
![143.png](./images/143.png)
![144.png](./images/144.png)
![145.png](./images/145.png)
![146.png](./images/146.png)
![147.png](./images/147.png)
![148.png](./images/148.png)
![149.png](./images/149.png)

Hello everyone. In this lecture, we will have a look at how to install anaconda distribution in our systems. Let us first understand what is anaconda distribution. Anaconda is an open source software which is easily installable in any operating system. It is used for multiple Python based programs. When installed, we will have over 250 packages present in our system and more than 7000 packages made available to us. The following steps is focused on installing the distribution for Windows 10 OS.

In case you are using a Mac or a Linux based computer, the installation process will be a bit different. Let us now start the installation process. To install anaconda distribution in Windows, let us first identify the bitrate of our computer. To do this, let us right click on Windows and select System. An about page will now open up and we can see the system type information right below the device specification heading. As you can see on your screen, my computer is a 64-bit operating system.

Now that we have identified the bitrate of my computer, in the web browser, let us search for anaconda download. I will click on the first link which is generated due to the search, which is individual edition anaconda. This will open up another page for us. I will now click on the download button present here and choose to download the 64-bit graphical installer. Once the .exe file has been downloaded, let us double click and run the file. Let us follow the steps presented on the screen for installation.

We do not need to do any changes during this process. As you can see, I am not even changing the destination folder. We will have to click on Install to go ahead and start installation. Even after installation, we have to continue following the steps till the finished page has occurred. Congratulations! We have now successfully installed anaconda distribution in our computer. Thank you and see you guys next lecture.

2. Handling Jupyter Notebooks 1
===============================

![150.png](./images/150.png)
![151.png](./images/151.png)
![152.png](./images/152.png)
![153.png](./images/153.png)

Hello everyone, welcome back. In this lecture, we will have a look at the user interface of Anaconda Navigator. Now, using our start menu, let us open up our Anaconda Navigator. This will be the first time we will be opening it, so this process may take a minute or two. During this process, you will see multiple command prompt windows opening and closing. After Anaconda Navigator has opened up, the first page we will be seeing is the home page. In the home page, we will be able to see all the software that is present in the Anaconda Navigator.

The first software we are interested about is Jupyter Notebook. This is what we will be using to learn Python programming. We will return to this Jupyter Notebook in the next lecture. The next software we are going to see is called Spyder. Full form, Scientific Python Development Environment. This is used for scientific programming as the name suggests itself. It integrates advanced editing, analysis, debugging tools with advanced scientific packages. Now, you will see three more softwares that haven't been installed by default in the Anaconda Navigator.

These are optional and can be installed by the user. The first two softwares, Glueviz and Orange 3 are used for data visualization. RStudio uses the programming language R and is used to create more productive programming languages. On the left hand side, right below Home, you can see other tabs such as Environment, Learning and Community. You can go ahead and explore these three tabs on your own. But I will explain to you what is Environment. Environment is used to create multiple versions of Anaconda Navigator within your system.

You can use this for different purposes. Thank you guys. See you in the next lecture.

3. Handling Jupyter Notebooks 2
===============================

![154.png](./images/154.png)
![155.png](./images/155.png)
![156.png](./images/156.png)
![157.png](./images/157.png)
![158.png](./images/158.png)
![159.png](./images/159.png)
![160.png](./images/160.png)
![161.png](./images/161.png)

Hello everyone. Welcome back. In this lecture, we will be understanding the two ways to open Jupyter Notebooks. All this while, you have learned about the user interface of Anaconda Navigator. Now, let us have a peek into the IDE or Integrated Development Environment which we will be using. In Anaconda Navigator, you will have an option called Jupyter Notebook. To open this, let us click on the launch button. You'll notice over here, you have an option which says "Launching Notebook" and a process bar which is running.

This process of opening up Jupyter Notebook may take a minute or two depending upon your computer speed. Now, that you have seen the first method to open Jupyter Notebook, let us go ahead and see the second method. For this method, let us click on our start menu, come down to Anaconda and choose Jupyter Notebook over here. You will have a command prompt window which would have opened up on your screen as shown over here. As soon as this command prompt is present, immediately, the Jupyter Notebook homepage will now be visible for you in your web browser.

You can use either the first method that is opening Jupyter Notebook via Anaconda Navigator or using the second method that is opening Jupyter Notebook using the start menu. Thank you guys! See you in the next lecture!

4. Handling Jupyter Notebooks 3
===============================

![162.png](./images/162.png)
![163.png](./images/163.png)
![164.png](./images/164.png)
![165.png](./images/165.png)
![166.png](./images/166.png)
![167.png](./images/167.png)
![168.png](./images/168.png)
![169.png](./images/169.png)
![170.png](./images/170.png)
![171.png](./images/171.png)

Hello everyone. In this lecture, we will understand the user interface or UI of Jupyter Notebook and learn to create a new notebook. Now that we have launched our notebook using one of the two methods previously mentioned, tab in your default web browser will open. If you notice the address bar, you can spot the numbers 8888 or 8889. This identifies the local host number with which your Jupyter Notebook was opened up by a browser. These notebooks do not need internet connection to open up.

Nor do they need the connection when you are executing a piece of code. The first page you see is the home page. You can see the directory or root folder of your computer. This is where you can navigate to the folders to select a location for storing the notebooks. If you look carefully, you will not have folders like either C, D or E: present over here. Right above the directory, you can find two buttons, upload and new. You can use upload to add files to be able to access it in this directory mode.

The new button can be used to create a text file, folder, terminal or a new Python 3 notebook. Before we go ahead, I would suggest you create a location where you would like to store all your Jupyter notebooks. Let us now learn to create a new notebook. To do this, I will have to choose the location. So, my location will be in desktop. You create a new folder over here. To create a new folder, I am going to click on New Folder. As you can see, an untitled folder has now been created.

To rename it, I am going to select it and select Rename. Here, I am going to type the name of my folder. I am naming it as IRP_Python. I am going to select this folder and then click on New and select Python 3 Notebook. We will only have Python 3 Notebook present because we have installed Anaconda for Python 3. A new tab will open for you. This is how your notebook is going to look like. Thank you. See you guys in the next lecture.

5. Handling Jupyter Notebooks 4
===============================

![172.png](./images/172.png)
![173.png](./images/173.png)
![174.png](./images/174.png)
![175.png](./images/175.png)
![176.png](./images/176.png)

Hello everyone. In this lecture, we will understand the layout of Jupyter Notebooks. You guys would have learned how to open a new notebook in the previous lecture. So, using the same notebook I created in the previous lecture, let us have a look at the user interface and understand a few shortcuts and other features of this notebook. But before we learn about all that, let us first have a look at the heading of this new notebook. You will notice the heading is currently Untitled.

For us to be able to change this name, let us click on this Untitled. A new window will pop up. Over here, we can change the name to whatever we like. I am going to change the name to this notebook as Understanding Jupyter. Now, right below the heading, you will have a menu bar. Here, we will have options for actions, the cells and the kernel present. In the coming lecture, we will learn about the shortcuts in Jupyter Notebook. In case you have any doubts for those shortcuts, you can always click on Help and choose Keyboard Shortcuts.

Below our menu bar, we have a Toolbar. This contains most of the common actions we are going to be using throughout this course. You can always hover over each button to identify what each button does. Now, in the same line as a menu bar, near the kernel present, you will identify what mode we are currently in. There are two types of modes which are present, the Edit mode and the Command mode. The Edit mode can be identified by a pencil present in this region.

Let us now activate the Edit mode. To activate it, I can either press Enter or I can click on the cell. As you can notice, the Edit mode is indicated by a pencil. Now, how do I switch from an Edit mode to a Command mode? To do this, I simply have to press the Escape key present in our keyboards. If you notice, the pencil will now vanish. You can only use the shortcuts in the Command mode. Now, the pencil is not the only way for us to identify between Edit and Command.

There is another method by which we can do this. We will be using the border present around our cell. In Command mode, our border will be in blue color. In Edit mode, the same border will turn to green. Let us learn a bit more about these cells. There are two types of cells. Markdown and code. To change between code and markdown, we will select the cell and then in our toolbar, select the drop-down button. Here, we can choose either a code or markdown. In markdown, there is a category called headers.

Let us first have a look into this and then learn a bit more about code and what markdown does. Headers are used when we want to indicate what we are going to do or a title of what a program is going to be about. To create a header, we shall first convert the cell to markdown. To convert it to markdown, I am going to select the cell, go to the drop-down box and select markdown. Now, we will be using hashtag. Before that, we have to enter the edit mode and to enter the hashtag which is shift-3.

Depending upon the number of hashtags present, the heading level will vary. You can see some examples on your screen. You can see that there is a difference between the first heading and the second. Now, let us learn a bit more about markdown. Markdown is used when we want to type a text which is not to be executed or run by the program. How will we understand or identify a markdown? One, you will not have an in square brackets present over here. Second, when you run this, you will not get an output but you will simply get an empty cell or a marked cell where a simple text box or text will be present.

Thank you guys. See you in the next lecture.

6. Handling Jupyter Notebooks 5
===============================

![177.png](./images/177.png)
![178.png](./images/178.png)

Hey guys! Welcome back! In this lecture, we will be learning a few shortcuts. That will be handy for us in the upcoming lectures when we do our programming. We will be using the same notebook I used in the previous lecture. The cell number present over here will indicate when the cell was executed with respect to the other cells present in the notebook. To run or execute a cell, we will be using the Run button present in the toolbar present here or the shortcut key Shift+Enter.

These numbers will be present only when the cell is in the code setup. In the previous lecture, we learned how to change the type or the setup of a cell using the drop down button. There is a shortcut method in order for this. First, we have to make sure we are in the command mode. Next, to change the cell to markdown mode from command, we shall be using the shortcut key M. Now, in order to change from markdown to code, we will be using the shortcut key Y.

Please note, these shortcuts can only work when we are in the command mode. Let us say we have made a mistake in a cell and we want to delete the cell entirely. One method is go to edit and select delete cell. A shorter method is to press the key D twice. This will delete the cell and move the block or the border to the above cell. There are also some shortcut keys which are present in the edit mode. Let us go ahead and have a look at these. To split a cell or to add a cell, we will simply have to go to edit mode.

So, now we are in edit mode. Now, the shortcut is control shift minus. You can see a new cell has been generated. To understand an important word or a key word, the shortcut we will have to use is shift tab. For example, let us say we are using keyword range. To understand what has to be used, if I press shift tab, it will bring out the tooltip. Here, I can see what are the parameters and what all must go in to this keyword or important word. This will be very helpful for us when we go ahead with more advanced programming.

Thank you. See you guys in the next lecture.

7. Installation of OpenCV
=========================

![179.png](./images/179.png)
![180.png](./images/180.png)
![181.png](./images/181.png)
![182.png](./images/182.png)
![183.png](./images/183.png)
![184.png](./images/184.png)
![185.png](./images/185.png)

This lecture, let us have a look at how to install OpenCV package in our computer. We will be using this library for all our programming activities throughout the course. To do this, let us open up our Anaconda Navigator. In the home page, we will have the cmd.exe prompt IDE present. We shall be using this to install the package and also update all our navigator packages. So, let us launch it. The command line we are going to be using to update all the packages is conda update space hyphen hyphen all.

Now, sometimes all the packages will be updated or sometimes it may not be. So, what it does is, it gets all the latest packages that will be needing to update and it will then ask for a confirmation from the user for updating. So, as I already have all the latest versions present in my computer, the confirmation wasn't asked. In case it is asked for you people, please give y for yes. This process will take some time depending upon the number of packages that have been installed in one's computer.

Now that we have updated all the packages, let us now install the OpenCV package. The command line we are going to be using for this is pip install opencv hyphen python. So, I am going to give enter. So, while it gets the packages and asks for a confirmation, you guys could be having a doubt on why we are installing using PIP and not OpenCV using the environment. The reason we are using PIP is that it gets the packages directly from the Internet. pip and makes sure that all the files present is the latest version.

So, as you guys can see, it has completed the installation process in my system. Now, let us go ahead and test to see if it has been installed properly and what version of the OpenCV package has been installed in a computer. So, now, let us open our Jupyter notebook. Now, our first step is to import the module. For that, I am going to type in import followed by cv2. Let us run it. Now, our module has been imported.

Let us now check the version. To check the version, I am going to type cv2.__version__. So, the version which has been installed in my computer is 4.4.0. This is the latest version at the time of my recording. You might get an updated version based on when you guys are installing the software. So, congratulations.

You have completed and successfully installed the latest version of OpenCV package in your computer. Without further ado, let us dive into the different aspects of OpenCV programming. Thank you. See you guys in the next lecture.

## 4. Fundamentals of OpenCV

1. Fundamentals of Image Processing
===================================

![186.png](./images/186.png)
![187.png](./images/187.png)
![188.png](./images/188.png)
![189.png](./images/189.png)
![190.png](./images/190.png)
![191.png](./images/191.png)
![192.png](./images/192.png)
![193.png](./images/193.png)
![194.png](./images/194.png)
![195.png](./images/195.png)
![196.png](./images/196.png)
![197.png](./images/197.png)
![198.png](./images/198.png)
![199.png](./images/199.png)
![200.png](./images/200.png)
![201.png](./images/201.png)
![202.png](./images/202.png)

Hello everyone. Welcome. In this lecture, we will have a look into the fundamentals of image processing. Image processing is nothing but performing operation on an image to get useful information. The key processes it uses are: Point Operators, Neighborhood Operators, Fourier Transform, Image Pyramid, and last, Image Enhancement. Now, let us have a look into what happens in few of these processes. The first process we are going to have a look at is the Point Operator.

All these operations work with pixels. When considering an image, it's basically a matrix of rows and columns of value. These values are nothing but the intensity value of the colors. So, this means that we can always play around with the numbers in an image. Point Operators doesn't consider neighborhood values. The different operations that are present in the Point Operator are: Pixel Transform, Color Transform, Histogram Equalization, and Arithmetic Operations.

The second operation is called Neighborhood Operators. In simple terms, the processing of image in a section are called Neighborhood Operations. It is a combination of weighted grayscale values of the neighborhood pixels in the input image. So, the operation uses information around the input pixel to get an output. This operation requires a collection of pixels. [unclear]

The operations that helps us in neighborhood operators are linear filtering and non-linear filtering with different types under it. The last operation we are going to have a look at is the Fourier transform operation. This operation helps us analyze the different filters, in particular, the different frequency characteristics.

Image decomposition is done by using sine and cosine components. The input is a spatial domain and the output is in a frequency domain. Overall, it helps us convert from one domain to another. With all the conversions we can see that the image is considered in a signal form. The operation is done in two directions i.e. x-direction and y-direction. The method used is DFT and for getting DFT, the FFT method is used. FFT stands for fast Fourier transform. These are some of the operations which we just saw in image processing.

Thank you. See you guys in the next lecture.

2. Reading Images
=================

See the code [here](./1.ipynb)

Hello everyone. In this lecture, let us learn about loading images. So before we go ahead and do anything else, let us first import our OpenCV module. So the code I'm going to write is import cv2. Now we are going to read in an image. To read in an image, we are going to be using cv2.imread here. This has to be assigned to a variable. So let my variable be called img and here I'm assigning cv2.imread. Now inside this, I have to mention the name of the image.

imread is used to read in an image from the working directory. In case the file is not present in your current working directory, then you will have to mention the full path of our file. So as my image is present in the current working directory, I'm simply going to type scenery.png. Okay. So let's run it. So now that we have read in the image, let us see how to display the image for us to see it. So for displaying, I'm going to be using cv2.imshow. This takes in two arguments.

The first being the name of the window. So let the name of the window be image. And the second argument is the variable which we are using for reading in the image, which is img for us. So I'm going to say img. So in the if condition, I'm going to say if cv2.waitKey, let's give 0 over here and 0xff is equal to equal to 27. I'm going to say cv2.destroyAllWindows. Okay. So now what happens is I will have my image constantly present. Only time it's going to actually close is if I close the image over here.

So just let us understand what has happened so far. So the waitKey is used for the program to wait for a period of time. The value inside is denoted in milliseconds. The destroy all windows is used when we want to close all the windows, which we have opened. Thank you. See you guys in the next lecture.

3. Video Loading
================

See the code [here](./2.ipynb)

Hello everyone. In this lecture, let us learn about loading videos. When it comes to reading in a video, there are two ways. The first, being reading in an existing video from the computer. The second, being using a webcam to capture a live feed and convert it into a video. Let us first learn about reading in a video. So, for this operation, I'm going to be using import cv2. Then, we are going to read in our file. So, I'm going to assume that our video file is present in the same working directory as our Jupyter Notebook.

This is very similar to what I did for my image. So, what I have to do is, I have to create a variable, correct? So, let my variable be called View. And this is equal to cv2.VideoCapture. So, V and C have to be capital. So, now, I have to give the name of the video. So, the video I'm going to be using is called Human Tracking 1. Okay? So, now, let us read it in. Now, we have to display the video to see if it works or not. So, at first, I'm going to type cv2.waitKey.

Let us give 4 milliseconds. Then, we are going to be using a while loop. So, the condition I'm going to give is View.isOpened. Okay? So, what it does is, it returns true if the video capturing has been initialized. So, next, what I have to do is, I have to use video.read to grab, decode and return the next video frame. This is the most convenient method for reading in a video file. So, I need two variables for this. The two variables are going to be called ret and frame.

And inside this, I have to say view.read. Okay? Now, what happens if no frame is grabbed? Then, it simply returns a null value. Now, the next line is to display our image. So, I'm going to say cv2.imshow. Inside this, let the name of the video or the window be called VideoDisp. This is then followed by the variable where the video is present, which is frame for us over here. Now, we have to give a conditional statement, right? This will be very similar to what we gave in our image reading.

So, it's going to say if cv2.waitKey, let's say 1 and 0xFF is equal to equal to ord('q'). Okay? If this happens, then we want to be able to terminate the loop. So, I'm going to say break. So, now you guys could be asking, are we finished with the programming? No. There are two more lines which we have to do to complete the program. The first being view.release and the next being cv2.destroyAllWindows. The first line is used to close the video or capturing device and the last line is to destroy all the windows which have been opened.

So, now let us go ahead and have a look at our video. So, as you guys see on your screen, this is the video. It is a very short video which I have created. So, now let me press Q or if I close it, my video will stop being present on your screen. Okay. So, now that we have had a look at how to read in an image and a video, you can also read in a video from a webcam. The only difference is over here. Instead of giving the video file which is present in our computer, we will have to give the value 0 or 1, 2, etc.

0 is used for your default webcam which is present. In case you have any external webcams, let's say one webcam or two, so that time you'll have to give one or two to determine from where or which webcam you guys are going to be capturing the images. So, why don't you guys go ahead, try to import a few more images and few more videos. Thank you. See you guys in the next lecture.

4. Changing Color Spaces
========================

![203.png](./images/203.png)
![204.png](./images/204.png)
![205.png](./images/205.png)
![206.png](./images/206.png)
![207.png](./images/207.png)
![208.png](./images/208.png)

Hello everyone. In this lecture, let us learn about changing color spaces. This operation is used to convert from one color space to another. A very interesting fact about the OpenCV library is that it has more than 150 color spaces. Out of these, the widely used color spaces are gray and HSV, which stands for Hue, Saturation, and Value. In OpenCV, the base color of any imported image will be in the format of B, G, R. These stand for blue, green, and red.

The syntax being used here is cvtColor. This can be found in the cv2 library. Thank you. See you guys in the next lecture.

5. Changing Color Spaces (Jupyter)
==================================

See the code [here](./3.ipynb)

Hello everyone. In this lecture, we are going to learn about changing color spaces in an image. It is one of the most useful methods under image manipulation. So first, let's import our cv2 module. Then let us search for all the available color spaces. So to do this, I'm going to create a variable called let's say var. And inside this, I'm going to say in a list, that is, I'm going to say i for i in dir(cv2) if i dot startswith within quotes color underscore let's close quotes and close the brackets.

So let's run the program. Now, what we have done is we have simply searched the directory cv2 for anything that starts with color underscore. Okay. So now that we have searched the entire directory, let us print out the variable values, right? So I'm going to say print and I'm going to give var. So as you guys can see right now, we have so many options available for us to go about the entire process. But we are not going to be seeing all of these. We're going to see only two of the most important and widely used ones that is grayscale and HSV as mentioned above.

So what we're going to do is let us read in the image. Why only read in the image? Because we have already imported our module. Okay. So to read in an image, I'm going to have a variable let's say img. Inside this, let's call cv2 dot imread. Let's call the scenery dot png image. Now we have to convert it. Correct. So as there are 150, we have to keep in mind, which is the code we have to use for conversion. But more importantly, all images read inside our cv2 package are all the format of bgr.

So let us say img underscore gray. Okay. So I'm going to use cv2 dot cvtColor. And over here, I first had to give the variable I used to read in the image, that is img. And now I have to say cv2 dot color bgr. Sorry, underscore bgr to what are we converting it to? We are converting it to gray scale. Correct. So I'm going to say gray over here. Similarly, I'm going to say img underscore hsv. This is equal to cv2 dot cvtColor img comma cv2 dot color underscore bgr to hsv.

Okay. So now I have converted both the images. So now what we have to do is we have to display the images to see the conversion. Correct. So for that, I'm going to be using imshow. So cv2 dot imshow. First, let us see the original image. The variable for this is img. Next, let us see imshow the grayscale. Let's say gray. Scale converted. And the variable for this is img underscore gray. Last but not the least, it is cv2 dot imshow. And this is hsv converted. And the variable for this is img underscore hsv.

So now that I've written the code for displaying it, we next have to add the wait time. So cv2 dot waitKey, let's give, let's give a value 1. And then I'm going to say cv2 dot destroyAllWindows. But if I give it as it is, chances are, I'm not going to see my image properly. Correct. So for that, I'm going to do a small change. I'm going to give 0 here. Okay. I'll say if cv2 dot waitKey is 0. Along with that, I'm also going to say and 0 x ff is equal to equal to 27.

Okay. If that's the case, then I do cv2 dot destroyAllWindows. So now let's run it and see our color converted images. So as you guys can see on your screen, the bottom is the original image. On the left hand side, we have the grayscale converted image. While on the right, we have the hsv converted image. So now that you guys know how to convert the or change the color space of an image, why don't you guys try to change the color to the different modes, which are available in our cv2 using the list, which I have helped you guys display beforehand.

So this way you have a better understanding of how color spaces are changed in an image. Thank you. See you guys in the next lecture.

6. Pixel Manipulation
=====================

![209.png](./images/209.png)
![210.png](./images/210.png)
![211.png](./images/211.png)
![212.png](./images/212.png)
![213.png](./images/213.png)
![214.png](./images/214.png)
![215.png](./images/215.png)
![216.png](./images/216.png)
![217.png](./images/217.png)
![218.png](./images/218.png)
![219.png](./images/219.png)
![220.png](./images/220.png)
![221.png](./images/221.png)
![222.png](./images/222.png)
![223.png](./images/223.png)
![224.png](./images/224.png)
![225.png](./images/225.png)

Hello everyone. In this lecture, let us learn about the different operations in pixel manipulation. The fundamental operations that come under pixel manipulation are: Shape of an image, Size of an image, Value of a pixel, ROI, Splitting and Merging of an image. So now, let us have a look at these operations one by one. The first operation we are going to have a look at is the shape of an image. This is a basic image property. This operation returns the height, width and the number of channels.

The number of channels here represent the colors that make up an image. There are two types of number of channels. First is a three-channel color for RGB and the second is a four-channel color for CMYK. For this operation, we will be using the shape syntax. We will have to make sure that this is assigned to a variable. The next operation is the size of an image. In this operation, we will be finding out the total number of elements in an image. So, what we get is the product of the values returned by the shape operation.

So, let's say we have an image with the values 2, 2, 3 returned from the shape operation. Then, the size will be 2 into 2 into 3 which is 12. For this operation, we will have to use the size syntax. We will have to assign this to a variable for further usage if needed. The third operation is finding the value of a pixel. A pixel consists of color elements which makes up an image. So, as we know, an image is either 3 or 4 color. Just to recall, the shape operation gives us the number of channels.

So, to get a value of a pixel, we will have to mention the position of the pixel. The position will take in two values which is the X as well as the Y position. The fourth operation is the splitting of an image. This operation is nothing but splitting the channels in an image. Depending upon the number of channels in an image, it will either split into 3 or 4. 3 for RGB and 4 for CMYB or CMYK. A very important information that we must keep in mind is that in OpenCV, RGB is represented as BGR when importing an image.

The split syntax is what we are going to be using here and this can be found in the cv2 library. Now, onto the final operation, which is merging of an image. This is the opposite of the splitting operation. This is used when we are given a single color element after carrying out certain operations, we can merge it to get the original image. The syntax we are going to be using here is merge and it is present in the cv2 library. As usual, when we display an image, the image will be the same as our original image used before we have split it into the three colors.

Thank you. See you guys in the next lecture.

7. Pixel Manipulation - Initial Setup (Jupyter)
===============================================

See the code [here](./4.ipynb)

Hello everyone. In this lecture, let us see about pixel manipulation. Let us now dive into the programming aspect. So our first step is importing our cv2 module. So import cv2. The next step which we have to do is to read in our image. So for reading in, let us say img_org to indicate it is the original image. This is equal to cv2.imread and let us call the scenery.png image. So now I have read in the image. The next step what we have to do is display the original image so that we know how it looks like.

So for displaying, I am going to do cv2.imshow. The title of this window, I am going to keep it as original. And the variable which I want to display is img_org. As usual, I will be having if cv2.waitKey 0 and 0xff is equal to equal to ord. Actually, let us leave ord. Let us keep it as 27 colon cv2.destroyAllWindows. So let us run this and see our original image. So as you see, this is my original image. So now that we have finished displaying the original image, in the next lecture, let us have a look at at the three operations of the three operations that are shape, size, and value of the pixel.

Thank you. See you guys in the next lecture. Ciao.

8. Pixel Manipulation - Operation 1 (Jupyter)
=============================================

See the code [here](./4.ipynb)

Hello everyone. In the previous lecture, you guys would have completed the initial setup of pixel manipulation. In this lecture, let us have a look at three operations, the shape, size and value. Let us now dive into the programming aspect. The first operation we're going to do is finding the shape of the image. So let's close this and understand what the code is to find the shape of our image. So this shape of an image is nothing but a basic property all images have.

This is nothing but an information that returns the height, width and the number of channels. So before I explain what the number of channels is, the code to display the shape is nothing but let's create a variable called shape. And inside this, I'm going to do img underscore org dot shape. Okay. And then simply say print shape. So we know the height and width which is 340 and 509 respectively from the output over here. But you're also seeing a number three alongside it.

This is the number of channels. Number of channels is the color format of an image. So an image is either a three color format or a four color format. So now we know that my image, I have used that is scenery dot png is a three color format image. In case your image is a four color format, then you will have a four instead of a three. So now that we found the shape of the image, let us have a look at how to find the size of the image. So let's create a variable called size.

And inside this, I'm going to say img underscore org dot size. And then I'm going to say print size. So let's run this. And now the value which I am getting is 519180. So what is this? This is the total elements which is present inside of an image. In simpler terms, it is nothing but the product of the shape values. So what do you mean the product of shape values? So let's say we have an arbitrary image with the shape 2, 2, 3. So this height and width is 2, 2, 3 is the number of channels.

So the size is nothing but 2 into 2 into 3. So it's 2 into 2, 4, 4 into 3 is 12. So for us, 519180 is nothing but 340 cross 509 cross 3. So now that we found the size of an image, let us say you guys want to find out the value of a certain pixel in your image. So how do I do that? So for doing that, it is actually very easy. So all I have to do is I have to say val some variable is equal to img underscore org inside square brackets, I have to give the height and width that is x-axis and y-axis, nothing but the position of the pixel.

So let us say 300, 500. Something you guys must know or keep in mind is that the value that is the position of a pixel cannot be greater than the shape of my image. If it is, then well, the pixel doesn't exist inside the image, does it? It is like a pixel is outside the image and you're going to get an error. So now that I've entered the two positions of my pixel, that is 300, 500. Let us say print and give val. So the value which I'm getting is 178, 114 and 0.

So this is my value of the pixel at the position 300, 500. So now we have had a look at three operations, shape, size, and value of my pixel. In the next lecture, let us have a look at the remaining two operations, that is splitting and merging. Thank you guys. See you in the next lecture.

9. Pixel Manipulation - Operation 2 (Jupyter)
=============================================

See the code [here](./4.ipynb)

Hello everyone. In the previous two lectures, you would have completed the initialization setup of the pixel manipulation code. Then you would have learned about shape, size, and value of the pixels. In this lecture, let us have a look at the splitting of an image and the merging of the image. Let us now dive into the programming aspect. Now comes my favorite bit, splitting of the image. What we are going to do is, we know my image is a three color format.

So that means, I am going to split my image into the three different colors which are coexisting in my image. So, let us go ahead and do it and see how my image looks like. So because I know my image is a three color format, I am going to create three variables. call them a comma b comma c i'm just going to create three random variables okay i'm not going to say this this and this i'm just going to say a comma b comma c so now this is equal to cv2 dot split within brackets img underscore org indicating it is my original image all right so now i have split it so now let us display the three color formats so i'm going to say cv2 dot imshow let's call it format one comma a cv2 dot imshow format two comma b then last we have cv2 dot imshow format three comma c so now we have to give the if condition right so it is if cv2 dot waitKey zero and zero x ff is equal to equal to 27 i will do cv2 dot destroyAllWindows so now let us see how our image looks like once it's been split okay so as you guys see on the left hand side i have format one right i have format two and the middle bottom middle i have format three but if you look at it it just looks black and white correct that is because we have split it into the three formats and only when the three formats [unclear] so now that we have split it let us now have a look at how to merge the three formats and to create our original image as it is so for that let us create a variable called img underscore merge okay this is equal to cv2 dot merge and inside this i have to give a comma b comma c all right so i'm going to now display both the images that is my original image as well as my merged image so i'm going to say cv2 dot imshow original image so let's say img underscore org then cv2 dot imshow merged image so img underscore merge so then we do if condition cv2 dot waitKey and 0 xff equal to equal to 27 cv2 dot destroyAllWindows so now i have also written the code for displaying my original and my merged image and for destroying all windows so now let us execute it and see our output so as you can see i have both my merged and my original image side by side and this helps me to see that both the images look alike so uh before we actually conclude with the lecture let me just tell you one or two points about splitting the image as well as merging the image so uh the splitting image is mainly used before we do any operations on the original image and also the merging part of the operation is done when a single color elements are all provided of the image so let's say you have split the image you have done some operations on the individual images and then now after doing these operations you want to merge the image and then see the output so this is one example where a merging operation is done so now that you have seen some of the operations in pixel manipulations namely shape size value of a pixel splitting and merging why don't you guys read in a couple of images try out these operations and see the different outputs you guys get Thank you!

See you guys in the next lecture!

10. Region of Interest
======================

![226.png](./images/226.png)
![227.png](./images/227.png)
![228.png](./images/228.png)
![229.png](./images/229.png)
![230.png](./images/230.png)
![231.png](./images/231.png)
![232.png](./images/232.png)

Hello everyone. In this lecture, let us learn about Region of Interest or ROI. So, what is this Region of Interest? This operation is used to sample data within an existing dataset. This is used to extract a specific region we are interested to work with. This region is generally identified for a particular purpose like use in multiple areas, medical imaging, geographical information systems. So, these regions are selected as we require processing only in that region.

This will leave all other regions unchanged. So, in an image, we will have to define the particular part of the image by specifying the coordinates inside of that image where we are interested in. So, for the Region of Interest or ROI, we will be using the Select ROI syntax, which is present in the cv2 library. And, this will return the selected ROI for us. Thank you guys. See you in the next lecture.

11. Region of Interest (Jupyter)
================================

See the code [here](./5.ipynb)

Hello everyone. In this lecture, let us learn about region of interest in an image. So our first step is going to be importing our cv2 module. Then the next step is for us to read in our image. So I'm going to say img is equal to cv2.imread. Let us say we're reading in the scenery.png image. Okay. So now that I finished reading in our image, we have to create the region where we want to do the needful activity. Correct. So how do we do that? For that, let us create a variable reg and then use the cv2.selectROI method.

Here, what it does is it helps us create a custom region. And the argument we're going to be passing inside of this is our source image. Okay. So now let us run this code. So as you can see, source image has popped up. And now we have to specify the region where we want to do the needful activity. So let's say this rock over here is where I want to be focusing my region of interest. So let's say I select it by clicking and dragging dragging across the region.

Okay. So let's give an enter. So now this way I have selected my region. The next step is to crop my region. Correct. So let's say I create a variable called crop. And inside this, and inside this, I'm going to give img int reg. And now I have to give the different aspects of how to create the region. Okay. So now I'm going to say reg1, okay, colon, int reg1 plus reg3. So all this will be inside one int. Also, if you noticed, I have given int to convert all this to the integer format.

Okay. So this, comma, int reg0, colon, int reg0 plus reg2. Okay. So now let's run this code. So now that we have finished cropping the images, which is the top left corner to the bottom left corner. So now let us display our image. All right. So how do we display our image? The code which we have used so far is very common, which we all know about. Correct. So I'm going to say cv2.imshow. Let's say cropped image is the name of my window. And the image which I have to display is crop.

Then instead of using if condition, I'm simply going to say cv2.waitKey give the value 0 and say cv2.destroyAllWindows. So let's run this and see our cropped output. So as you guys can see on your screen right now, this is the original image where I selected this rock as my region of interest. I have then cropped it. And now you can see the cropped image present over here. So in other words, the region which has now been cropped, we can have any aspect of manipulation or transformation or any operation we want to be carried out can be now carried out in this region.

So why don't you guys go ahead, try different regions you guys want to crop. Go ahead, crop it and see the output. Thank you. See you guys in the next lecture.

## 5. Image Processing - Image Manipulation

1. What is Image Resizing
=========================

![233.png](./images/233.png)
![234.png](./images/234.png)
![235.png](./images/235.png)
![236.png](./images/236.png)
![237.png](./images/237.png)
![238.png](./images/238.png)

Hello everyone, welcome to the image processing module where we will learn about image manipulation. In this lecture, let us learn about image resizing. When we hear the word resizing, we immediately associate it with the scaling of an object. The operation here is similar to the image processing operation also. We can either scale up or scale down the image. We can use a scaling factor or a manual method to change the size of our image. This operation works on an interpolation method.

So, what is this interpolation method? It is nothing but the process of estimating unknown data values with the known data. The syntax for this resize operation is resize. This can be found in the cv2 library. And, based on the interpolation method, we can choose between area, cubic, and linear. Thank you. See you guys in the next lecture.

2. Image Resizing (Jupyter)
===========================

See the code [here](./6.ipynb)

Hello everyone. In this lecture, let us have a look at the topic image manipulation. The first technique we're going to have a look at is called image resizing. So our first step in all our Python notebooks. In this course, we'll start with the usual, which is import cv2 and then reading in an image. So img is equal to cv2.imread. Let's read in this time scenery_1.png. So before we go ahead and do anything, let us first identify the shape of our image. So now I'm going to do print.

Inside this, I'm going to type img.shape. So this tells me that scenery_1.png is a 495 x 880 image and it has a three color format. So what is resizing? It is nothing but scaling an image. The scaling can be either scaling up or scaling down. So this works on an interpolation method. Let us now see the code for resizing our image. So first, what we have to do is, let us create a variable called img_, let's say res. Okay, and this is going to be equal to cv2.resize.

Now, this function takes in a total of five arguments. The first argument is our image which we have read in. That variable is img for us. Next, it is followed by a resultant size. The resultant size for us is going to be none. So let us set it as none. Now, the next two arguments is a scaling factor. This scaling factor is on the x-axis as well as the y-axis. So it is going to be fx, fy. So now we have to assign some scaling factor. Correct. So let us say in fx, I want a scaling factor of 2.

Similarly, in fy also, I want a scaling factor of 2. So now I have finished four arguments. We have the last argument pending. This argument is the interpolation method. So what are we going to be using as an interpolation method? The method we are going to be using is cv2.INTER_LINEAR. Okay. So now let us run the code to see if there's any errors. So there are no errors. Now, there are two other interpolation methods, which is INTER_CUBIC and INTER_AREA. So before I ask you guys to try out these two methods, let us first see the resized shape of the image.

And let me display the original and the linear interpolation resized image. Okay. So now let us do print img_res.shape. So let me just scroll up so you guys can see the original image shape and the resized image shape. So as you can see in both the height and the width, which is nothing but x and y, the axis is in x and y direction. That is, we can see it has been doubled just as we have mentioned in the scaling factor and the color format will obviously remain the same.

So now let us go ahead and write the code for displaying our image. So as there are two images, I'm going to be doing cv2.imshow original image, the variable is img, similarly cv2.imshow. So let the window name be resized image and the variable name for this is img_res. So as usual, instead of using the if, we'll be using the two simple lines, cv2.waitKey 0 and cv2.destroyAllWindows. So let's run this and see our output. So as the resized image is as big as my screen, I have placed the original image on top of the resized image for us to be able to see the difference in the size.

So as you can see, we have now resized the image to twice the size of the original image. So now that we have had a look at the linear interpolation, all you guys have to do is change cv2.INTER_linear with cv2.INTER_cubic or cv2.INTER_area and see the different outputs. But there is another method for us to resize an image. This time we will be using cv2.resize similar to the function we used above. But this time what we will do is, so now that I've written the function, as usual, the first argument is going to be our source image.

But the difference over here is, we simply will be giving the value of our resized image. So let's say from the value of it being 495, 880, I want the image to be resized to let's say 720, 720. Now, let us go ahead and write the code for displaying our two images. So as you can see, I have written the code. So now let us execute it and see our new resized image. So as you can see, I have now resized my image to the dimension or the size which I want. So from the original size, I have now resized it to 720, 720.

So now that we have had a look at the image manipulation resize operation, why don't you guys go ahead. Like I said, try the two interpolation methods, which is INTER underscore CUBIC and INTER underscore AREA. And go ahead and try resizing using the second method. Thank you guys. Let's meet in the next lecture.

3. What is Image Blurring
=========================

![239.png](./images/239.png)
![240.png](./images/240.png)
![241.png](./images/241.png)
![242.png](./images/242.png)
![243.png](./images/243.png)
![244.png](./images/244.png)
![245.png](./images/245.png)
![246.png](./images/246.png)
![247.png](./images/247.png)
![248.png](./images/248.png)
![249.png](./images/249.png)
![250.png](./images/250.png)
![251.png](./images/251.png)
![252.png](./images/252.png)
![253.png](./images/253.png)
![254.png](./images/254.png)
![255.png](./images/255.png)
![256.png](./images/256.png)
![257.png](./images/257.png)
![258.png](./images/258.png)
![259.png](./images/259.png)
![260.png](./images/260.png)
![261.png](./images/261.png)
![262.png](./images/262.png)
![263.png](./images/263.png)

Hello everyone. In this lecture, let us learn about Image Blurring. But before we jump into that topic, let us first see what is Image Filtering. This operation helps us in modifying a pixel value in an image based on a function of the neighborhood of the pixels. So let's take the matrix below. When we apply a filter operation, there are a few steps we will have to follow and they are creating a mask. To do that, we will be applying the mask operation on the neighborhood pixels.

So the coefficient of the masks will be either centered of a pixel multiplied by a pixel and summed. Finally, the original pixel will be replaced by a new value. So now let us have a look at what is Image Blurring. So this process is by having a convolving images with an LPF kernel. An LPF kernel is nothing but a low pass filter kernel. The LPF aids in smoothening the images. The image blurring helps in removing high frequency contents like noise, edges, etc.

from an image. The edges which are present in an image will get blurred when the filter runs over them. We have multiple types of image blurring. Like Gaussian, Averaging, Bilateral, Median, and last 2D convolution. So now, let us have a look at the Averaging filter. In this filter, we will be applying the image in a normalized box filter. The box filter is a linear type which is used for smoothening of an images.

This filter gets the average of the surrounding pixel values and replaces the center value of the element. The important thing to note is that this kernel, we will have to specify the width as well as the height. For this filter, we will be using the blur syntax from the cv2 library. This syntax takes in 5 arguments. The next operation is the Gaussian filter operation. This operation, we will be using the Gaussian kernel for the operation. In this kernel, the width and the height is provided.

But, the values should be positive and odd. The operation performs in the standard deviation in x and y direction. This filter helps us to remove the Gaussian noise which are present in the image. In this filter, the syntax we are going to be using is the Gaussian blur syntax. This is present in the cv2 module. This will take in 4 arguments. The last filter I am going to talk to you guys about is the median filter. So, if you know, our images will have various types of noises present in them.

These noises make random variation in pixel values and reduce the quality of our image. So, this filter helps us reduce the image noises. And the operation is performed by convolving images with a non-linear filter. This helps us reduce the high frequency content from the image. This filter computes the median of all pixels. So, when it comes to a particular noise called the salt and pepper noise, this filter is amazing at removing it. [unclear]

So, when it comes to a particular noise called the salt and pepper noise, this filter is amazing at removing it. The algorithm uses a small window or a matrix to scan the image. It will recalculate the central pixel values by taking the median values inside of the window.

It is then, finally replaces the central value with this value it just calculates. So, now, let us have a quick revisit of what a median filter does. It computes the median of all the pixels and replaces the central value. It is highly efficient in removing the salt and pepper noise in the images. It reduces the noises, all kinds of noises to be precise, more efficiently. It must have a positive and odd integer value. And, the syntax used over here is the median blur, which is present in the cv2 library.

This takes in only three arguments. Thank you. See you guys in the next lecture.

4. Image Blurring (Jupyter)
===========================

See the code [here](./7.ipynb)

Hello, everyone. In this lecture, what we're going to have a look at is blurring using the Jupyter notebook. So as the first two steps are the same, I've already imported the library and read in my image. So now my third step is to apply the blurring of my image, right? So what I'm going to do is I'm going to create a variable called img_blur and this is going to be equal to the function cv2.blur. So what does this function take? It takes in two arguments. The first being the original image which is img and second is the kernel size upon which the pixel value working will be done and the average which is going to be achieved.

So the kernel size we are going to give is 5,5. So this is nothing but a 5 x 5 kernel which we are going to be using. So now let us create the program for displaying that blurred image. By now you guys should be familiar with the code for displaying an image. So now I have created the code. Let us execute it and see the output. I've kept both the images side by side. On the right hand side you can see the original image and on the left you guys can see the blurred image.

So why don't you guys try changing the kernel size of our blurred image and see the different outputs you guys are getting. Thank you guys. Let's meet in the next lecture.

5. What is Image Pyramid
========================

![264.png](./images/264.png)
![265.png](./images/265.png)
![266.png](./images/266.png)
![267.png](./images/267.png)
![268.png](./images/268.png)
![269.png](./images/269.png)
![270.png](./images/270.png)
![271.png](./images/271.png)
![272.png](./images/272.png)
![273.png](./images/273.png)
![274.png](./images/274.png)
![275.png](./images/275.png)
![276.png](./images/276.png)

Hello everyone. In this lecture, let us understand image pyramids. Image pyramids are mainly used for multiscale signal representation of the image. It returns a pyramid representation of the image. I will explain this in a few minutes. The pyramid operation is done by applying the smoothening and the subsampling operation repeatedly on the image. The returned image will be of a different resolution compared to the original image. Resolution when it comes to an image tells us the amount of information it holds.

Thanks to Image Pyramid, we are able to identify objects at different scales. Now, let us have a look at this image. What is happening here is that we are going to be applying our pyramid operation on the level 0 image, that is, our original image. Then, as we keep running the operation, the resolution of the image is reduced to half, then to one-fourth, then one-eighth, and finally one-sixteenth of the original image. And, in each of these reductions, as mentioned before, we are going to be applying the blur and the subsample operation also.

When it comes to the image pyramid operations, there are two types. Pyramid-up or up-pyramid operation. Here, the image from the original size is increased in resolution. The image is also up-sampled or blurred. So, for example, let us take this image. This image is going to be increased in resolution and can also be increased to twice its original resolution. In both the steps, up-sampling and blurring operation will be carried out. The second type is called the down-pyramid or pyramid-down operation.

Now, the original image has its resolution down-sized. Just like the example we saw previously, the image will also be down-sampled and blurred as usual. So, as you guys can see on your screen, the image is down-sampled to half its original resolution and the down-sampling and blurring will also be applied. So, what is the advantage of image pyramid? We can convert low-resolution images to high-resolution or vice versa. These operations can be done for various image sizes.

We are able to carry out image blending and edge detection operation to these images with a very high performance outcome. Thank you. See you guys in the next lecture.

6. Image Pyramid (Jupyter)
==========================

See the code [here](./8.ipynb)

Hello everyone. Let us have a look at the last manipulation technique which is Image Pyramid. So for the Image Manipulation using Image Pyramid technique, I have already read in my library, that's the OpenCV library, and along with it, I've also read in from the matplotlib library a particular part which is the PyPlot as PLT. After this, I have also read in my source image. So now let us start by creating a copy of my source image. So let's say I have a variable called img_copy and this is equal to img.copy.

So this means I have simply copied my original image into a different variable called img_copy. So now what we are going to do is I'm going to teach you guys the code for the uppyramid method. Okay. After we see it, why don't you guys go ahead and create the program for downpyramid. So I'm going to first type out the code after which I will explain what is exactly happening. So the code goes as follows. For i in range 3 plt.subplot 2,2,i +1 img_copy is equal to cv2.pyr up.

That's the name of the function we have to use. Okay. And inside this I will put img_copy and then plt.imshow img_copy. So let's run this to make sure there's no error. Okay. So while it generates our image, let me just explain what the code does. At first, I'm using a for loop which goes from 0 to 2 because that is the range which I have given. And the i will iterate inside this range. Then inside pyplot, which is inside matplotlib, I'm using the plt.subplot to indicate that I want two rows, two columns and using i plus 1 to indicate where I have to display my images.

Then first I'm going to be running the img_copy. This is going to be equal to cv2.pyr up. That is I'm applying my up pyramid function to the img_copy. Initially img_copy will have the original image. So then I am increasing the size by 2000 first, then 2000, then 4000. And every time the code is running, I'm also saying plt.imshow. So now if you look at this image first, I can tell you the size of this image is roughly 1000 cross 700, which is then increased to 2000 cross roughly about 1400 and then 4000 to 2800.

So as you guys see, the image size has increased with each iteration over here. So now why don't you guys go ahead, try the down pyramid method using the cv2.pyr down method where you have to call upon the variable for our use over here. And our use over here is img_copy. Now, after trying out the down method, why don't you guys go ahead, try changing the number of times you want to scale up. That is apply the up pyramid or the down pyramid to see how the image varies every time the up pyramid is being applied or the down pyramid is being applied.

And to repeat, this is some of the most widely used image manipulation techniques. Depending upon the need, other image manipulation techniques are performed as well. Thank you guys. Let's meet in the next lecture.

## 6. Image Processing - Arithmetic Operations

1. What is Arithmetic Operation
===============================

![277.png](./images/277.png)
![278.png](./images/278.png)
![279.png](./images/279.png)
![280.png](./images/280.png)
![281.png](./images/281.png)
![282.png](./images/282.png)

Hello everyone. Welcome to the sixth module in this course. In this lecture, we will have a look at what is arithmetic operations. As the name goes, it deals with the traditional operations. There are four operations here. Image addition, image blending, image subtraction, and bitwise operation. These operations are very similar to the mathematical operations we have done. So, let us see why these operations are applied. These operations are the preliminary step in image processing.

This is a pixel operation, which means the operation is applied pixel by pixel. This means that the pixel value of the output image depends upon the corresponding pixel value present in the source or the input image. Arithmetic operations are simple and fast. In the addition and blending operation, we will be applying a constant value to the pixels present in the image. In subtraction operation, we will be subtracting a value from the pixels individually.

Similarly, we are able to carry out multiplication and division operations too. If you recall, in mathematics, we would have come across logical operations. Similarly, even in CV, we can apply logical operations on the images. Thank you. See you guys in the next lecture.

2. What is Image Blending
=========================

![283.png](./images/283.png)
![284.png](./images/284.png)

Hello everyone. In this lecture, let us understand what is Image Blending. This is one of the arithmetic operations we will be having a look at. For us to easily understand this operation, we can associate Image Blending to basic addition that is performed on images. With this operation, it gives out a blending or a transparency output for us. The operation works by changing the values of the weights in the images accordingly. The mathematical equation behind this operation is g of x is equal to 1 minus alpha into f0 of x plus alpha into f1 of x.

So alpha is a constant and by varying the values from 0 to 1, we are able to get different outputs over here. For this operation, we will be using the add weighted syntax which is present in the cv2 library. This will be taking in five arguments in which there will be two images and their respective weights and along with it a static weight also. Thank you. See you guys in the next lecture.

3. Image Blending (Jupyter)
===========================

See the code [here](./9.ipynb)

Hello everyone. Let's have a look at how to program an arithmetic operation that is image blending in an image. So our first step has to be importing the cv2 module. After this, for any mathematical or arithmetic operation, we require two operands, correct? Let's say you have math, you need A+B. Or if it's A-B, you still need two variables, correct? Similarly, in an image, when you're doing an arithmetic operation, you require two images. So, let us read in our first image, cv2.imread.

And I'm going to be reading in, let's say, Scenery1.jpg as my first image. Similarly, img2 is equal to cv2.imread. And I'm reading in Scenery2.jpg. So, now that I've finished reading in the two images, let us now have a look at the code on how to blend the two images. So, let's create a variable called img_blend. And inside this, we're going to be using the function cv2.addWeighted. Okay? So, this will take in a total of five arguments. So, what are they?

Let us now have a look at. The first argument is going to be our first image. So, I'm going to have img1. This is then followed by a threshold value. Okay? So, the threshold value which I am going to be setting right now is 0.5. So, please note, the value which I am setting is something which I just want to set it as. Okay? So, you guys can go ahead and change the values further down inside the lecture when I ask you guys to try out these operations on your own.

Right now, try out the values which I am using. So, now, after this threshold value, the next two are going to be the second source image and the threshold value for the second image. So, it's going to be img2, 0.6. So, out of five arguments, I have finished four. The fifth argument is going to be the static weight. In our case, this value is going to be 0. So, what does the static weight do? In case, you want to add any weight to all the pixels present in both the images, then we will be assigning a value to the static weight argument.

So, now that we have finished creating the code for blending the two images, let us now create the code for displaying both the original images, then the blended image. So, as you guys have immense experience in creating the code for displaying it, I have not shown the bit where I wrote the code. So, now, let us execute this code and see our output. Okay. So, first, on the top left is my original image 2, the top right is my original image 1. And in the center, I have kept the blended image.

So, as you guys can see, we are having both image 1 as well as image 2 present in our blended image. Thank you. See you guys in the next lecture.

4. What is Image Subtraction
============================

![285.png](./images/285.png)
![286.png](./images/286.png)
![287.png](./images/287.png)

Hello everyone. In this lecture, let us have a look at what is image subtraction in arithmetic operations. When you hear the word subtraction, the first thought that pops up in our mind is the math operation subtraction. In CV, the operation is the same. We use it to subtract the pixel value and merge two images. When it comes to image subtraction operation, an important detail we have to keep in mind is that the image used here must have the same size and the depth.

The syntax for this operation will be the subtract syntax. This is present in the cv2 library. This syntax will have to be assigned to a variable. Thank you. See you guys in the next lecture.

5. Image Subtraction (Jupyter)
==============================

See the code [here](./10.ipynb)

Hello everyone. In this lecture, let's have a look at how to create the code for image subtraction. So let's create a variable called img_sub and let's assign cv2.subtract function to this. This function takes in two arguments. First will be the first image which is img1 and the second is going to be img2. So now let us create the code for displaying the original images 1 and 2 and the subtracted image img_sub. So now that I've created the code, let us go ahead and execute it and see the output.

So as you guys can see, I have kept the original image 1 on the right, original image 2 on the left and the subtracted image which is our output can be seen at the bottom of the screen. As you all see, few parts from the actual or the original images have been subtracted at the background and the pixel values have been merged accordingly. Thank you. See you guys in the next lecture.

6. What is Bitwise Operation
============================

![288.png](./images/288.png)
![289.png](./images/289.png)
![290.png](./images/290.png)
![291.png](./images/291.png)
![292.png](./images/292.png)
![293.png](./images/293.png)

Hello everyone! In this lecture, let us learn about the bitwise operation. This is present in the arithmetic operations. This is a basic image manipulation process in CV. This operation is used to extract essential parts from an image. These processes helps us in image masking. We can use these processes to enhance the properties of an input image. We will be using the different gates for the bitwise operations, like AND, OR, XOR, and NOT. So now, let us see how the AND gate works.

This gate works like a multiplication operator. So, we will be needing minimum of 2 inputs. The base equation used is Y, that is the output, is equal to A into B. If you recall the truth table of the AND operation, you will notice that we require two 1s to be present, that is, both the inputs have to have the value 1, and only then our output will be also a 1. Now, the syntax we are going to be using is the bitwise_AND. This is going to be present in the cv2 library.

Now, let us have a look at the OR operation. This gate works like a addition operator. So, we will be needing a minimum of 2 inputs. The base equation is going to be as Y, that is, the output is equal to A plus B. Here, Y is the output, like said before, and A and B are the inputs. If you recall the truth table of the OR operation, you will remember that, even if we have only one 1 as the input, then the output will be a 1. The syntax you are going to be using here is the bitwise_OR.

This is present in the cv2 library. Now, let us have a look at the XOR gate working. This gate is used as an addition operator, but with an inverse inside of it. So, we will be needing a minimum of 2 inputs. The base equation is going to be Y, the output is equal to A plus B, but the entire output, that is A plus B, will be inverted. If you recall the truth table of the XOR operation, you will come across that only if there is a single 1 in the input end, then the output will be a 1.

But, if both the inputs are of the same signal, that is either 0 0 or 1 1, then the output will become a 0. The syntax we are using here is the bitwise_XOR. Like I have mentioned before, this can be found in the cv2 library. Last, but not the least, let us now have a look at how the NOT gate works. This gate works as an inversion operator. So, we will be needing only one input. The base equation is going to be Y, the output is equal to A bar, which is nothing but inverse of A.

The truth table of the NOT operator is, if the input is 0, then the output becomes 1, and vice versa. The syntax we are going to be using is the bitwise_NOT, and like the other three operations we saw, this can also be found in the cv2 library. Thank you. See you guys in the next lecture.

7. Bitwise Operation (Jupyter)
==============================

See the code [here](./11.ipynb)

Hello everyone. In this lecture, let us have a look at a third and last operation, that is the bitwise operation. So the first operation we are going to have a look at under bitwise is the AND operation. It is a multiplication operator. It needs minimum two inputs. So let's create a variable called bit underscore AND and let's assign the cv2 dot bitwise underscore AND function to this. It takes in three arguments. The first argument is going to be IMG1 which is our first source image.

Next is IMG2 which is our second sourced image. The third and last argument is the mask. This is the operation mask which is generally applied in the end result image. But in most cases this mask is none. So let us enter the word none over here. Now let us create the code for displaying the two original images, the bitwise AND image to the user. So now let me execute it and let us see our output. As you guys can see my first image is on the right.

My second image is on my left and my output image is what you guys see over here. A particular region has been overly highlighted. This is because the multiplication operation has been performed in the bitwise operator. So now let us proceed to the second operation which is the OR operation. This is nothing but an addition operator. So it performs addition operation bitwise. Like the AND operation it requires two inputs.

So let us create a variable bit underscore OR and assign cv2 dot bitwise underscore OR function to this. Now like the AND operation it requires three arguments. The first is IMG1. Second is IMG2 and third is our mask which again in our case is going to be set to none. So now let us create the code for displaying both the original images and the bitwise OR image also. So as you can see I have entered the code. Let us go ahead and execute it and see our output.

So as you can see the same two original images in the left and right and then our final output which is the OR operation image is present in the bottom. So now out of the four operations we have seen the first two. Let us now have a look at the third operation which is XOR. In this it first performs the addition bitwise operation and then to the answer of the addition bitwise operation is then inverted.

So to understand this in better terms let us say the addition gives us an answer 1. The XOR operation inverts this 1 to 0 and vice versa. So let us create a code for this. Let us create a variable called bit underscore XOR and let us assign the cv2 dot bitwise underscore XOR function to this. Like you guys guessed it takes in three arguments. Exactly the same three arguments your AND and OR operation took. So it's going to be IMG1 IMG2 and a mask which is going to be none.

So now let us create the code for displaying the three images. So now that I have created the code let us run it and see our output. As you guys already know the two original images the output image is seen below. So now let us have a look at the last operation. This is the NOT operation. What it does is it inverts your input image. So let's say we give 1 it is inverted to 0. If we give 0 it is inverted to 1. A very good example we can associate with the NOT operation is the film which we had when we were using the cameras in the past.

We would have a negative image, right? The NOT operation generates the negative of our image. So now let us create a variable called bit underscore NOT and assign the cv2 dot bitwise underscore NOT function. This time instead of three arguments this function takes in only two. The first being the source image and the second being the mask. As usual the mask in our case is going to be none. So now let us create the code for displaying the original image and the negative of the image.

So now let me run this code and see the negative of my first inputted or read in image. So as you guys can see on the right is my original image and on my left is the bitwise NOT operation image. In other words it is the negative of my original image. Overall arithmetic operations helps us in image masking and also helps us enhance the input images properties. So now that I have completed the different arithmetic operations I would like you guys to go ahead and change the thresholding values in image blending.

Try changing image 1 and image 2 the position in the image subtraction operation and try different images in the different bitwise operations which were AND, OR, XOR and the NOT operation. Thank you. See you guys in the next lecture.

## 7. Edge Detection

1. Edge Detection
=================

![294.png](./images/294.png)
![295.png](./images/295.png)
![296.png](./images/296.png)
![297.png](./images/297.png)
![298.png](./images/298.png)
![299.png](./images/299.png)
![300.png](./images/300.png)
![301.png](./images/301.png)
![302.png](./images/302.png)
![303.png](./images/303.png)
![304.png](./images/304.png)

Hello everyone! In this lecture, let us learn about Edge Detection. First, let us get to know what are edges. They are the sudden changes or discontinuities in an image. This shows us the significant transition in an image and also the boundary between different image segments. So, the image you see over here has two types of edges. Vertical edges and horizontal edges. So, why do we need Edge Detection? Edge Detection is used for extracting shape information, used for feature extraction, pattern recognition, and image morphology.

To carry out any of these techniques or these operations, there are four Edge Detection techniques, namely: Sobel, Prewitt, Laplacian, and Canny. We will be using the Canny Edge Detection technique in the upcoming lecture. Now, before we go to the next lecture, let us have a quick understanding on what is Canny Edge Detection. This is the most efficient and complex Edge Detection method available. There are four steps involved, and the steps are: Step 1: Smoothening the image with a filter.

Step 2: Computing the gradient using gradient operators. Step 3: Extracting the edge points. And finally, Linking and Thresholding. So now, let us understand a bit more about these steps. In step 1, that is the smoothening with filter, we are going to be applying the Gaussian filter to the image. In turn, this helps reduce the noise which are present in the image. The next step is to compute the gradient. So, we will be applying either the Sobel or the Prewitt operator in both X and Y direction.

And then, we shall compute the orientation of the gradient. In the third step, we are going to be using the non-maximum suppression to extract the edge points. Based on the gradient result, the edge detection is traced. We will be checking all the directions for maximum at the point. Then, the perpendicular pixels are compared with edge detection. If the value is low, then it is suppressed. Overall, as a result, it forms broken thin edges. In the fourth and final step, we are going to be linking and thresholding.

So here, we will be using the hysteresis method to fix the broken lines. We will have to iterate over the pixels and check if it is an edge. If so, then check the surrounding areas with the same direction it marks as the edge pixels. We will be using low and high threshold values. If my value is greater than the low threshold, then we mark it as an edge. But, if the value is greater than both the low and the high threshold value, then it is a strong edge pixel.

We will stop iterating when there is no changes present in the image. Thank you. See you guys in the next lecture.

2. Edge Detection (Jupyter)
===========================

See the code [here](./12.ipynb)

Hello everyone. In this lecture, let us have a look at Edge Detection. As we are going to be performing this operation live, please make sure you have either a camera, which is either default that is inbuilt or an external one. So now, let us go ahead and see how to create the code for Edge Detection. So, in any operation in OpenCV, our first step is to read in our library, which is cv2. Along with it, let us also read in numpy library as np. Our next step is to read in our camera frame.

So, let's create a variable called cap, and inside this, let's write cv2.VideoCapture. Now, inside this, I am going to be entering the value 0. This is because I am going to be using my default camera, that is the inbuilt camera present in my laptop. In case, you are using an external camera, please enter the value 1 within the brackets. So, now that I have read in the frame of my camera, our first step now, our first step is to create a while loop. So, while, let us say 1 because I want the loop to keep running till the time I'm asking it to stop so now creating two variables ret comma frame what I'm going to do is I'm going to read in the image or the frames captured by my camera one by one using the read function so now that I have read in the images one by one first what I have to do is display my original image so I'm going to say cv2.imshow. Let's call this window as live feed and give the variable frame over here. Okay, now after this what I want to do is that I want to be able to apply my canny edge detection so let's create a variable called img underscore edge and apply our cv2 dot Canny function over here. So this function takes in three arguments the first argument is going to be our frame or our source the next two arguments is going to be the minimum and maximum aperture values. Normally we can say aperture can be defined as an opening in a lens that's with respect to a camera where the amount of light falling through this lens is moderated so over here I have to give a minimum and maximum aperture value so in total I'm going to be giving two values and then I shall have a cluster of windows present. So first let's give the value let's say 10 comma 100 and let's see what our output is going to be for the aperture value 10 to 100 so using cv2 dot imshow I'm going to say edge detection on live feed as the name of my window and over here I'm going to give img underscore edge. Using the if cv2 dot waitKey let's give five milliseconds and zero x ff is equal to equal to ord let's say q then what I want to do is I want to break away from the while loop when this happens I have to first release my capture after that I have to destroy all my windows. So what we will do is we will first run with 10 minimum and 100 maximum aperture values then we shall try an another set of aperture values and each of these times the window will be individual that is I'll have my original as well as the edge detection present for these two values separately after which I'll have a total of four windows where one window will be my original image and the other three windows will have three different aperture value ranges Okay, so let's run this and see our output. So as you guys can see on your screen on the left we have the original or the live feed and on the right we have our canny edge detection using the values 10 to 100 as our aperture so I'm going to be showing the same output in all the images I'm going to show five fingers then four three, two and one. So you guys are seeing the output on your screen right now. After this what I'm going to do is I'm going to change the aperture values from 10 comma 100 to 100 comma 200 and then let us see our output so as you can see I've changed the values from 10 to 100 and from 100 to 200 so let's run the code all over again and see our output now so as you guys can see there is a big difference between the aperture values 10 to 100 and 100 to 200 you can see that there's no background noise or background edge detection which has been present in the values 10 to 100 so now what I will do is I'm going to now be adding a couple of more canny edge detection codes that is so let's say I'm naming this as apt 10 to 100 similarly I'm going to be having let's say 100 to 200 and between these two values that is between 10 and 200, so let's say 50 to 150 so these are the three aperture values I'm going to be having I'm going to create the code for the same and then let us go ahead and see how our output looks like so as you guys can see on your screen I have created the codes for 10 to 100 50 to 150 and 100 to 200 and also displaying the respective outputs together so let's first read in the camera image then let's execute this and see our output so as my images are too big for my screen right now what I'll do is I'll close my original image and only display the three canny edge detection images for you guys so on your screen what you guys see is on the left you have 10 to 100 on the right you have 50 to 150 and in the center you have 100 to 200 so I'm going to be showing you guys the same output I showed you for the two previous images which was 10 to 100 and 100 to 200 aperture values so I'm going to be showing you five fingers then four three two and one as you guys see on your screen there is a big difference in the edge detection for the aperture values which are present that is in the first image lots of edges have been detected in the second the number of edges have reduced finally in the center image you can see that only the essential edges are being detected whereas the others are not. So why don't you guys go ahead, try out different aperture values and see the output. Thank you. See you guys in the next lecture.

## 8. Morphological Operations

1. Morphological Transformations
================================

![305.png](./images/305.png)
![306.png](./images/306.png)
![307.png](./images/307.png)
![308.png](./images/308.png)
![309.png](./images/309.png)
![310.png](./images/310.png)
![311.png](./images/311.png)
![312.png](./images/312.png)

Hello everyone! In this lecture, let us understand what morphological transformation is. This is a collection of nonlinear operations. These operations are related to the shape or morphology of the image. We use them to change the shape of the image. These operations are neighborhood operations and, like mentioned previously, are nonlinear filters. An important note to remember is that these operations work only on a binary image. It removes imperfections and noises after the thresholding has been carried out.

So, the ultimate goal of these operations is to remove the imperfection. In other words, it's to clean up the image. So now, let's have a look at an image. So this is how my original image looks like. Now after converting it to the binary form, you notice that there is a position where the two images are overlapping. So, after performing the thresholding, you guys can notice that the gap between the two images has been removed. But, in the due process, some amount of noise is also present in my image.

So now let's take a look at another image. In this image, the both triangles have a gap between them. So, once I have converted to binary, my point is to merge the two triangles to reduce the gap. This has been done after the thresholding has been applied. Now, let us have a look at the different morphological operations that are present. So, the binary image, once converted, that is, can undergo an erosion operation, a dilation operation, morphological opening operation, a morphological closing operation, and a morphological gradient operation.

The other two operations which are pending are the top hat operation and the black hat operation. Thank you. See you guys in the next lecture.

2. Morphological Transformations - Initial Setup (Jupyter)
==========================================================

See the code [here](./13.ipynb)

Hello everyone. In this lecture, let us learn about morphological transformation and see how to program them. So our first step will be to read in our cv2 library and along with that also read in our NumPy as NP. So now that we have finished reading in the libraries, let us now go ahead and read in our image. So before reading in our image, please make sure that the image you guys are using has the salt and pepper noise present in it. The image which I will be using is going to be called Taj Mahal Color_Noise.

So now, let us now see how an image with salt and pepper noise looks like. So, using cv2.imshow, let us display the image. As usual, we will also have our waitKey, set to 0 and our destroy all windows function. So as you guys can see on your screen, this is how my salt and pepper image looks like. So before we dive into the operations, we will be needing a kernel to work with. So let us first create them and then have a look at the different operations.

So for creating a kernel, let's say we have a variable called kernel itself. So it's easy for us to understand it. We need a 5 x 5 matrix. So using np.ones, let us create a 5 x 5 matrix. And we are going to set it to an np.uint8 data type. Okay. So you guys would be wondering how this 5 x 5 matrix looks like. This 5 x 5 matrix will be filled with 1. So it will be 1, 1, 1, 1, 1, row. Column will again be 1, 1, 1, 1, 1. So the whole matrix will be present full of 1s.

Now that we finish the initial setup of our Jupyter notebook for the morphological transformations, in the coming lecture, let us have a look at the erosion and dilation technique. Thank you. See you guys in the next lecture.

3. Understanding Erosion and Dilation
=====================================

![313.png](./images/313.png)
![314.png](./images/314.png)
![315.png](./images/315.png)
![316.png](./images/316.png)
![317.png](./images/317.png)
![318.png](./images/318.png)
![319.png](./images/319.png)
![320.png](./images/320.png)
![321.png](./images/321.png)
![322.png](./images/322.png)
![323.png](./images/323.png)
![324.png](./images/324.png)
![325.png](./images/325.png)
![326.png](./images/326.png)

Hello everyone! Now that you have finished your initial setup of our Jupyter Notebook, let us now learn about what is erosion and the dilation technique. Let us first have a look at the image erosion. This operation is used to shrink the connected set of ones present in a binary image. This works similar to the AND operation. The symbol for this operation is a minus. It works magic when two components are unnecessarily merged. It is very useful for shrinking or diminishing the factors or features of an image, removing white noise, cutting off connections, and for removing protrusions.

So in this image you can see that there is a protrusion present. When I apply the image erosion, my protrusion is gone. The next image you will notice has a merged part which are present. Yes, the output of the image when I apply erosion is to remove or cut off the connection. This operation helps us remove the pixels which are present near the boundary as you guys can see on the screen right now. The structuring element is present where the 1 or the kernel size is used to remove the surrounding elements.

The next operation is the image dilation operation. This is used to expand the connected set of ones in a binary image. It works like an OR operation and the symbol for this is plus. This is the opposite of the erosion technique. It is used for merging, filling gaps in an image or joining broken parts in an image. It is also used in image restoration. Let's take this image over here. You can see that there are multiple dots or white spots which are present in this image.

When I apply the dilation technique, the output I get doesn't have any noise or any white spots which are present. Let's take another example. Let us say our output is as you see over here, where the two triangles are not merged. When I apply the dilation technique, I am getting a merged triangle. This operation is used to increase the object or the foreground area. The pixel value changes to 1 even if one pixel under the kernel has the value 1. Thank you.

See you guys in the next lecture.

4. Morphological Transformations - Erosion & Dilation (Jupyter)
===============================================================

See the code [here](./13.ipynb)

Hello everyone. In this lecture, the first operation we are going to have a look at is the erosion operation. So now let us go ahead and see how to create the code for an erosion technique. So, for the erosion technique, let us create a variable called img_err and inside this, let us assign the cv2.erode function. This function takes in three arguments. The first argument is going to be our source image. The second argument will be our kernel. This kernel is the structured element which we created just in the previous step.

So the variable here is going to be kernel. The third argument is going to be the number of times the erosion technique is going to be applied to our image. For the time being, let us set the number of times this technique is going to be applied as three. Once you guys are finished with the technique, you guys can go ahead and try changing the number of times or the iterations to be precise and see how the output changes. So let us run it. Good. We have gotten no error.

Now, let us go ahead and create the code for displaying the original image as well as the eroded image. By now, you guys are already an expert in this process. So as you can see, I have created the code. Let us execute it and see our output. So as you guys can see, on the top left, you can see the original image and somewhat near it, you can see our eroded image. You can clearly see the difference between the two images. So now, why don't you guys go ahead and try changing the number of iterations as I mentioned earlier and see how the image varies.

So now, on to our second operation, which is the dilation operation. Let us have a look at how the programming of a dilation operation is carried out. So for this operation, at this very moment, I will be using the original image. I am not going to be using the eroded image. But after we have finished using the original image, you guys can go ahead and try using the eroded image and also try changing the number of iterations the dilation technique is applied.

So, let us create a variable called img_dil and assign the cv2.dilate function to this. Like the previous erode function, the dilate function takes in three arguments. The first argument being our source image, the second argument being our kernel and the third argument will be the iterations. As usual, I am going to be setting the number of iterations to three. Like I said, once we have finished executing this operation and displaying the image, you guys can go ahead and try changing the number of iterations and instead of using the original image, try using the eroded image to see how the output varies.

So, let us run this code to make sure there is no error. Now, let us go ahead and create the code for displaying the original image as well as a dilated image. So, as you can see, I have already created the code. So, let us execute it and see our output. As you guys can see on your screen, there is a huge difference between the original image as well as the dilated image. So, like I mentioned before, imagine if you had used the eroded image. What could the difference be?

Go ahead and try it out. Thank you. See you guys in the next lecture.

5. Understanding Morphological Techniques
=========================================

![327.png](./images/327.png)
![328.png](./images/328.png)
![329.png](./images/329.png)
![330.png](./images/330.png)
![331.png](./images/331.png)
![332.png](./images/332.png)
![333.png](./images/333.png)
![334.png](./images/334.png)
![335.png](./images/335.png)
![336.png](./images/336.png)
![337.png](./images/337.png)
![338.png](./images/338.png)
![339.png](./images/339.png)
![340.png](./images/340.png)
![341.png](./images/341.png)
![342.png](./images/342.png)
![343.png](./images/343.png)
![344.png](./images/344.png)
![345.png](./images/345.png)
![346.png](./images/346.png)

Hello everyone. In this lecture, let us learn about the other morphological operations we have left. Image opening. This is a combination of the erosion and dilation technique. First, we will carry out the erosion operation. Then, we will carry out the dilation operation. The result we get is a union of all the operations of the structuring element inside the input image. This operation will round the corners and extend into the background of the image. The next operation is Morphological Closing.

This is a composition of dilation and the erosion technique. We will be applying the dilation technique, then we will have the erosion technique being applied. This will remove small holes from the obtained image. We will be applying the smoothening the contours into the image and this operation helps us Let us merge the narrow breaks or gaps which are present in the image. The next operation, ImageGradient. This is the difference between the erosion and the dilation technique.

The output looks like an outline of the object. So, first we have the erosion image, then we have the dilation image. These are the two inputs. The difference we are going to be getting will be the image gradient output. The next operation is top hat. This operation is the difference between the input and the opening image. So when I say input, I mean the original image which we used. So that's input1. Input2 for us is going to be the morphological opening image.

The difference between the two of them will give us the top hat image. The last operation is the black hat operation. This operation is a difference between closing and the input image. So, we will have the morphological closing image as input 1. Input 2 will be our input or original image. The difference between the two of them will be the black hat image. Thank you guys. See you in the next lecture.

6. Morphological Transformations - Opening & Closing (Jupyter)
==============================================================

See the code [here](./13.ipynb)

Hello, everyone. In this lecture, let's go ahead and see how to apply the morphological opening operation. So for this technique, let us create a variable called IMG_OPN and for this, we are going to be assigning the CV2.MorphologyEx function. Like all the previous techniques or operations we just saw in this lecture, this will also be taking taking in three arguments. The first argument is going to be our image source, so it will be IMG. The second operation is going to be the technique which we are going to be applying.

So in our case, we will be applying the morph_open technique over here. This is then followed by the kernel. So this kernel will be the one which we created at the starting of the lecture. So let's run it and make sure there is no. Now, let's go ahead and create the code for displaying the original as well as the opened image. So, as you guys can see, I have created the code, so let's execute it and see our output. So, the output you see is that the image is a bit clearer compared to the original image.

So, now, instead of using the original image, why don't you guys try using the eroded or the dilated image To see how the output image looks like. So now, that out of four we have seen the three operations, the last operation we are going to see is the exact opposite of the previous one. This operation is called the morphological closing operation. So now, let us have a look at how to create the code for this. So let's create a variable called img_clo and inside this let's apply the same function we used For the previous function, which is cv2.morphologyEx.

Like the previous operation, this will be taking in three arguments. The first being our source image. The second being the method we are going to be using, which in our case is going to be morph_close. And finally, it is going to take in the kernel. So let's run this and see if there's any error. So now that there has been no error, let us go ahead and create the code for displaying our original image as well as the morphological closed image. So now let us run this and see our output.

So as you guys can see, there is a difference between the original image as well as the closed image. So what I would like you guys to do is now try using the eroded or the dilated image instead Instead of the source image over here. There are three other remaining morphological operations, that is, the morphological gradient, top hat, and black hat. We would like you guys to go ahead and try these operations on your own. All you guys have to do is in the function, instead of having cv2.morph_close, change it with cv2.morph_gradient.

For the morphological gradient technique, CV2.morph_tophat for the top hat technique, and finally CV2.morph_blackhat for the black hat technique. At the same time, try using the eroded, dilated, and the original images in these three techniques in order to see the difference in the output. Thank you. See you guys in the next lecture.

## 9. Image Thresholding & Filtering

1. Simple Thresholding
======================

![347.png](./images/347.png)
![348.png](./images/348.png)
![349.png](./images/349.png)
![350.png](./images/350.png)
![351.png](./images/351.png)
![352.png](./images/352.png)
![353.png](./images/353.png)
![354.png](./images/354.png)
![355.png](./images/355.png)
![356.png](./images/356.png)
![357.png](./images/357.png)
![358.png](./images/358.png)
![359.png](./images/359.png)
![360.png](./images/360.png)
![361.png](./images/361.png)
![362.png](./images/362.png)
![363.png](./images/363.png)
![364.png](./images/364.png)
![365.png](./images/365.png)

Hello everyone. Welcome to the filtering and detection module. In this lecture, let us learn about simple thresholding. At first, let us understand the idea behind image thresholding. This is used to further simplification of visual data. This is the simplest method of image segmentation we will be using in this course. All operations under the image thresholding Or non-linear operations. We will be converting the grayscale images into binary images. Now, let us have a look at the working of thresholding.

In basic, the thresholding is assigned to two levels of the pixels. First, based on the threshold value provided. And second, on how it is either above or below the threshold value. If the value is, let's say, greater than Then, it is assigned as white. Else, we assign another value which is black. There are two types of thresholding. In this lecture, we will be learning about the first type, which is simple thresholding. Here, the pixels with values greater than a specified value, the operation is applied.

And we will be assigning these pixels with a standard value. So now, let us have a look at the simple thresholding operations. The first operation we are going to have a look at is called the binary operation. This is the simplest and most common type present. Here the destination pixel is set to the corresponding source pixel if the source value is greater or else it is set to zero. So source value is SRC which is going to be set to the maximum value as you guys can see over here.

Right above the equation you can find the value graph is the maximum value as you guys can see over here. You can find the value graph with the threshold line which is blue indicating when the destination pixel is being set to the maximum value and when it is being set to zero. We will be using Thresh underscore binary for this operation. Next, let's have a look at the binary inverted operation. Here, the destination pixel is set to zero if the source pixel value is greater Else, it is set to the source pixel value itself.

As you guys can see on the left, you can find the value graph where you can see the output. For this operation, we will be using Thresh underscore binary underscore inverse. For this next, let's have a look at the truncated operation. Here, the destination pixel are set to the threshold if the source pixel value is greater. Else, it is set to the source pixel value itself. On the left, you guys can see the graph where you can see how the values of the pixel changes.

We will be using Thresh_trunc for this operation. Now, let us have a look at the set to zero operation. In this operation, the destination pixel set to the source pixel if the source pixel values are greater, else it is set to zero. On the left, you guys can see the graph where you can see that if the source pixel value is greater, That is greater than a threshold value. Then the respective values are used else we are setting it to zero. Here we will be using the Thresh underscore to zero for this.

Finally, we will have a look at the sets to zero inverted operation. So in this operation, the destination pixels are set to zero. If the source pixel value is greater, else it is set to the source pixel value itself. On the left, you can find the graph. Graph where you can see the pixel values change. For this operation, we will be using THRESH_TOZERO_INV. In the coming lectures, you will learn about the adaptive thresholding that is the second type of thresholding.

Thank you. See you guys in the next lecture.

2. Simple Thresholding (Jupyter)
================================

See the code [here](./14.ipynb)

Hello everyone. In this lecture, let us first have a look at simple thresholding. For simple thresholding, let us first read in our OpenCV2 module, so import CV2. Next, let's read in our image. For this operation, I will be reading in the scenery_1.png. Our next step would be to convert this imported image into grayscale. So, IMG_Grey, this is going to be equal to CV2.CVT_COLOR within brackets IMG, cv2.COLOR_BGR2GRAY Now, all that is left for us to do is perform and set the simple thresholding and see the output.

So let us create two variables, ret, comma, simp, underscore, Thresh. This is going to be equal to CV2.Threshold. This function takes in four arguments. The first argument is going to be our grayscale image. The second argument is going to be our threshold value. Let us say I'm going to set the threshold value to 127. The third argument is the maximum value that can be present in our image. This value is going to be set at 255. So out of four arguments, we have finished three.

The last argument is our thresholding technique. I'm going to be using the cv2.thresh_binary technique over here. Now that we have finished applying our thresholding technique, the next step is to So, cv2.imshow, let's have a heading called simpleThresholdingImage, the variable for this will be simp_thresh, this will be followed by cv2.waitkey0 and cv2.destroy allWindows. So now, let us run this and see our output. As you guys can see on your screen, this is the output when we follow the binary thresholding technique.

There are other thresholding techniques also available. They are binary inverse technique, truncation technique, to-zero technique, and finally to-zero inverse technique. So before we move ahead to the adaptive thresholding, I suggest that you guys try Identify the different methods which are present and also try changing the threshold value in each of these adaptive thresholding methods this way you will be able to identify and see how the image changes between the different methods and between the different threshold values.

Thank you. See you guys in the next lecture.

3. What is Noise in an Image
============================

![366.png](./images/366.png)
![367.png](./images/367.png)
![368.png](./images/368.png)
![369.png](./images/369.png)
![370.png](./images/370.png)
![371.png](./images/371.png)
![372.png](./images/372.png)
![373.png](./images/373.png)
![374.png](./images/374.png)

Hello everyone. In this lecture, let us understand what is noise in an image. Noise is nothing but random variations present in an image. These variations can be of brightness or color. The degradation in an image are by an external source. The major reason for noise in an image comes down to three reasons. Noise being sent electronically, sensors getting heated up while recording, and by varying the ISO factors. When it comes to Noise, there are 4 types: Impulse, Gaussian, Poisson, and Speckle.

Now, under Impulse, we have Salt, Pepper, and finally Salt and Pepper. Let us now look into how a Noise looks in an Image. This is our Image without any Noise present. If a Noise is present, then these are how your images will look like for Speckle, Impulse, Poisson, and Gaussian. For this lecture and the upcoming ones, let us focus on the impulse type of noise alone. This type of noise is based on an impulse function. In a discrete world, the value 1 is present at a single location, while in a continuous world, the idealized function will have a unit area.

Like mentioned before, there are three types of impulse noise. The Salt Noise is when there is an addition of random bright spots in our image. The Pepper Noise is when there is an addition of random dark spots. And finally, the Salt and Pepper Noise. This is an addition of both dark and bright spots in the image. This type of noise is also called a data drop-out noise. This type of impulse noise we will be using in the forthcoming lectures. Thank you. See you guys in the next lecture.

4. Sobel Filter-Using Gradients
===============================

![375.png](./images/375.png)
![376.png](./images/376.png)
![377.png](./images/377.png)
![378.png](./images/378.png)
![379.png](./images/379.png)
![380.png](./images/380.png)

Hello everyone. In this lecture, let us learn about the different image gradients. Image gradient can be defined as a measure of change in an image function in the directions x and y. So, what does it do? It measures the sharpness of the image, then creates a derivative of the dn values, that is, the digital neighborhood values of the neighborhood pixels. Sharper images will have a higher image gradient. It gives us an information about the magnitude of the image and the direction of the gradient.

So now, let us understand about the Sobel operator what we are going to be using in the upcoming lecture. This is a joint Gaussian smoothening operator that works along with differentiation operations. We next have to calculate the mixed image derivatives. After this, we will be applying the Sobel operator. For image derivative calculations, we will be using this function you see over here. In Sobel filter, we have two cases. They are X image derivative and Y image derivative.

Thank you. See you guys in the next lecture.

5. Sobel filter-Using Gradients (Jupyter)
=========================================

See the code [here](./15.ipynb)

Hello everyone. In this lecture, let us have a look at image gradients using SobelFilter. So in programming, our first step would be to import our libraries. So let's import our CV2 library, along with it, let's also import NumPy library as NP and we also need to import our data visualization library. So let's import from matplotlib, let's import our pyplot as plt. Along with this, in order to make sure the backend and the frontend of the plot is inline, let us also give a line % or modulus matplotlib space inline.

So let's run this to make sure our libraries are imported as required. After this, we have to read in our image. So let's create a variable called IMG and let's assign this the CV2.imRead function and inside this, I will be calling black and white.jpg and I will make sure I am setting the flag as 0 over here. So once I have read in the image, my next step is to apply the Sobel filter. But before we apply that, an important information we have to keep in mind is that this filter is resistant to the different noises present in an image.

So, let's go ahead and create a variable called img_sob and assign the cv2.Sobel function to this. This function takes in five arguments. The first argument is going to be our source image. The second argument is the depth. This is the depth of our output. So let us set the depth to cv2.CV_64F. So I finished two arguments. The next two, that's the third and the fourth argument will help us determine in which direction the gradient is going to be applied in.

So these two arguments are DX and DY. So let's set the DX as 1 and DY as 0, indicating that I want the gradient to be This is going to be applied in the x-axis and not in the y-axis right now. Last but not the least, the fifth argument is the extended Sobel kernel size. So the k-size is going to be set as 5 for the time being. So let's run this to make sure there is no error. So at this point you guys could be asking me why are we keeping k-size as 5, x-direction as 0.

At this point, this is the values which I am going to be setting so that we get to see the output. Afterwards, I would request that you guys go ahead, try changing the case size first, then try changing instead of applying the kernel in the X direction, let us apply it in the Y direction and then try the combination of both to see the output. So now we're going to write the code for displaying the image for us. So we will be using the PLT or the matplotlib library for displaying.

So PLT.subplot, inside this, let's give 1, 2, 1. As you all know, 1, 2 indicates the row and columns which are required. And the last value one represents the position. So this is followed by plt.im show. I want to display the original image. So I'm going to say img, cmap is equal to gray. After this, I'm going to say plt.title and I'm going to give the name original image, okay? After this, I have to make it in a manner where both my x-axis and the y-axis is not displayed.

So, I'm going to say plt.xticks, that is T-I-C-K-S, inside brackets, let me just open and close my square brackets. So, similarly, plt.yticks, open and close round brackets, open and close square brackets. So now, I have written the code for displaying our original image. So now let us create the code for displaying our Sobel image. So the two lines will be the same, plt.subplot because this has to be in the second position, plt.imshow, this will be img_sob, cmap is equal to gray.

Then this is followed by our title, so plt.title, let's call it SobelXImage, plt.xticks, let's close it, along with plt.yticks, open and close, square brackets. So now that I've finished giving the instructions for displaying my original image as well as my SobelXImage, next I have to say plt.show, only then will my images be displayed. Displayed. So let's see how my image looks like. So as you guys can see, maybe in my screen right now, it is not very clear for you people.

So in your screen, try zooming it in in order to see the output more clearly. You can see the intensity changes in the x-axis in the output image. So you guys can go ahead, like I mentioned, try changing from x-axis to y-axis and also try changing the kernel size. Thank you. See you guys in the next lecture.

6. Laplacian Filter-Using Gradients
===================================

![381.png](./images/381.png)
![382.png](./images/382.png)
![383.png](./images/383.png)
![384.png](./images/384.png)
![385.png](./images/385.png)
![386.png](./images/386.png)
![387.png](./images/387.png)

Hello everyone. In this lecture, let us understand the other two image gradients which are present. Let us first see the Scharr filter. This will be using the Scharr operator and it calculates the X or Y image derivatives. This operator provides us with a better result than Sobel at times. The next filter is the Laplacian filter. This is used to calculate the Laplacian of the image, we will be using this relationship, which is, Delta SRC is equal to dou square SRC by dou x square plus dou square SRC by dou y square.

The derivative of this filter can be found using the Sobel derivative. Thank you. See you guys in the next lecture.

7. Laplacian Filter-Using Gradients (Jupyter)
=============================================

See the code [here](./16.ipynb)

Hello everyone. In this lecture, let us understand image gradients using the Laplacian filter. For this filter, our first step would be to import CV2. The next step would be to import NumPy as NP and from the matplotlib library, we will be importing PyPlot alone and this shall be imported as PLT. In order to make sure that the back end and the front end of our plots are inline, we will be giving % or modulus matplotlib space inline. So let's run this and then let's read in our image.

I'm going to be reading in the image in the variable img using cv2.imread. The name of my image is going to be black and white image and I shall make sure my flag is set to zero. Now that we have read in our image, our next step is to apply the Laplacian filter. Just a quick note and important information we have to keep in mind. This is that the Laplacian filter is a derivative of the Sobel gradient or Sobel filter. It highlights the regions of rapid intensity change.

So to do this, let us create a variable called img_lap and assign the cv2.laplacian filter to this. This filter takes in two arguments. The first being our source image and the second being the depth of our image. I'm going to be using the depth as cv2.cv_16u. So let's run this to make sure there is no error in our code. Now let us go ahead and create the code for displaying our image. We will be using the plt code or the plt library for displaying of the images.

So plt.subplot and inside this I'm going to get the values 1, 2, 1. Here as you all know 1, 2 is for the number of rows and columns respectively. And the last one represents the position. This is then followed by plt.im show and this will have our original image, comma. The cmap will be set to gray. This is then followed by plt.title and over here I'll give original image. So after the title, I'm going to create the code so that x-axis and y-axis values are not going to be displayed in my image.

So I'm going to say plt.xticks within brackets, open and close my square brackets. Similarly, plt.yticks with inside the brackets, open and close square brackets. Now let us do the same thing for displaying our Laplacian image. The only difference will be that when I do plt.subplot, I will be giving 1, 2, to indicate that it's going to be in the second position. So then, I'll have plt.imshow, over here, I'll have img_lap, cmap, again will be set to gray, then plt.title, let's give the title of this image as Laplacian image, so, then, as usual, plt.xticks, open and close square brackets, followed by plt.yticks, open and close square brackets.

Last but not the least, I have to give plt.show to display the image to us. So, as you guys can see, I have the original image followed by the Laplacian image. So at this point, maybe in my screen, you guys may not be able to see the Laplacian image very clearly. So in your screen, if it is not clear also, please go ahead, zoom into the image to see the output. So now that you have learned about the Laplacian filter, there is another filter called the Scharr filter.

The function used over here is cv2.Scharr, that is capital S, C-H-A-R-R. This takes in four arguments. The first being the input image. The second being the depth, which can be either CV2.CV_16U or cv2.CV_64F. Then you have the DX and DY, which is the X axis or the Y axis in which the Scharr filter has to be applied. So why don't you guys go ahead, try the Scharr filter for the image. Thank you. See you guys in the next lecture.

## 10. Image Segmentation

1. What is Image Segmentation
=============================

![388.png](./images/388.png)
![389.png](./images/389.png)
![390.png](./images/390.png)
![391.png](./images/391.png)
![392.png](./images/392.png)
![393.png](./images/393.png)
![394.png](./images/394.png)
![395.png](./images/395.png)
![396.png](./images/396.png)
![397.png](./images/397.png)
![398.png](./images/398.png)
![399.png](./images/399.png)
![400.png](./images/400.png)
![401.png](./images/401.png)
![402.png](./images/402.png)

Hello everyone. Welcome to the Image Segmentation module. In this lecture, let us learn what is Image Segmentation. This is a process of clustering an image into several regions. This clustering is based on features or pixel similarities with its neighbors. We can declare the segmentation operation successful or good when two points are satisfied. The first being, the pixels in the same category must have the same grayscale value. This will form a connected region.

The second being, the neighborhood pixels which are present in different categories must have dissimilar values. The pixels that are present in the same category have a few properties which are common to all of them. They will have similar pixel values. They will be forming a connected region in the image. They will also have a similar color value in color segmentation. The image segmentation process can be applied to an original image and can also be applied after filters and transformation operations are applied onto the image.

Now, let us have a look at the different image segmentation techniques. There are five of them and they are threshold based segmentation, edge based segmentation, segmentation based on clusters, deep learning and region growing. Now, let us have a look at the different applications using image segmentation. We are able to use this in object detection. Image segmentation plays a very important role in self-driving cars. In the field of machine vision, image segmentation helps us in locating objects and boundaries.

In the field of medical imaging, image segmentation is used to highlight tumors and other image related items. In video surveillance, image segmentation is used for human segmentation and pattern recognition. Thank you. See you guys in the next lecture.

2. Understanding Cluster based Segmentation
===========================================

![403.png](./images/403.png)
![404.png](./images/404.png)
![405.png](./images/405.png)
![406.png](./images/406.png)
![407.png](./images/407.png)
![408.png](./images/408.png)
![409.png](./images/409.png)
![410.png](./images/410.png)
![411.png](./images/411.png)
![412.png](./images/412.png)
![413.png](./images/413.png)
![414.png](./images/414.png)
![415.png](./images/415.png)
![416.png](./images/416.png)

Hello everyone. In this lecture, we will get to know about the cluster-based segmentation, which we will be using in the next lecture. In cluster-based segmentation, we will be creating a cluster based on similar pixel values. In other words, it's a collection of similar elements. The entire image is broken down into segments by creating clusters of similar valued pixels. These are the commonly used cluster-based algorithms, k-means, hierarchical, and mean shift.

Cluster-based segmentation is widely applied in the method of segmentation and AI. The cluster is represented by using the values from the centroid. The classification is done based on the similarity with the cluster centroid. The clusters are formed by using any one of the algorithms of hierarchical clustering, k-means clustering, and mean shift, i.e., density estimation. As an output, if you see, there are four types of clustering. [unclear], hierarchical, dendrogram, k-means, and clustering in general.

The corresponding graphs are represented below the outcomes for the clusters. Now, let us have a look into what the working principle is of k-means clustering. It employs partitional clustering and is performed on a large data set. We have to set a selection of optimum number of clusters. Now, after determining the number of clusters, we calculate the centroid for each of these clusters. Next, we will have to classify each pattern to the closest centroid.

After this, we will have to recompute the centroid and then cluster the neighborhood pixels close to the centroid. These steps are repeated until a convergence is met. The convergence parameter is no reassignment of any pattern from one to the other. Finally, we are going to be minimizing the squared error. So, now that we know what's the working principle of k-means clustering, let us now understand what are the pros and cons of k-means. It is easy to implement.

The time complexity of the program is very less. This process yields a better outcome than the hierarchical clustering. But, we will not get rich visualization of the cluster details. And, the step of selecting the clusters plays a vital role in k-means clustering. Thank you. See you guys in the next lecture.

3. Image Segmentation (Jupyter)
===============================

See the code [here](./17.ipynb)

Hello everyone. In this lecture, let us learn how the programming works about image segmentation. So, for this operation, let us import our OpenCV library and also import NumPy as NP. Now, we have to read in an image. So, let us create a variable called IMG and inside this, using cv2.imread, let us read in an image. I will be reading in the Scenery.png image. Now, that we have finished reading in our image, let us convert our image into the RGB color space.

So, to do this, I am using a variable called IMG_RGB. This is equal to cv2.cvtColor. Within brackets, I am giving img, cv2.COLOR_BGR2RGB. So, now, I have converted my image from BGR to RGB. So, now, let us go ahead and reshape our image. So, let us create a variable called IMG_RES for reshape and this is going to be equal to IMG_RGB.reshape. Why are we using IMG_RGB? Because, for this process, I have to be using the color converted image. So, over here, I am going to give the values minus 1 comma 3.

We will be converting the image into a 2D shape. Okay. So, now, let us run this code. The next step is to float convert our image. So, now, we will be converting the 2D data type into a float. So, for this, we will use the variable, let us call it as vec. And using np.float32, I will be passing in the variable IMG_RES. So, after float conversion, we have to create our termination criteria for the algorithm. This means that the program will stop if this particular criteria is met.

So, what is this termination criteria? And, when or should the program stop? The program should stop if no cluster assignment occurs, or the number of iterations has been reached, or if the epsilon value is lesser than the specified value. So, let our termination criteria be called crit. And inside this, I am going to be assigning the cv2.TERM_CRITERIA_EPS plus cv2.TERM_CRITERIA_MAX_ITER. Now, I have to enter two more datas. The first is the number of iterations.

So, let us set the number of iterations to, let's say, 1000. This value is being set by me. You guys, after the session, can go ahead, change the number of iterations, and the epsilon values, and other values, as I mentioned, down the lecture. Along with this, let us also set the epsilon value to 0.2. So, let's run this to make sure there is no error. So, now, let us create the k means cluster for us. So, let us set the number of clusters as k, and let the value be set as 3.

Then, let the number of attempts be set as, let's say, 10. So, now, for the clustering. Here, I am going to create three variables called ret, labels, and center. Using the cv2.kmeans function, I am going to be doing the k-means clustering. This will take in six arguments. The first argument is going to be our sample image. The sample image we are going to be giving is the image after float conversion. So, I have to give vec over here. Next, it is followed by the number of clusters, which is k.

Okay. Next, as we don't need to store any input or output integer for the clusters, we will be providing the keyword none over here. Now, the fourth argument will be the termination criteria. So, our variable is crit. This is then followed by the number of attempts. This is the number of times the algorithm is going to be executed. So, the variable for number of attempts for us is attempts. Last, but not the least, is the flag. This will specify how the initial centers is to be taken.

We will be using cv2.KMEANS_RANDOM_CENTERS as our flag. The cv2.kmeans function returns the compactness. That is, the sum of the square distances, a label array and the array of cluster centers. Now, that we have finished the k-means clustering, we have to carry out uint8 conversion. This is nothing but converting the array of cluster centers into 8-bit. So, let's create a variable called center and assign np.uint8 and the argument is going to be center.

Now, we will be converting the pixels to the centroid color and make it a single array. So, let us first create a variable called img_seg and inside this we will be setting center[label.flatten()]. This label.flatten should be inside square brackets. Let us now reshape our image_seg to our original image. So, img_seg will be equal to img_seg.reshape(img.shape). So, the mistake I made over here is, in my k-means clustering, I gave the label array name as labels.

But over here, I simply type the name as label. So, now, let us create the code for displaying the original and the segmented image. So, as you can see, I have created the code for displaying the segmented and the original image. So, let us run it and see our output. So, as you can see on the left is my original image and on my right is my segmented image. So, the output can be seen in which all colors has been segmented as per our input image. There are a number of things you guys can play around and change with.

For starters, you guys can change the number of iteration and the epsilon value. Next, you guys can change the number of clusters as well as the number of attempts for the algorithm to be run. You can also create a loop that is an incremental for loop for checking the output for different cluster values. So, why don't you guys go ahead and try these out. Thank you. See you guys in the next lecture.

## 11. Feature Extraction

1. What is Feature Matching
===========================

![417.png](./images/417.png)
![418.png](./images/418.png)
![419.png](./images/419.png)
![420.png](./images/420.png)
![421.png](./images/421.png)
![422.png](./images/422.png)
![423.png](./images/423.png)

Hello everyone. In this lecture, let us learn about Feature Matching. Let us first understand the feature. This is a piece of information which is needed for solving a task. This feature can be something as simple as a box or as complex as a mole present in the face in an image or a minute detail in the image you guys see right now to find and match. We can classify features into two categories. The first being Key Point Feature. This is able to use specified locations in the image to extract the features.

And the specific locations could be mountain peaks, doorways, etc. The second being Edges. This is based on orientation and local appearance of the object. It also uses indicators of the object boundaries and occlusion events to get the features. Now that we know what is a feature, let us understand Feature Detection and Matching. Detection is finding the interest points on the image. Description is the local appearance which is described some way under the change of translation and illumination.

Matching image. This compares the descriptors and next it is used to find the locations X and Y in both the images. These three, detection, description and matching are the few components in the feature detection and matching. Now, let us have a look at interest points. These points are also known as feature points. Direction of boundaries in the images changes abruptly. These are intersections between two or more edge segments are created. So now, let us have a look at feature matching.

Interest points are detected in the images. The feature matching is performed after feature and descriptors are extracted. Now, let us have a look at the different steps for feature detection and matching. The first four steps will be for feature detection and the fifth step will be to carry out the matching. So, the first step is to find the distinctive key points. The second step is to define the region around these key points. The third step would be to extract and normalize the regions.

And finally, we will be computing the descriptor. The fifth step would be for the feature matching. So, here we will be performing the matching operation. Thank you. See you guys in the next lecture.

2. Understanding HOG
====================

![424.png](./images/424.png)
![425.png](./images/425.png)
![426.png](./images/426.png)
![427.png](./images/427.png)
![428.png](./images/428.png)
![429.png](./images/429.png)
![430.png](./images/430.png)
![431.png](./images/431.png)
![432.png](./images/432.png)
![433.png](./images/433.png)
![434.png](./images/434.png)
![435.png](./images/435.png)
![436.png](./images/436.png)
![437.png](./images/437.png)
![438.png](./images/438.png)
![439.png](./images/439.png)

Hello, everyone. In this lecture, let us understand what is Histogram of Oriented Gradients or shortly known as HOG. When talking about machine learning, feature engineering is a game changer. HOG is one of the most important or used methods to extract the feature from an image. This is one of the widely used operations for object detection. We are able to focus on a structure or shape of an object. In order for us to be able to break down the image, HOG utilizes cells and blocks.

These cells and blocks will run over the image to extract the necessary features. Now, let us have a look at the HOG process. First, we will be applying the HOG or the Histogram of oriented gradients. The next step, we will have to carry out the feature descriptor and compute the gradient values. Now, we will apply the point discrete derivative mask in both x and y direction. The fifth step will be to filter the image with kernels. We might have to apply other masks like Gaussian smoothening, sobel operators to name a few.

In the seventh step, we will have to create the cell histogram for our image. Here, for each cell, we will have to find the magnitude and direction. After this, we will be applying block normalization. In the final step, we will be using the output for object recognition. So, let's take this image which you guys see on your screen right now. I am going to be applying the HOG process and we will be getting the following outputs for our image. Thank you. See you guys in the next lecture.

3. Feature Matching - Using HOG (Jupyter)
=========================================

See the code [here](./18.ipynb)

Hello everyone. In this lecture, let us have a look at feature matching using HOG. Let's open up our Anaconda Navigator. Inside our Anaconda Navigator, let us open up the cmd.exe prompt. Now, let us install our skimage. So you cannot directly install skimage like you did your OpenCV. If I do so, this is the error message I will be getting. The error message will simply say that there doesn't exist an skimage library. But the skimage library in Python is under the name of scikit-image.

So when we run this, it will install the package which is required for us. Depending upon your net speed and computer processing power, this method may take a minute or two. So once your skimage has been installed in your computer, please open up Jupyter Notebook. So now that the installation is done, I am going to open up my Jupyter Notebook. So in Jupyter Notebook, let us first import our cv2 library. Once we have imported this, our next step is to import the data visualization library, which is from matplotlib, we will be importing pyplot as plt.

And in order for our plot and background etc to be proper, we will also be providing the modulo symbol along with it, matplotlib inline. The next step, what we will have to do is importing our image processing library. This will be our skimage. But from our skimage, we will be needing to import only a few libraries. So from skimage dot feature import hog. Also, from skimage, let us import data and exposure. So while this is imported, our next step would be to read in an image.

For the image which we will be using for this operation, I will be using my favorite image, which is scenery dot png. Now, if we have finished reading in our image, what we have to do is we will have to perform the hog operation on the image. So to perform the hog operation, let us create two variables. fc, image underscore hog. Okay. Now, we will be using the hog function. So this hog function takes in five arguments. I will be explaining the arguments one by one.

The first argument is our source image or our read-in image, which is IMG. The next argument is the number of orientations. This we are going to be assigning a value of eight for this purpose. After orientation, our third argument is going to be number of pixels per cell. And for this, I'm going to give a number of 16, 16, which means that in each cell, there is going to be a 16 cross 16 pixel setup, which is going to be present. So our fourth argument is going to be the number of cells per block.

Okay. So over here, I'm going to give a value of 1 comma 1. Our fifth argument will be a condition for visualization. Okay. So I'm going to say visualization or visualize to be more precise. This is going to be equal to true. Our sixth argument and a final argument is going to be multi-channel. And this is also going to be set to true. So because my whole line is going to be so much that you guys are not going to be able to see the text clearly. I am putting the multi-channel, which is equal to true argument in the next line.

So let's run it and make sure our program is correct. So I have not gotten any errors. This means that the HOG process has now been applied to my image. Our next step is to rescale the image. So let's create a variable called rescale underscore int. Okay. And we are going to be using exposure dot rescale underscore intensity function over here. This function takes in two arguments. The first being the image on which the HOG process has been applied and we have gotten our output.

So here that image is going to be IMG underscore hog. The second argument is going to be the range which provides the maximum and the minimum intensity value of our input image. So in underscore range is equal to minimum value will keep it as zero. Maximum value will keep as 10. So now let us run it. So that now we have finished even rescaling our image. Our next step is to display the original as well as the hog applied image. So how do we do this? We will not be using our usual setup where we use cv2.imshow original image, cv2.imshow operational image.

Then we say cv2.destroyAllWindows. This is not going to be used here. We will be using the data visualization library matplotlib over here. So let us create two variables. Figure comma in a tuple a1 comma a2. This is going to be equal to plt dot subplots 1 comma 2 comma fig size is equal to 12 comma 6 comma. Now I wanted to tell it to share the x-axis and the y-axis. So I'm going to say sharex is equal to True. Similarly, sharey is equal to True. So now that I have finished this, now I have to assign a1 one set of image and a2 another image.

So a1 dot axis is going to be off. This implying that I do not want to see the axis values in my image. Next, a1 dot imshow is going to be my original image. So img. Next, I am going to assign a title. So a1 dot set underscore title. This is going to be original image. Now let us do the same thing for our hog image also. As you guys can see, I have now created the code for displaying the a2 image and I have also shown plt dot show over here. So let's execute it and see our output.

So the output you guys are seeing is the first, the original image. Second, the feature matching using hog has been carried out. So what you guys can go ahead and do is, one, try different images. Two, you guys can go ahead, try changing the orientation, the number of pixels per cell, the number of cells per block and also you guys can try changing the minimum and maximum value of intensity. Thank you. See you guys in the next lecture.

## 12. Motion Detection

1. What is Motion Detection
===========================

![440.png](./images/440.png)
![441.png](./images/441.png)
![442.png](./images/442.png)
![443.png](./images/443.png)
![444.png](./images/444.png)
![445.png](./images/445.png)
![446.png](./images/446.png)
![447.png](./images/447.png)
![448.png](./images/448.png)
![449.png](./images/449.png)
![450.png](./images/450.png)
![451.png](./images/451.png)
![452.png](./images/452.png)
![453.png](./images/453.png)
![454.png](./images/454.png)
![455.png](./images/455.png)
![456.png](./images/456.png)
![457.png](./images/457.png)

Hello everyone and welcome to the Motion Detection module. In this lecture we will learn about motion detection. This is the process of detecting the change in an object. If a camera is static like the ones present in the security systems then the view through this camera will be a fixed point. Moving cameras like the ones in a self-driving car or a bank surveillance system which have a 360 degree rotation then the view through these cameras will be a moving point.

So in motion detection it measures the change in speed or vector of the object. Motion detection is used in several places. In the surveillance application it can be used for motion detection. That is when a person walks in front of a home security system then the security system can be activated. It can be used in traffic cameras for vehicle tracking to make sure no one is jumping a signal and many other applications. Then it can also be used for people counting.

This can help say stores track the number of people who are entering and leaving their store and the number of people who walk past their store everyday. In control applications it is used for object guidance. This will help a car know when to stop and how much distance before which it has to stop. Next it is used in automatic guidance in self-driving cars. Helping these cars to make sure they do not crash into each other. Finally it can be used to track the heads in a conference.

So in motion detections what are the general steps involved. First the video is broken into multiple frames. Next back to back images are considered. After this we will be converting the images into grayscale. Now we are able to notice and find the difference between the grayscale features. If there is a significant difference between the images then we can conclude that a motion has occurred. Thank you. See you guys in the next lecture.

2. Understanding Dense Optical Flow
===================================

![458.png](./images/458.png)
![459.png](./images/459.png)
![460.png](./images/460.png)
![461.png](./images/461.png)
![462.png](./images/462.png)
![463.png](./images/463.png)
![464.png](./images/464.png)
![465.png](./images/465.png)
![466.png](./images/466.png)
![467.png](./images/467.png)

Hello everyone. In this lecture, let us learn about the dense optical flow. Here, we will be considering all the points present in the frame, whereas in the previous, it was the sparse feature set which we were considering. A two-channel array vector will be generated in the dense optical flow. In these, the vectors will have to find the magnitude and the direction. This optical flow is visualized through colour code for ease of understanding. The direction of the object is marked by the hue value of the image and the magnitudes to the value plane.

Thank you. See you guys in the next lecture.

3. Dense Optical Flow (Jupyter)
===============================

See the code [here](./19.ipynb)

Hello everyone! In this lecture, let us learn about the Dense Optical Flow using Jupyter Notebook. Our first step would be to import the necessary library. So let's import cv2 and import NumPy as NP. Our next step would be to read in our image. The image we are going to be reading in is going to be stored in the variable called Video. And over here, using cv2.VideoCapture, let us read in the video, PeopleWalking.mp4. Our next step is to read in the images from this video and color change them.

So let's create two variables called ret, frame and inside them using video.read, let's store the frames. The next part of this code would be to color change. So let's create a variable called frame_gray using cv2.cvtColor. Let's change the color from BGR to gray using cv2.COLOR_BGR2GRAY. Now, our fourth step. We have to now create a variable called, let's say, zeros. And inside this using np.zeros_like. And inside this, let's give the shape of frame.

In this, we are going to set up zeros. Inside square brackets, let's give dot, dot, dot, comma, one, indicating the first column of the entire array. I'm going to set it to 255. Now, we are going to be using a while loop. In this code, we are going to be applying our dense optical flow. So while let's create two variables called ret, comma, IMG. And inside this, let's do video dot read. In the next line, [unclear]

Sorry, calcOpticalFlowFarneback is what we are going to be using here. So here, we have to mention few arguments. The first argument is going to be the originally converted grayscale image. In our case, the originally converted grayscale image is frame underscore gray. So let's enter frame underscore gray over here. The next argument is going to be the recently converted frame, which we just did in the while loop. So this is going to be IMG underscore gray.

Okay, good. Now we have finished two arguments. We are going to be providing our flow as none now. So let's give none. Now we are going to be giving the pyramid scaling. So let's give this value as 0.5. Next, we are going to be giving the level, which is three. Next is window size. That is winsize. This is going to be 15. This is then followed by the number of iterations. In our case, it's going to be three. Then poly underscore n and poly underscore sigma, which is going to be 1.2 comma 0 for us.

All right. Now, after this, we are going to be creating the variables for converting from Cartesian to polar. So, conversion from Cartesian to polar. So, let's create two variables called magnitude and angle, ang. So here using cv2 dot cartToPolar. We will have to use this function and over here, we are going to be mentioning the following. So, the optical flow. So, opt underscore flow and inside square brackets three dots comma 0 and then again opt underscore flow three dots comma 1.

So, here that is I'm converting for zeroth and the first column of the flow I'm converting to polar. So, now after conversion, what we need to do is we have to carry out a small calculation. So, let us say zeros in square brackets dot dot dot comma 0 sorry. This is going to be equal to ang into 180 by np dot pi by 2. Okay. Similarly, we have to do the same for the second column. So, zeros dot dot dot comma 2 for the second column. So, this is going to be equal to cv2 dot normalize and inside this I have to enter few values or arguments correct.

So, here I'm going to provide the source as mag then the destination is going to be none. Then I need to give the alpha and beta values which are going to be 0 comma 255. Finally, I need to give the type. The type of normalization here is going to be cv2 dot NORM_MINMAX. So, now that I have finished this step, my next step is going to be converting back to RGB or BGR. So, here I'm going to create a variable called IMG underscore BGR and this is going to be equal to cv2 dot cvtColor over here.

So, here I'm going to give zeros comma cv2 dot COLOR_HSV2BGR. So, now that I've finished this, using cv2 dot imshow. So, over here let's name the window as dense optical flow and we have to give the frame as IMG underscore BGR. As usual, we are going to be doing if cv2 dot waitKey, let's give the value as 30 and 0xFF is equal to equal to ord('q'). I'm going to say break. Now, our usual step. We have to do video dot release and cv2 dot destroyAllWindows.

So, now let's execute this and see the output. Sorry guys, over here I made a small mistake. Here poly n is going to be set as 5. Poly underscore sigma is going to be set as 1.2 and the flag will be set as 0. So, now that you have changed this mistake, let us go ahead execute it and see the output. So, this is the output you will be getting for the dense optical flow for the video people walking. So, yes, this video is going to be a bit slow compared to the previous output which you guys saw.

This is because it's taking some time to execute the output. You guys can compare this with the original video. Thank you. See you guys in the next lecture.

## 13. Project

1. Cartoonify
=============

![468.png](./images/468.png)
![469.png](./images/469.png)
![470.png](./images/470.png)
![471.png](./images/471.png)
![472.png](./images/472.png)
![473.png](./images/473.png)
![474.png](./images/474.png)
![475.png](./images/475.png)
![476.png](./images/476.png)
![477.png](./images/477.png)
![478.png](./images/478.png)
![479.png](./images/479.png)
![480.png](./images/480.png)
![481.png](./images/481.png)
![482.png](./images/482.png)

See the code [here](./20.ipynb)

Hello everyone. Welcome to the project module. In this lecture, we will have a look at the Cartoonify project. But, before we dive into the project, let us have a very quick understanding of what is Cartoonify. This operation is used to convert an actual image into a cartoon look form. The concepts used by us in this lecture will be: Blur, Thresholding, Filter, and the Bitwise operation. Now, that we know what the Cartoonify operation is, let us now see what must be done.

But, before we venture forth, I must tell you, this lecture will be very different from the rest of the lectures you guys have seen. I will not be executing the code side by side with you. But, we will be giving you guys the support to create the code on your own. Like all our programs, our first step will be to read in or import our OpenCV and our NumPy library. The next step would be to read in the image using the imread method. The third step would be to convert this image which we just read in to grayscale.

The conversion code to be used over here is the cv2.COLOR_BGR2GRAY. The fourth step will be applying our Adaptive Thresholding. In the fourth step, I have split it into two. The first step would be to apply the median filter for the Adaptive Thresholding. So, for this, use the median blur and a 5x5 kernel matrix. In the next step, use the Adaptive Thresholding for the above variable and apply the cv2.ADAPTIVE_THRESH_MEAN_C as the adaptive method and the Thresholding type as cv2.THRESH_BINARY.

Let us set the block size to 9. Let us say you have used an image of a human being or a passport size photo like this. Then after applying the Adaptive Thresholding, this is how your image would look like. The next step is new to us. This is the filter step which will be applying the cartoonification operation on the image. For this step, we will be using the cv2.bilateralFilter. This operation takes in the couple of arguments as mentioned below. In this, there are few options or arguments which are optional like the DST and the border type.

All you guys will have to do is apply the src as a source image, the diameter, sigma color and sigma space. For instance, your D could be a value of 9, same as what you have entered for Adaptive Thresholding and your sigma color and sigma space value could be around let us say 255. Now comes the sixth step. This is the penultimate step before displaying our image. Here we will be applying the bitwise operation. Make sure that you are using the filtered image and the original image over here.

Make sure the mask is being set to the variable of the adaptive thresholding you used in the 4b step. Now that you have finished applying the bitwise operation, the seventh step is displaying our images. So, using imshow, display the original and the cartoonified image, but make sure that you are using the cv2.waitKey and cv2.destroyAllWindows at the end. When you carry out all these seven steps properly, this is how your output will be. Your original image followed by the cartoonified image.

Now, in the fifth step, what you guys can do is create a for loop using the range and try entering the range value as you've used one right now. So, try three, maybe five, maybe seven. When you try out all these three values in the for loop for the fifth step, you will notice that your cartoonified image will vary. So, go ahead, try this out and see the different outputs you get for the cartoonification of this image. Congratulations, you have successfully completed the project Cartoonify.

Thank you. See you guys in the next lecture.

## 14. About the Program

1. Course Conclusion
====================

Hello everyone. Congratulations on reaching the last lecture of the Computer Vision with OpenCV course. Before we conclude, let's have a quick recap of what we have learned up until now. We first had a look into the fundamentals of OpenCV where we had an understanding of a few basic operations like read and loading in images and videos. We had a look at pixel manipulation and image resizing. After this, we looked into image manipulation, arithmetic operations, and edge detection.

Once this was done, we worked on morphological operations, image thresholding, and filtering. We then looked into image segmentation, feature extraction, and motion detection. Now, let's see what lies ahead in the road for us. Armed with the current knowledge of Computer Vision, we have our knowledge base for a wide variety of fields like manufacturing, healthcare, and banking. This gives us the capability to move into fields like robotics, machine learning, and deep learning.

Thank you all for choosing this course. I wish you all the very best for all your future endeavors. Before I conclude, congratulations once again on completing this course.


