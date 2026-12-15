## 1. Introduction and Table of Contents

1. Introduction and Table of Contents
=====================================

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

Hello and welcome to my new course Python Face Swap and Quick Deepfake Using Google Colab. You know there's an old phrase saying "Seeing is believing", but in the world of deepfake what you see is not always true. Let's define deepfake with the help of an example video. Here's it. Deepfakes are synthetic media, in which a person in an existing image or video is replaced with someone else likeness. While the act of faking content is not new, deepfakes leverage powerful techniques from machine learning and artificial intelligence to manipulate or generate visual and audio contents with high potential to deceive.

Amazing, isn't it? I used only single stamp size photograph of these people to create these videos. Yes, you heard it right. With only a single face image and few minutes of time with a normal computer, you can create deepfake videos of anyone. You can even make dead people talk or even sing for you. Yes, be prepared to be amazed. Before we proceed any further, let me explain the list of contents that are included in this course. This course is divided exactly into two halves.

In the first half we will be creating a basic python based face swap application. At first we will have an introduction to the deep fake techniques, its applications, advantages and disadvantages. Then we will have to prepare our computer with all the dependencies needed to proceed with our custom python based face swap application. We will be installing anaconda, the platform and the IDE for our python programming and later I have included few optional sessions for those who want to learn the basics of python programming language.

And after that we will be writing the python code line by line to complete the whole program Which is more than 300 lines of code. Alternatively you can also download the complete code from Google Drive link that I provided in the last section of this course. At first in our custom exercise we will be doing face swap using two static images. One as the source image, the other one as a target image. And later we will try it for a real-time video from our computer web camera and then we will modify it to make it work with a pre-saved video that is already there in our computer.

And from these exercises you can see that this was just a basic face swap program and it's not at all perfect. We were just doing that exercise to learn to have a deep understanding about how things work behind the scenes of a face swap application. And later, we will proceed with implementing deepfake based on a paper called "First Order Motion Model for Image Animation." This paper was submitted to Cornell University by Aliaksandr Siarohin, Stéphane Lathuilière, Sergey Tulyakov, Elisa Ricci, and Nicu Sebe.

We should be very thankful to these people for publishing their work online for us to refer And also providing a public GitHub repository with all those demo code that we can use, training a deep learning model or any computer vision program or even deepfake involve lot of computation power and GPUs are used to make it faster. It may not be practical to use these GPUs, these Expensive GPUs are waste. So we have an alternate plan to use Google's Colab Free GPU.

And for that at first we will be preparing our Google Drive by creating folders and uploading the sample driving video. And based on that sample driving video the target image will be animated. We will also be downloading a copy of the demo Google Colab notebook that they have provided. And then we will connect with our Google Drive and clone the first order motion model into our Google Drive. And later we will be proceeding with cloning the face alignment repository.

We will install it. We will set it up in our Google Colab. And then we will copy and move the files into its corresponding folders and start with cropping the driving video so that it will be exactly the same size to pass We will download the frozen inference graph into the model using a built in Python program. And after that we will be downloading the frozen inference graph which is the already trained model into our Google Drive. And now it's all set to proceed with the animation of source images based on the driving video.

Once completed, we will download the animated video. We will also do the same for few other source images also. Once we set everything up, it will be very easy. You can create more and more animated videos based on this source images. The completed animated videos will not be having any audio. So we have to mix the audio or the sound to it using any free or open source video editing tool available online. We will do that in our next session and finally we have all the deepfake animated videos with audio included.

And as the final session, we will also discuss how we can save the limited free GPU time offered by Google and the workaround if the GPU time is exceeded. And just another word before I conclude. Please make use of the contents and techniques mentioned in this course very responsibly. It's intended only for learning and research purpose. Me as an instructor or the platform in which I host this course will not be liable for any illegal or irresponsible use of the technique mentioned in this course.

And that's all about the topics that are currently included in this course. The code, the images, the model sample, everything used in this course has been uploaded and shared in a folder. I will include the link to download them in the last section of this course. So after completing this course you will be provided with a course completion certificate which will add value to your portfolio. And that's all for now. See you soon in the classroom. Happy learning and have a great time.

## 2. Introduction to Deepfake Technology

1. Introduction to Deepfake Technology
======================================

![21.png](./images/21.png)
![22.png](./images/22.png)
![23.png](./images/23.png)
![24.png](./images/24.png)
![25.png](./images/25.png)
![26.png](./images/26.png)
![27.png](./images/27.png)
![28.png](./images/28.png)
![29.png](./images/29.png)
![30.png](./images/30.png)
![31.png](./images/31.png)
![32.png](./images/32.png)
![33.png](./images/33.png)

Hello and welcome to my new course Python face swap and quick deepfake using Google Colab. This is the fifth course from my computer vision series. And in this session we will have an introduction to deepfake technique. Let's now see what exactly is deepfake. So deepfake as you can see it's comprised of two words deep and fake. Deep means deep learning and fake means fabricated or synthetic. Like if there's a video in which I am talking and somebody will be using that video or that image to fake or to replace me my face and my voice with some other person's face or voice.

Based on the latest advancements it's very hard to find the difference between these deepfake videos and also the original videos. A special kind of neural network called GAN or Generative Adversarial Networks which is an unsupervised machine learning technique. It's actually used behind the scenes to create these deepfake videos. Let's discuss the positive side or the advantage of this deepfake technology. Most times these deepfakes are used in multimedia industry like film industry.

For example, if you want to insert some more dialogues into a particular movie scene, without these deepfakes you have to reshoot or reenact that scene once again. But using this deepfake the dialogues can be easily added to the scene and it will feel exactly as if the actor is saying that. It can also be used for education videos. For example you can see in this YouTube video where David Beckham is acting in a commercial. In that video David Beckham is actually speaking in English but using the deepfake technology they have embedded all those other languages.

into the scene making fake lip movements which will give the user the experience that David Beckham is saying the dialogues in other languages also but actually he is saying only in English. Let's see that video. Let me fast forward it. Now they are switching the languages you can see. It's exactly like he is saying that but it's not these lip movements and all other gestures were generated by a deepfake program. This is the original dialogue. You saw how real looking the technology is.

And this can also be used to recreate actors who has already been died. Even the voice of the particular actor can also be replicated. And the negative applications or the disadvantages of course include creating fake videos of people, of celebrities, of political leaders which can be modified like they are saying something against the will of their own propaganda. So let's focus on the positive side of this application and go ahead with the course. The first part we will create a custom basic face swap using Python as our programming language, OpenCV which is the open source computer vision library and also dlib that's another library.

Actually we will be swapping the face of one person with another person as a reference. This will not be a perfect face swap. We are just trying to build a basic version to demonstrate how this is being done behind the scenes. Then in the second part, we will be creating a more sophisticated Deepfake using the technology which is mentioned in the paper. First order motion model for image animation which is submitted by these experts, these data scientists in the Cornell University and for that we have to set up the Google Colab which is the cloud based Python runtime environment.

We will not be creating it in our computer. The second part will take much computing power and we need to use a GPU or a graphic processing unit. So we will be using the Colab runtime environment. which is a free GPU cloud by Google that we can use. In the next session we will set up our computer to proceed with our part 1. So see you soon in the next session. Have a great time. Bye bye.

## 3. Preparing your computer - Installing Anaconda

1. Preparing your computer - Installing Anaconda
================================================

![34.png](./images/34.png)
![35.png](./images/35.png)
![36.png](./images/36.png)
![37.png](./images/37.png)

Hello and welcome back. We had an introduction to deepfake in our first session. In this session, we will set up our computer so that we can do our Python programming to create our own custom deepfake face swap using the OpenCV library. Like I said, we are using Python as our programming language. Let me explain the reason behind why we choose Python for our course. Python is actually the best programming language that we can use for artificial intelligence technology.

It comes with a very large number of inbuilt libraries which can be used for scientific purpose and also most of these libraries are for artificial intelligence, data processing and also machine learning. For example, there's a library called scikit-learn, which can be used for data mining, data analysis, machine learning, etc. And also we can include third-party libraries also like OpenCV, DLib, which can enhance the functionality of our Python programming language.

It's so easy to learn because of its very minimal syntax. And these are the major libraries and dependencies that we are going to use in this course to create our first and foremost face swap using Python, NumPy, which is a very good library which can be used for array processing, then OpenCV or open source computer vision library, then CMake which is actually a compiling library that we can use to compile plugins and also dlib, which is another library that we are using.

Apart from these third-party libraries, we need to have multiple inbuilt libraries also. So if you are trying to install Python alone, you have to install Python at first, then all the other minor dependencies, then all these libraries. So Python and all the basic libraries are included in a open source package called as Anaconda. This is a platform which we can install in your computer and once it's installed we will have our python runtime environment and also all the basic dependency packages included along with the anaconda.

So let me go to the anaconda website and download it. It's very simple. You can go to Google and search for download anaconda and you will be given a link. You can go to any of these links. Let me go to the home page. And here you can see an introduction about this anaconda package. Go to products, then individual edition, which is a free open source distribution. Click on that and click on download. Here I am using a Windows 64 bit computer. So I am downloading the 64 bit Windows installer, which is around 466 MB in size.

Let me click on it and I will be downloading it into a 466 MB. folder called code. Let me create a new folder inside the code folder called tools and inside the tools let me download the anaconda. Click on save and it will take few minutes because we have 466 MP to download. The download is now complete. Let me go to the folder and here we have the installer. Double click and it will launch the installer. Click on next. I agree. Then just me, it's okay. Next, the destination folder is CUsers, Your User Name, Anaconda3.

Just keep this folder path in mind. We will be using this to install another library. CUsers, Your User Name, Anaconda3. Click next. I strongly recommend to check this also because this will add Anaconda to the path environment variable of your windows. So that whenever you type Python in command prompt, it will automatically invoke the Python EXE. Click on Install. It will at first extract all the data and then it will proceed with installation. So this will take some 10 to 15 minutes.

It's now setting up the package cache. It's also a long process. So let me wait till the installation is complete. The setup is now complete. Click on next. Let me uncheck this and click on finish. Now the anaconda setup is complete. I strongly recommend you to restart your computer so that the path and environment variables will be set up. Do not do a shutdown and restart because this is a fast restart. So do a restart itself. Click on the restart and restart your computer.

So now we have our computer restarted. Let's go to start. Type Spyder S-P-Y-D-E-R and you can see Spyder which is our IDE or Integrated Development Environment. Click on it and it will start. Since we are starting it for the first time it will take few minutes to initialize itself and start loading all the packages. Our Spyder is now up and running. You can see the Python version that we have. In order to test if everything is working fine, let's simply do a hello world printing print.

Then inside the print type hello world. And in order to run this program, you have to click on this run file. And you can see the program just ran fine. So that's all in this session. We have our Python, NumPy along with all other basic libraries. Now we have to go ahead and install all these custom libraries that we want. We will do that in our next session. So see you soon. Have a great time. Bye bye.

## 4. Python Basics (Optional)

1. Python Basics - Part 1 Assignment
====================================

Hello and welcome back. We have successfully installed Python using our Anaconda platform and also the basic libraries that we want. Now let's proceed with learning some basic Python programming syntax. If you are already familiar with Python programming, you can skip the coming few sessions in which we will deal with Python basics. Or if you are a beginner to programming and want to learn the Python basic programming syntax, Then please stay and go ahead with the coming three to four sessions in which we will be learning the Python programming basics.

The basic things that we require are an understanding about assignment operators, the flow control, then data structure and functions in Python. Let's proceed with the assignment operator, the assignment functionality. So assignment is the process of assigning or allotting the contents or the data that you have on the right hand side into the variable that you have on the left hand side. That is here in this string assignment we are assigning this particular string, this particular character set into the variable called data.

So, after this line the variable data will be having this the hello world string inside the data and we are trying to print the data and in Python we can print character by character of that particular string. For example, if you calculate the index of string the 0th position in the 0th position we will have the H then in the first position we will have the E. So because it's an index it will be starting calculating from the 0 position. So in 0 it is H, in 1 it is E, then in 2 it's L like that.

And if you try to print the length of this particular variable the function that we can use to print the length of this variable is called LEN that stands for length and the argument is the variable for which you want to calculate the length. So here we are trying to calculate length for the data variable and we are trying to print that and finally we are trying to print the whole data variable. Let's do one thing let's go ahead and type this code in our Spyder in our python IDE and let's try to execute it.

Let's open the Python Anaconda Navigator. It may take a while to open the Anaconda Navigator because all the services need to be started. I have restarted the computer after the last session. So it may take a while. Starting minimized. You know it's there in the taskbar. If you click on it only it will open maybe some bug in the program. But anyway it's opened and we are going to launch the Spyder IDE. Click on launch and it will launch the Spyder IDE which will also take few moments to load.

Save this new file as file save I mean new file and file save. I have created a directory called code and I am going to save it into there. Okay save it as quick tutorial.python. Okay and now we will be going with the going ahead with the code here in this file. Okay first we will have the string assignment. And in python we can use hash for commenting, for inserting comments into the program. So let's have the comment as string assignment and now let's start with the code data equal to hello world you can use either single quotes or double quotes whatever you want.

Print data of 0 which is our first character and print this time I am going to finally Now let me print the whole string. Ctrl+S to save and let's run it. You can either use this button or you can just press the F5 of your keyboard and it will run. So it run very quickly because it's a simple program. Let me zoom in a bit and this is our file. Let me expand this window. Alright so this is our program hello world print the first character of hello world that is the 0th position character of hello world and then print the length of the character hello world you can see that even the space was counted it's 1 2 3 4 5 6 7 8 9 10 and 11 you can see that while calculating length it's not starting from 0th position it will be starting from the first 1 position.

And if you are trying to access the index value then it will start from the zeroth position. And we are going to print the data. So the whole data has been printed. The length and the first character. Now let's go ahead with the next set of assignment operators. Number assignment. It's very simple. We are assigning a number to a variable called value and we are printing the value. Then we are changing the value of that variable to 10 and we will be printing the value.

Number assignment value equal to number 123.1 The assignment is dynamic you know if you type in a floating value and the variable will be automatically changing to a floating one or if you type an integer value without any decimal point the variable will be changing to an integer you know it's dynamic the The dynamic assignment of data type, so this is called as the data type, if it's an integer, it's an integer data type, and if it's a floating point, it's a floating point data type, just like here, it's a string data type, and now we are going to print this value, and once again, we are changing the value to something else called 10, and we will be printing the value, let's run this code, F5, and you can see, we have run the code once again, the first value was Now let's go ahead with the next set of assignment which is boolean assignment you can see here the boolean value true is assigned to a variable called a and the boolean value false is assigned to a variable called b and we are going to print these two variables boolean assignment and first we are going to assign true to a make sure you are having the t of the true as uppercase and full.

So B is false. The F is uppercase and print A, A, B. And let's now run it. Control F5. I'm sorry while I pressed Control F5 it went to the debug console. So I have to exit from the debug console. Exit and plus F5 and it will run. You can see the A and B has been printed here. The next is multiple assignment you can without having to write one by one the assignment statements you can have the assignment done in a single line and it will get assigned to the dedicated variable.

Part 2 Assignment. A, B has already been used. Instead of A, B, C, I am using DEF. D, E, F equal to 1, 2, 3. Print D, E, F and Ctrl S to save and F5 to execute. You can see the 1, 2, 3 has been printed now. The final assignment statement which we require to learn is a none assignment. Python have a none value we can assign to a variable just like null you assign in other programming languages. Sometimes you have to assign a null value into a variable just to initialize the variable like that.

Instead of null we will be using a none value in Python. So we will be assigning the none value into a variable and we will try to print that. The variable G equal to None and we will try to print G. Control S and F5. You can see the None value has been printed now. Here you can see. And that's all about assignment operators or assignment of value into a variable. And that's all in this session. We have executed the assignment variables and assignment operators successfully.

In the next session we will deal with flow control statements. So, see you soon in the next session. Have a great time. Bye-bye.

2. Python Basics - Part 2 Flow Control
======================================

Hello and welcome back. In this session we will see how we can control the flow of execution of a Python program. Normally all the programming languages the flow of execution will be from the top to bottom. You know from the first statement it will execute till the last. And using conditional statements and looping statements we can alter this flow. We can change this flow according to some conditions. If some condition is true the flow will be changing from that line to the line we specified.

And also looping statements instead of the control going to the next line we can loop inside that looping statement. Like that we can alter the flow of control of the program. Now let's see the if then else condition statements. You may be already familiar with if else condition if you have already used a programming language even a simple programming language also. So it's the same exactly the same what you have in the other programming languages here also.

In this example we are assigning a value 99 to the variable called value and here we are checking if the value of the variable value sorry for the confusion I have used the same name the variable but anyway if values value is equal to 99 you can see the difference between an assignment operator here it's a single equal to simple and here we have 2 equal to simple. So this is the assignment operator and this is the conditional operator we are checking the condition if value is equal to 99 in that case go to the next statement that is a print statement and else if the ELF is actually the syntax for else if the value is greater than 200 then go to this statement and print this statement.

And else if both these conditions are not true this is a default statement where we are printing this is safe. So if the value is 99 this is fast will be printed and if the value is greater than 200 then this is too fast will be printed and both these conditions are not satisfied then this is safe will be printed. So let's try this statement in our program. The program we already had was skiptutorials.py Let's have a comment like flow control statements and we will have the first one as if then else conditional statement and let's go and type the statement.

We were having value as 99 and we are checking if the value of value is equal to 99 in that case and once you have an if condition then if you type in if value is equal to 99 and a colon and plus enter and you can see the cursor will be automatically indented. you know this much indentation is there so for Python we are not using any brackets or we are not using any braces we will be using only indents to block the statement so in other programming language we will be having brackets and curly brackets and all but here we are using indent to block the statement so if value equal 99 the next statement will be inside this indentation which is print that is fast that is fast.

Now we can go back to the indentation. Just press backspace and indentation will be unindented. And now we have another condition ELIF that is else if value is greater than 200. In that case print that is too fast. And we have one more condition that is the else that is when the value is falling in between 99 and 200. Then we can print it like that is saved. That's all. We will be executing this statement and here we have an error. For Python 3.7 we need to have a parenthesis for the print statement.

That's why it gave us this error message. So let's use this parenthesis and save then F5. Yes, that's all. That is fast is printed. I'm changing the value to 205 and I'm going to execute. And you can see change to that is too fast. Now let's go to the next statement which is for loop. You know in Python for loop is very simple. In other programming languages there will be a bunch of brackets and parentheses and all. But in Python we have only two lines. You can use for loop like this for variable in range.

So this is our range. The number of times the for loop should execute. For I in range 10, this print I statement should be executed. So if you are already having an experience with coding you know what is a for loop. If you don't have an experience in coding. So we are repeating a particular statement the number of times that we specify in the loop. So we are looping the statement until it reaches 10. So let's go ahead and run this for loop for loop for i in range of 10 we have to print i here also we need to use the parenthesis for i and let's execute this and you can see the value of i has been printed 10 times because it's inside the loop so the i value is changing on every execution at first it will be 0 then 1 and it will go up until nine because we have specified the range as 10 so it will start from 0 to nine and whatever the value you specify here that much time the statement will execute.

And now let's go ahead with another looping called as while loop. The syntax of while loop is like this for print you have to use a parenthesis I have not included the parenthesis in the slide. So while loop is like we are initializing the variable i equal to 0 and we are checking a condition if i is less than 10 we have to execute this statement and for every execution we will be incrementing the value of i. So at first the value of i will be 0 then we will check if the value of i is less than 10 yes it's less than 10 because it's 0 and we will be printing the i then we will increment.

We will increase the value of i to 1. So first time it will be 1, the next time it will be incremented to another plus 1 so it will be 2, it will be 3, it will be 4 like that. So whenever it reaches 10 this condition will be false. So if we check i value once it reaches 10 if you are checking while 10 is less than 10 that is false the whole while loop will be terminated. So this will be exit and the flow will proceed with the next line after the while loop.

Now let's go ahead and implement this while loop in our code and while loop we have i equal to 0 we are initializing i while i less than 10 we are printing i you should have it inside the parenthesis and i value is incremented with 1. So every time this print and this statement executes, both the statement executes, the i value will be incremented to 1, to the existing values. So let's now check this while loop, run this while loop, F5, you can clear the console if you want it by just right click, clear console, or plus control plus L, which will be easier for you, you can use it, so that the console will be blank and let's run it once again, F5.

And you can see the first for loop was executed till here and then we have the while loop executed. So we have two executions here. So the for loop and while loop has been executed. And that's all in the flow control. We will go ahead with the data structures in the next session. So have a great time. Meanwhile try the code in your computer and familiarize with the code. See you soon in the next session. Bye bye.

3. Python Basics - Part 3 Data Structures
=========================================

Hello and welcome back. We were dealing with the basic syntax of Python and in this session we will see the data structures in Python. There are mainly three data structures in Python. The first one is tuple, then the list and the dictionaries. So tuple is actually an ordered read-only collection of items. For example here you can see we have a variable a with the data 1, 2 and 3. And if you print A you can see the values will be printed as 1, 2 and 3. And once the data is assigned you cannot alter the data but you can use the data throughout the program.

So for tuples let's try and write the code it's only two lines we can do it pretty fast. So this was the tutorial that we had in the previous session. Data Structures, Tuples and in tuple we are going to write it as A equal to the values 1,2,3 and we are going to print in bracket A and F5 and you can see let me clear the console F5 and you can see the tuple has been printed the next data structure that we are going to deal with is a list list is like tuple itself but It's a changeable list of data.

So you can see here we are defining the list and inside the list the myList variable we have 1, 2 and 3 saved and we are printing the 0th value of the list which is 1 and the 0th value will be printed as 1 and then we are going to append the value 4 into the myList and this will be added as the 4th variable and we are going to print the length of the list. And you can see that currently it's 4. At first it was 3 and now it's 4. And when you print the full list using a for loop you can see the for loop will execute until all the values of the list has been iterated.

So you can see that for value in myList this statement will execute until all the value has been taken and the value will be printed. So inside this for loop at first the value the pointer will be pointing to the first value and the first value will be printed the next time the loop executes and the pointer is now in the second value, second value will be executed then the third and also the fourth value which we are appending here so four times it will execute and it will print the values let's now try it in our code go to our Spyder list and we are going to have the list.

The variable name is myList equal to 1,2,2,3 print 0th value. So %d is actually it will include the decimal that we are going to specify after this print statement. Here we are specifying as my list of 0. Whatever you specify here it will be automatically assigned here and it will be printed. myList.append, we are going to append the value 4 and now we will print it once again, print list length %d and the value that should be printed is length of my list.

So this len the len function will return the length of the list or the variable inside this function. And now we are going to execute a for loop to print all the values inside this list. For value in my list execute it until all the values of the list has been printed. So for printing I have to include a bracket here. Save and now let's execute. We have a problem. The problem is that we are having the variable outside the bracket whatever you have in the print statement it should be inside the bracket.

So you have to take this variable move it inside this bracket. Once again take the whole thing move it inside this bracket and now it should be fine. Let's now clear the console and execute it once again. F5 and yes it's executed fine. Printing the 0th value as 1 and then we are appending 4 into the list and now the list length is 4 then we are printing every value inside the list using a for loop. And now we will go ahead with the next data structure which is required for our machine learning programming that is called as dictionary.

So you can see in list we have only values no name or label for the values are there right. So we have only values. But here in dictionary we have a label for the value. For example 1 will be having a name or label for the value and B is actually the name for the value 2, C is actually the name for the value 3. And here we are printing the value of a. You have to include this inside the brackets. This is a syntax for Python 2 or else we will be getting error message like the previous one.

We will do it while coding. So here I am trying to print the value of a which is 1 in this print statement. So this print statement will print 1. Then I am changing the value of the dictionary with the name. So the a variable will be changed this one will be changed to 11 and I am trying to print the value of a once again and it will print 11 and in this statement I am trying to print all the keys the key is a, b, c then that we called as name that is the key and all the keys will be printed in this line and in this line all the values will be printed in this line.

And finally I am going to print all the values inside this dictionary. So using a for loop just like we used a for loop for list we are going to use a for loop here for this for loop we will execute for every key inside the dictionary and it will print the dictionary value for that particular key and here will be the output the a value will be printed the value of a then we are changing the value of a to 11 and It will be printed. The value of a is now 11.

Then we will be printing all the keys and then we will be printing all the values and then we will be printing the whole dictionary. So the keys will be printed, values will be printed and the dictionary that is the usable values of dictionary will be printed. We are not going to use this kind of printing for any operations inside the program. We will be using this printing for operations inside the program. So let's go ahead and define the dictionary.

Dictionary and then A, so this is a key and the value will be 1, you can see the curly brace is actually the delimiter or the dictionary will start in this curly brace and end in this curly brace. Keys will be enclosed in a single quote and the value will be here, comma, then the next key is B, and the value for B is 2, then the next key is C, and the value for C is, sorry here is a colon, and the value for C is 3. Now we are going to print a value %d and we are going to include the variable inside the print statement itself.

%MyDictionaryValue of A. Let me change this to double quotes so that the confusion can be avoided because we are using single quotes here. I am going to change the A value to 11 and now trying to print the A value once again. You can Ctrl+C, Ctrl+V, copy and paste the statement. Let's print all the keys, print %s. So you can see here we use %d which is for printing a decimal value and here we are using %s which is for printing a string value. %mydictionary.

So this function will return all the keys and it will print all the keys here. And now we have to print the values of the keys. Values, %s. Just press escape and that help popup will be gone. %s because it's a string. String should have the value my dictionary.values. And now we are going to execute a for loop for key in my dictionary dot keys and this for loop will execute until all the keys has been iterated. So print in the bracket my dictionary. So at first the key value will be a then it will print my dictionary of a just like this.

Here also it will be automatically assigned like this and the next time it will be my dictionary of B here the next time when the loop execute it will be my dictionary of C like that it will go and let's now try to execute this F5 and you can see the execution was successful no errors the A value is printed as 1 actually we changed the A value here but it printed as 1 here. While we are assigning the value of the rest of S, we have to include the single quotes and then let's try to execute, save, ctrl+S and F5, yes, now it's changed, you can see the value of A is 1 at first, then we are changing the value of the key A to 11 and it will be changed to 11 in the next step and the for loop is executing fine, it's printing all the values.

11, 2 and 3. And that's all about dictionary. So we have almost covered the data structures of Python and it's almost we have the basics of Python now. The things that we require to get ourselves started and see you soon in the next session. Have a great time. Bye bye.

4. Python Basics - Part 4 Functions
===================================

Hello and welcome back. In this quick and easy session of our Python Basics we will see Python Functions so here's an example of a function which is used to calculate sum of two values that we provide as input into the function and here we are defining the function the keyword for defining the function is def that is for define def space the function name and the arguments the function is receiving. X and Y we have two parameters the function is receiving into it and a colon and after that the contents of the function.

So we have only a single line inside our function that is return the value of X plus Y. So this is our function definition and once the function is defined you have to include a blank line, an empty line after that. And then you can go ahead with the rest of coding and whenever required you can call the function. Here I am calling the function mySum and I am passing the values 1 and 3. So our mySum function will be receiving 1 in x and 3 in y and it will be returning back x plus y and that x plus y will be assigned to the variable result.

And finally we are printing the result. So it will print 4. In Python the function defining is very simple. Here we have only a single line as the definition of the function but if you want to add multiple lines you can add multiple lines and make sure that you are leaving an empty line after the function definition or else it will think that the coming lines will be the continuation of the function. So for delimiting, for saying to Python that that function definition has been complete, we are including a blank line after the function definition.

Now let's go ahead and execute this function in our Spyder. So here I have the Spyder open right now. So we are going to define the function def space the function name within the function name and we have the arguments of the function. Just a comment to denote that we are writing a function, function, and here is our function, def, space the function name, mySum, and the arguments, x, y. And now the statements of the function, we need to have an indentation, you can see a tab indentation is fine, you can just press the tab.

Now I am returning, I am sorry, return x plus y, and here I am going to call the function. Result equal to mySum1,3 and you can see it automatically fetched the declaration of the function the syntax of the function or the arguments that we need to pass into the function you can see in a popup here 3,1 and we are printing the result control s and we are going to run the function you can see as the final line we have the result here it's 4 let me change Change the value to something else like 5,3 or something.

Save and run it and you can see the result 8 here. So we have successfully executed our function and see you soon in the next session. Have a great time. Bye-bye.

## 5. Installing OpenCV and other Dependencies

1. Installing OpenCV and other Dependencies
===========================================

![38.png](./images/38.png)
![39.png](./images/39.png)
![40.png](./images/40.png)
![41.png](./images/41.png)
![42.png](./images/42.png)
![43.png](./images/43.png)
![44.png](./images/44.png)
![45.png](./images/45.png)
![46.png](./images/46.png)
![47.png](./images/47.png)

Hello and welcome back. In our previous session we already set up the Anaconda platform for Python. In this session we will set up other libraries that we need for our face swap Python application. The first library that we are going to install is OpenCV which is an open source computer vision library. It's a free library under a BSD license. We can use this library for your projects. And in order to install OpenCV, we have to issue this command PIP. PIP is actually the python package installer.

PIP space install space OpenCV hyphen python. We have to type this command in the anaconda prompt. So before we go with installing the libraries I recommend to close the Spyder window and any open anaconda windows and then go to start type anaconda. You can see anaconda prompt here. Click on anaconda prompt and that will open a command prompt. Make sure you have an active internet connection because the package will be downloaded from the internet. So pip install opencv hyphen python.

Press enter and you can see the opencv library is getting downloaded. Once downloaded it will start installing the library. It's installing the opencv python. Let's now go ahead and install the next library cmake. cmake means cross platform make. It's an open source tool for building the software. We'll be using the CMake to build our dlib library. In order to install CMake, it's exactly the same command, pip install space CMake. Go to our Anaconda prompt, pip install CMake.

Press enter. It's installing CMake. It may take one or two minutes to complete. The CMake installation was successful. It took around 3 to 4 minutes to complete the installation and now we are all set to install DLib. DLib is a toolkit which is built in C++ containing the machine learning algorithms and tools. We can use DLib along with Python also. We are using this for our face detection and it will detect the face landmarks, The points that a face is comprised of.

DLib have a frontal face detector which is very simple and easy to use. So in order to install DLib just open the Anaconda prompt and there are several ways to do that. Let's try the first one which is conda install minus C MENPO DLib. Press enter. Collecting the package metadata. Solving the environment. Installing DLib is a very tricky thing if you are using a Windows computer because all these libraries are basically built in Linux and it's actually designed for Linux.

When you try to install in Windows many times it can fail. We will try alternate methods also if the installation fails. It's trying from different repositories to get the package data. Okay, it got one I think. Keeping on getting failed. It's giving an error. I think the installation was not successful. Would you like to send this report to [unclear]? Yes. So our installation was not successful. So I recommend do not try the first method. Let's try the next one.

PIP install dlib which is similar to our previous commands. PIP install dlib and let's see if this command can install dlib for us. Yes, it successfully installed dlib in my computer. If you are trying to install it for the first time and you got the installation successful then we are really lucky you got it installed you got it fine in the first time itself. But sometimes while you try to install the dlib you may be getting an error like this that is does not support platform specification x64 this kind of an error you may be getting if you are trying to install dlib for the first time.

It's because we are using the Python 3.7 version and sometimes dlib will not support the Python 3.7 version. We can try two methods. We can either install DLib directly using a wheel file. A wheel file is something exactly similar to a setup file in Windows. So everything that need to be installed will be there inside the wheel file. You can use that wheel file to install DLib. So in order to demonstrate that, I will uninstall dlib at first, pip, uninstall dlib, so that I will not be having a dlib library in my computer.

Let me clear and then go inside the code tools folder where we already saved the anaconda. I have copied a folder called dlib preinstalled. I will be uploading the complete code folder into my Google Drive and I will be I am sharing the link to you so that you will have this folder with you. You can find the link to download the complete code folder from the Google Drive link that I provide in the last session of this course. Let's have the latest version of DLib which is 19.20.

Open it and here you can see a wheel file. Let's use this wheel file at first and in order to use this wheel file I have to navigate to this folder path. Let me copy the current folder path. We are not using these two in our current attempt. We will try to install it using wheel file. If it fails then only we will be using these two files. So let me have the directory path, copy, go to command prompt, cd space, right click and paste. Now we are inside the directory.

Now we have to install the dlib using the wheel file. Run the same command, pip install, then just type the first few letters of the wheel file, dlib, dli, then press a tab. You can see at first it will suggest the PYD file but this is not the one we want. Press tab once again, info then once again and now we have the wheel file. This is the wheel file you can see. Press enter. The installation will proceed offline this time while installing using the PIP command.

You can see it successfully installed dlib. And if you are not that lucky, this will also fail. Don't worry, we have one more step that we can do, which is copying the already installed packages to the system. We can copy that installation folder and use it in your computer. So we can trick the system to think that it installed DLib. So let me uninstall dlib at first. PIP uninstall dlib. And this will uninstall dlib from my computer. We already tried this method.

And just in case, if this does not work, you can copy this file and this folder. Right click. Copy. And then you have to go to C, Users, Abhilash. So whatever your username. Anaconda3, Lib, Site Packages. Let's go to C, Users, Abhilash. Here you can see Anaconda 3. Go inside that and go inside the lib. Here we have lib and libs. Do not confuse with these two. Go inside the lib directory. Then if you have any directory saying dlib, please select and remove that.

Here I am not having any dlib. So here I can safely right click and paste the file and also the directory. You can see the file got placed here and the directory got placed here and here you can see we already uninstalled DLib and if you try to install DLib again it will give a message that requirement already satisfied because we manually copied these two folder and the file and the system. Now thinks that DLib is already installed. In short, we installed DLib.

And if you are not that much lucky, you are not able to install DLib using the PIP install DLib or using the wheel file or using the pre-installed folder and file. All these three trials failed. Then there is no other way. We have to switch back our latest version of Python 3.7 to the previous version 3.6 and then install DLib. So I hope you had the DLib installation successful. Let's now try with a small program to test all our installations. Now we are trying to print the OpenCV and also DLib version.

At first, let's save this program. File save as the code folder. Let's save it with the name like testenv.py . Even you don't have to mention the py because it's already understood that it's a Python file. Click on save. At first, we have to import the library cv2. Then import DLib and now we are printing the version. Print the syntax to print the version is library name CV2.2_, underscore, underscore, version, then two underscores. Here one underscore and here's another underscore.

CV2.underscore, underscore, version, underscore, underscore and let me copy this line, same line, paste it here. print dlib.version, save, click on run file and we have the OpenCV version which is 4.3.0 and the dlib version which is 19.20.0. So our OpenCV and dlib installation was successful and now we are all set.

2. (Optional Step) - Switching to Old Python and install Dlib
=============================================================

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

Thank you.

## 6. Custom Face Swap using Python

1. Custom Face Swap using Python  part 1
========================================

See the code [here](./1.ipynb)


Hello and welcome back. Now we have everything set up for starting the first section of our course which is building a custom face swap application using Python along with the libraries, OpenCV and DLib. Before we proceed let me remind you that this is just a basic custom implementation. It will not be that much perfect like a deepfake face swapping. It will not be perfect like that but still we will understand what's actually happening behind the scenes of a face swapping application.

So let's see how we can do that. Let me open the Spyder. So this is our Spyder and create a new file. Let me save this file. File save. I am going to save in the same directory inside code. Let's save it like custom face swap image. We are at first doing it for a image. We will be swapping face from a source image to the destination image. So we are currently doing it for image and later we will do it for a real time video and also a video that is saved inside your computer.

So let's at first do the image exercise, custom face swap image and let me click on save and we will now proceed with the first step of coding which will be to import all the required libraries. We require OpenCV, we require NumPy, we are using an alias name called NP for NumPy because we don't want to type this much. You can just type np and it will be equivalent to NumPy and also we are importing dlib. Let me add a comment import required libraries.

The first library we are going to import is OpenCV which is cv2 then import NumPy as np and import dlib. Now we have imported the libraries. Let's now proceed with the next step. Step 2 which is to initialize the detector and predictor. We are using the DLib library to mainly get these two features. The detection and prediction of a face in an image. We are using a method called getFrontalFaceDetector which will detect any front looking face from an image.

And also we are using another method called shape predictor which will load a pre-trained model which already have completed the training for detecting the face landmark points. We have around 68 face landmark points that we can plot in our face so that the program can detect where is our eyes, nose, lips and all is there in the image. There in the face image. And before we proceed with this we have to download the trained model from the dlib.net files the file name is shape predictor 68 face landmark .dat click on this link which will take you to an index of files we will be looking for shape predictor let's search for control F shape underscore predictor yes we have This one here.

Click on the last one. You can see this is a shape predictor 68 face landmark.dat and let's download it to the data set folder. Open and click on save. We have saved the shape predictor.dat inside the data set folder. So we are using this path which is a relative path to the file. So let's have that code here. Initialize DLib. library, face detector, create dlib library, facial, landmark, and frontal face detector, equal to dlib.get, you can see it's trying to autocomplete, get frontal face detector, this is the one, press enter, and the next line will be, frontal face predictor, equal to dlib.

shape predictor and inside here we will be giving the path which is inside data set if you select all files you can see this is the file let's copy the file name copy and the path will be data set slash shape predictor 68 face landmark .dat and let's go to the next step which is to read the source and and destination image and later convert them to grayscale. We will be using these two images. You can see I have already saved the images. These two images inside the images folder.

If you select all files you can see Bruce Willis and Jason Statham both are my favorite actors. And also one more parameter I consider to select the faces because you can see the shape of Their face is almost similarly a bit elongated face so when we swap the face it will be perfect swap. For example if both the people are having round faces then the swapping will be easier because all the bits and pieces that we have for the source image will almost exactly fit The next face.

The first one is brucewillis.jpg and the second one is jason.jpg. Source image equal to cv2.imread and inside imread we have to give the relative path which will be images. I will be selecting Jason as our source image jason.jpg inside images front slash jason.jpg and then we will be keeping a copy of this source image because throughout the program for demonstration we will be drawing the lines marking the plot and everything in the source image so we need to keep a backup of the source image so that we can have the original image.

So source image copy equal to source image. Now we are going to convert the color source image into a grayscale one which will be saved into source image grayscale equal to we will be using a method called CV2 dot CVT color and for CVT color we have to specify the source image which will be our source image comma the color space code. You are familiar with the color space called RGB which can be used to display color images but for OpenCV the order will be changing like BGR that is the color space that OpenCV used to display color images.

So we are converting that BGR into a gray color space. So CV2.Col or in uppercase, you can see color_BGR2, this is the code of the color space that we want, which is color_BGR2 gray. And now we will do the same thing to our destination image which will be inside images brucewillis.jpg destination face image and convert it to grayscale image name is bruce brucewillis.jpg let's name it like instead of source destination image here destination image we can also keep a copy of destination image destination image copy just in case if it's needed.

destinationImage copy equal to destinationImage. So we now have both the sourceImage and destinationImage. If you want to just display the image, you can use the method called CV2.imShow. And the first argument will be the title. Let's have like sourceImage and the sourceImage name. If you want to display the color image you can use this. If you want to display the processed grayscale image you can use this. Here one more cv2.im show just to display the destination image so that we can make sure that the program got the image from the path correctly.

destination, image, destination image, grayscale, let's run this, unable to open data set predictor, let's see what happened, data set, and, oh, I'm sorry, actually, we downloaded the zip file, bzip file, 7zip, extract here, which will extract that file, actually, this is original file, you can see, I'm deleting this, bzip file, delete, And now it's 95 MB. Actually I was wondering why it's 60 instead of 90. So now it's fine. Let me clear the console and run it once again.

Yes. Now the program run fine. And we have no error here. The imshow windows will be sometimes minimized in the taskbar. You have to go to the taskbar and click on it so that it will expand. We have the source and we have the destination image. So far so good and let's proceed with the next step.

2. Custom Face Swap using Python  part 2
========================================

See the code [here](./1.ipynb)

Hello and welcome back. In our previous session we read the source and destination image and we converted them into grayscale. Now in this session we will proceed with the rest of the steps. The next step will be to create a zeros or a canvas which means a space where we can draw the image. We are creating the first canvas exactly the same size as of the source image. source image that is a place or a surface in which we can draw the images and that will be completely black because we are filling it with zeros.

That's why we use the functions zeros like and also zeros. zeros like will create a zeros or a image which we can consider as a canvas in exactly the same properties that we define here. With the same size of the source image grayscale and then we are using another method called zeros. Instead of zeros like we are using zeros we have to provide the parameters for zeros. Here you can see we are getting the shape of the destination image which will return the width and height and also the number of channels.

Since it's a color image it will be three channel. Now let's type the code. Let me have a comment like create a 0s array canvas exactly like same size of source image, source image canvas equal to numpy dot 0s like and inside that we have to specify source image, source image you can see it autofilled correctly. Now we can do it for the destination image but we will be using the method called NumPy.zeros and we have to pass in the parameters so we are getting the shape of destination image height width number of channels equal to destination image dot shape.

And now we have the parameters that we can pass into the NumPy.zeros method which will be destination image canvas equal to NumPy.zeros and here we have to define the shape. At first it will be height then it will be width and then it will be number of channels and we are specifying the data type NumPy.unsigned integer 8. Here one more bracket here. Save the file. So our fourth step is now complete. In the fifth step we are going to find the faces in source image.

We are using the frontal face detector which is actually defined here. You can see we can use that to get the number of faces in the source image. So whatever the steps that we are going to do, we will be repeating the same for destination image also. So at first we can do it for the source image. Here's it, source faces which means the faces in the source image equal to frontal face detector and inside this we have to pass in the grayscale source image.

So source image grayscale. Now we have details of all the faces that is there in the source image and now we have to loop through all the faces in the source image and for that we use a for loop and for every face we will be using the frontal face predictor in which we will be passing in the source image grayscale and also the source face that we have for every iteration of this for loop. We will be passing these two and it will return the landmark points.

So landmark points are actually 68 crucial or important points that we can use to identify the face of a particular person. For face recognition the computer does not use any magic trick. It actually checks whether these 68 landmark points matches. It will not check the complexion. It will not check the rise or any other thing. It will check only this 68 points and just like your thumb impression these landmark points vary from person to person. You can see 68 landmark points of this face.

We will get those points from our frontal face predictor and then we will have another for loop. Within this for loop we will loop through all the 68 landmark points and then we will add them into a tuple declaring the tuple here source face landmark points and append the x location and y location of each and every landmark points using the part method. Later we can have this to proceed with the rest of the steps. So let's do the loopings right now. Declaring the for loop for source face in source faces.

At first iteration there will be the first face in source face, second iteration the second face like that. Proceed with the prediction sourceFaceLandmarks equal to FrontalFacePredictor which we already defined here the arguments will be the sourceImage grayscale and the sourceFace here we have the sourceFace and this is our sourceImage and that will return all the face landmarks we are not using the face landmark directly we need to get the x and y coordinate of these face landmark or we are going to declare an array here source we can call it as a tuple since we are storing two values source face landmark points it's an empty array and now we have to declare another for loop which will loop through the face landmark points or here we are defining another for loop and here's a code for landmark number like we discussed it will be So in range of 0 to 68 the x point equal to source face landmark dot part and inside the part method we are passing the landmark number dot x will get the x coordinate point into the x point and here we are having y point which is also the same.

name sourceFaceLandmark.part landmark number. Here the only change is the Y. And then we are going to append the X and Y point that we got into the sourceFaceLandmarkPoints.append. And inside this we are appending a tuple which contains X point and Y point. And to view the landmark points you can just print the source landmark points that we collected. Print source landmark points and run the code. You can see these are the landmark points. The first point x and y coordinate.

The second point x and y coordinate. Like that we have 68 points. And to visualize these points rather than just displaying them we can use a code like this cv2.circle which will draw a circle inside the image that we give. Here we are giving the image a source image. X point and Y point which is the center point of the circle. 2 is the size of the circle. Here we have the color which is BGR. Here blue is having full value. So the circle will be blue and this is the line type that is the boundary of the circle.

For every landmark point, this circle, the small circle will be drawn on top of the image and you can see, you can visualize the facial points that we have in the image. So let's CV2 dot, this is just for demo, CV2 dot circle, the source image which is our source image, the center point which is X point, Y point and the radius which is 2 And color which is blue 255, 0, 0. And thickness let's have it as minus 1. And now we have the circle cv2.imshow. Let's have a number for this so that we can identify one landmark points of source which will be our source image.

Let's run this and see. Here we have the grayscale and here we have the source image with all those landmark points you can see. Let's comment the other two display which is source image and destination image. The 68 landmark points identified for our source image and let's now proceed with the next step. And before that we can just comment it out because we don't want to display it every time we run it. This was just for demonstration. Let's have the next step which will be find the convex hull of the source image.

Convex hull means the contour the outer points of the face. Here you can see we found the face like this. When we join together all the points which is the outer perimeter of the face that is called as a convex hull. We can use a method called convex hull of OpenCV which will return the points of the convex hull. In order to pass our landmark points into the convex hull method we have to first convert it into a NumPy array. and this method will return the points for convex hull and just for demonstration we can use these two lines just to display the convex hull if you want to and then we will draw a filled polygon with zero array canvas which means we have the background as the source image canvas which is a zero array canvas that is it will be a dark background and then we are filling that canvas.

and fill it with 255 which means white. So in the black canvas we are drawing just this much part in white color. You will get more idea when you display it using the imshow method. So let's proceed with this code and try these two lines so that we will get an idea about what we are going to do. So here we go outside this for loop, outside this for loop, but inside this for loop if you go here and press a tab it will be intended to the for loop code you can see in the same indentation and source face landmark points array we can have a name like this even though it's a lengthy name it will be meaningful and numpy dot array give the source which is our object.

SourceFaceLandmarkPoints and the data type to which it should be converted we want it as a 32-bit integer NumPyArray so let's have it like NumPy.Int32 okay and then we now have the points as a NumPyArray now let's pass it into the convex hull method of CV2 and it will return the points only the points that covers the contour of the face. Source: FaceConvexHull = CV2.ConvexHull. You can see this is the method. And here we are defining the points. We have the points as the array.

Let's copy and paste it here. And it will be just the points that is returned. You can see this is the contour of the face. In order to demonstrate we can join all these points using a line so that we can clearly see the contour of the face. ConvexHull, CV2.polyLines and the first argument is the image on which we need to draw. Let's try it on source image itself. Then the points, the parameter points is actually an array of polygonal curves. So we need to pass it as an array.

So inside the array source face convex hull you can see and is closed. Yes it's true. Because we need to close the polygon so we can have it like true and the color will be let's use blue itself 255,0,0 and the thickness of 3 let's display that CV2. imshow the number will be 2 just to identify at which step we have this display convex hull of source image face and we are displaying the source image because we draw the polylines in source image. Let's now run this and see.

Yes, we have the contour points, the convex hull points joined using a line, blue line of thickness 3. This was just for demonstration. Let's comment it out. And now we can go ahead with the rest of the steps. These two are the same. Draw the filled polygon. Here I am repeating it. We will draw a polygon once again in the zero array canvas of our source and we are using a method called fill convex poly which we can use to draw the polygon and also fill it at the same time.

We are going to draw it in the source image canvas which is our zeros array canvas and we are going to draw a polygon along these points. The source, face, convex hull points and then we are placing this mask on top of our source image so that all the other part will be masked only the point that we just cut out will be displayed. This technique is used to extract only the face, the source face from our source image and here's a code cv2.fill convex poly and the source image which will be our source image canvas, the dark canvas and the points will be the convex hull points.

So source, face, convex hull and the color will be white so 255 this is a short form of defining white. If you want to just display it you can use cv2.imshow here we can have the number as 3 draw convex hull polygon or canvas. We can have it to display source image canvas and if you want to you can run it and see have these two display also run and you can see this was our convex hull we are creating a mask in exactly the same shape filled it with white in our source image canvas let's proceed with the other step which will be to place this mask over the top of our source image canvas.

And that will return the face that we require. We can have the return face in source face image equal to CV2 dot bitwise and which will join together the mask and also the source image. The first argument will be source image. The second argument is also the same. We are using the same image but we are including a mask so that Only the mask portion will be visible. So the second source is also source image. And we are defining the mask which will be mask which will be mask equal to source image canvas.

And we can use one more imshow method just to view how it's created for place mask over source image. And the output will be saved into source face image. Oh, I'm sorry actually we forgot to change this source face image. Click on run and you can see the first step was to get those points. Draw a filled polygon on the canvas and place the whole mask on top of the source image and only the area that is visible is the white filled area you can see. We don't want this blue line at this point.

So let's remove the blue line here. Run it once again and we now have the face without any lines or points. We can use this for further processing, which we will be doing in our next session. See you soon in the next session. Have a great time. Bye bye.

3. Custom Face Swap using Python  part 3
========================================

See the code [here](./1.ipynb)

Hello and welcome back. We were doing our custom face swap program using Python and we have reached till our line number 74. Now we will proceed with the rest of the code and in this session we will be using a method called Delaunay triangulation. It's a mathematical technique developed by the Russian mathematician Boris Nikolaevich Delaunay. He used it for creating a mesh of contiguous overlapping triangles from data set of points and we are using it for our face landmark points.

So our data set of points is our face landmark points the 68 face landmark points and using this Delaunay triangulation technique we are creating a mesh of triangles by joining these face landmark points. At first we will have the face within a rectangular region and then we will generate triangles from each and every point that we have from our face landmark list. For all these triangles we will get, we will extract the list of index points and we will save them in a list.

And then we will do the same thing for the destination image also. We will find the convex hull for our destination image also. And then what we are going to do is we will use the same index points to create the same triangulation in the destination image. And then things will be simple. We can swap each and every triangle that we have from our source image to the destination and later make adjustments so that the swapped or the warped triangles will look seamlessly in the destination image.

As the first step we can find the Delaunay triangulation indexes or indices of the source image and in order to do that we will be drawing a bounding rectangle around the convex hull that we have in our previous session and we are using an OpenCV method called bounding rectangle or bounding rect in which we will be passing the source face convex hull that is the first step we can find the Delaunay triangulation indexes or indices of the source image.

This is the area around which we have to draw the bounding rectangle and then we will be using another OpenCV method called Subdivision2D in which our OpenCV will automatically create empty Delaunay subdivisions for the bounding rectangular region and then we will pass our source face landmark points into that subdivision. I hope you remember finding our source face landmark points in our previous session and after inserting all those source face landmark points we will be using another method called getTriangleList which is also an OpenCV method which will return all the triangles that it can draw using our source face landmark points within our rectangular subdivision you can see and that will be a vector x6 number.

We have to convert that into a NumPy array in order to use it further in our programs. We will be doing that here and here's a code, bounding rectangle equal to, we will be using an OpenCV method, CV2 dot, bounding rectangle, you can see it out of field and inside that the points for our bounding rectangle which is our source, face, convex hull, subdivisions equal to CV2 dot, Subdiv, this is the one that we want, Subdiv2D, Enter and inside that we are going to pass the bounding rectangle, bounding rectangle and then into this empty subdivision we are going to pass in the face landmark points of the source image.

So subdivisions.insertSourceFaceLandmarkPoints and then we want the list of triangles for that we will be using a method called getTrianglesList. So let's have the name like trianglesVector equal to subdivisions.getTrianglesList and we cannot use the vectors directly. So we have to convert it into a NumPy array, triangles array equal to NumPy dot array of triangles vector comma the data type dtype equal to NumPy dot int 32. And if you want to you can print the triangles array and see what exactly is inside this triangles array.

Let's print it. Print triangles array and run. You can see this is the array that we have. For each row in the array we have 6 points. You can see 6 points corresponds to a triangle. For example, if you draw a triangle like this, you can see it has 3 points 1, 2 and 3. So each of these three points will be having an X and Y value. Here also the same, here also the same. So totally we will be having six values. So for representing a single triangle we have these six values and you can see we have so many triangles here.

This much number of triangles. So our source image was divided using the Delaunay triangulation method into this much number of triangles. We converted it into array. So we have 6 values for every triangle. For example, if the first point is 66,85, 56,80 is the second point and the third point will be 63,78. The first coordinate or the first vertex of this triangle is 66,85, the second vertex is 56,80, the third vertex is 63,78. We have to convert it into a format like this.

Like vertices or index points rather than having all the six points you can see we can convert that for every triangle for let's assume triangle in the triangles array we have to repeat it for every triangle that we have we have the first index point we can have it like index point one equal to the first two points which will be triangle of the first two points. 0 which is the first point comma triangle of 1 which is the second point we can have the coordinates like this so 0,1 the next point will be 2,3 then 4,5 since we start from 0 we have the number till 5 index point 2 the second two points the index point 3 the third two points so if you want to draw the triangle all you have to do is is just join these points you can see.

And since this is a for loop we will have triangle for all these values. You can see this much number of triangles will be there. Let's have it as blue. We are going to draw the line. The method the OpenCV method to draw the line is CV2.Line which is the method to draw the line. First argument is the image. Let's have our source face image and in that image we have to draw a line from the first line from index point 1 to index point 2 and the color will be we have already defined line color and the thickness will be 1 from 2 to 3, 3 to 1.

Let's change it like 2 to 3, 3 to 1. Now we can just do an imshow. You can see we can have a title like drawing our Delaunay triangle source image. So we will be having all those triangles. Let me run this and see what we got here. And you can see all those triangles drawn on the face. All these triangles. To comment or uncomment a group of lines, you just select all and press ctrl. If we are passing these two images for our Delaunay triangulation, the triangles will be different.

Placing or swapping the triangles between the source image and the destination will be very much difficult because all these face landmark points, the features, everything differs. So the triangle we have in the source image will not match what we have in the destination image. And maybe the number of triangles will be more. So what we can do here is we can refer all those triangles to the facial landmark points. For example if we consider this triangle you can see this is a triangle.

This triangle will be having the coordinates 0, 1, 1, 2 and 2, 3. But we don't want this triangle to be defined based on these coordinates. We actually want them to be based on the facial landmark points instead of coordinates. Hope you remember the facial landmark points, the 68 facial landmark points. Actually it's the same facial landmark points that are joined together to form the Delaunay triangles. So we have to get the points, the index of the face landmark points rather than using the coordinate based reference.

With that we can easily translate that particular triangle to the destination image. So let's see how we can do that. So, index point 1 equal to numpy.where and this is the condition, the condition is source landmark points array equal to, we have to use to equal to for the conditional operator, we are checking if index point 1 is within our source face landmark points array and if yes we will have the index point 1. Let's try to print the index point 1 here. And if you run this you can see the indexes.

Let's comment this print statement and run it once again. And from this print statement we can see the first index points. All these first index points you can see. The index will be 17 in this case. Here it will be 36. Here it will be 53. Here it will be 65. Reduce. So we have to have this confined to a single axis, we can use a method called .all, here we have to specify the axis, axis equal to 1, and let's have everything inside the where statement, where condition, and now if you run it, you can see we get only the facial landmark index points, if you print the facial landmark points, you can see these are the facial landmark points.

So each of these facial landmark points will be having a particular number and that is what we are getting here. These are those numbers. This is still in an array format. We need to get this only the index numbers. You can see 173653 get only these index numbers and for that we can define a method, a simple method just above our for loop. Let's have it here. Here we are going to define the method to get the index numbers out of this, def, which is the keyword for defining a method.

Hope you have already learned in the Python basics. Index from array, we have to get the index only from these arrays and we are passing in a NumPy array. And then take this NumPy array inside a for loop for n in NumPy array of 0 which is the first element and let's have this n saved inside a variable. Let's define a variable here like index equal to none and the 0th value will be there inside the index. Then let's drag this for loop and return the index.

So whenever you get an array, you get the first index value. Of course, in our case, that will be the number. Store the number, then return the number. That's all. We can use this function in our code index point 1 equal to we can have that method and pass in the index point that we just got. That's all let's clear the console and run it once again and now you can see we got the refined face landmark points 1736 etc these are the the number of these points these landmark points.

If you print the number, you can, and for that we can use a method called cv2.putText, the arguments are the same, source image, the text that we are going to display, which we can have it as landmark number, then the origin point, which will be our x point, y point, the place where we need to write the text, then the color, we can have it as white, white will be fine. 255. For font face, we can have cv2.FONT_HERSHEY_SIMPLEX. This is one of the font face that OpenCV is having and let's have the font scale as one.

Let's now try to run this and see we got an error in our put text. Let's convert this into a string str and let's run it. Yes, we have the landmark. Oh, the font size is very large. Let's reduce the font size to some point 2. And you can see now we have the points. Here we are having the index point 1. With a single index point we cannot draw a triangle. We have to do it for getting all the three points. Let's have it like index point 2, index point 2, here index point 2, here index point 3.

Let's remove all those print statements. So we have all those index points, three index points. We can join together the three index points to form a triangle. So let's have all these points as set of three numbers which can join together to form each and every triangle. So simply we are converting those coordinate based triangles into facial landmark points based triangles. So for having the triangle let's have the set of three numbers. So for defining the triangle we need to have the three points as an array.

Since we have multiple triangles we need to have them inside a list. At first we will have an array triangle so that we can store a single value. It will have index point 1, index point 2, index point 3. This is for a single triangle. Let's define a list above this for loop. We can have a list triangle index points list. An empty list. Just initialize it. And here we need to append each and every triangle points that we got. That is the set of 3 points into this triangle index points list.

So triangle index point list dot append. The object we want to append is this triangle. For every for loop execution the appending will be happening. Let's print this triangle index points list and see if it have the values. Yes, this is our triangle index points list. We have the first triangle with 17, 36, 0. The second triangle with 36, 17, 18. Let's reduce the font to 3 and run it. Yes, if you join together this 17, 36 and 0, you will have a triangle like this.

So we are referring these landmark points instead of that x and y coordinates that's the difference that we made so that we can transfer this exactly into our destination image. And that's all for this step. Let's now have the next step in which we will be repeating all the steps that we had for our source image. We will do the same for destination image till we generate the convex hull of the destination image. You can see we had this much for the source image.

We will have till we find the convex hull. Let's copy till here. And paste it here. And let me change all these for making it compatible with the destination image. Destination image. Find faces in destination image. Let me change everything and come back. I have changed all the occurrences of source with destination. Here you can see exactly the same. The same code that we had for source till drawing the convex hull I have changed all those occurrences to destination.

Let me remove the comment so that let's display the convex hull of our destination image face. Let's run this and here you can see we have the landmark points of our destination image and also we have the convex hull drawn for our destination image. And let's reduce the thickness of our polylines. Run it. And you can see now the points and also the convex hull. The contour of the face is visible. You can see this was our source and this is our destination.

And that's all in this session. We will proceed with the rest of the things in our next session. See you soon. Bye bye.

4. Custom Face Swap using Python  part 4
========================================

See the code [here](./1.ipynb)

Hello and welcome back. We are now proceeding with the part 4 of our custom face swap using Python. In our previous session we completed the code till here. We had the convex hull of our destination image. And in this session we will proceed with the rest of the steps. And in step 10 we are going to crop the source triangles. You can see this is what we are trying to achieve. While looping through this for loop, this triangle index points will have the three point values of each and every triangle that we draw in our Delaunay triangulation of faces.

You can see. And just for example if I am talking about this triangle, during that particular iteration of the for loop, I am talking about the triangle number 10. Just for an example during the 10th iteration of our for loop we are at first drawing a bounding rectangle around that triangle because we cannot take the triangle as it is we have to take it as a rectangle have a rectangle or a square type of bounding box in order to get that thing from the image and you can see this is the extracted part that we are doing.

Here you can see from the source image we are cutting that part we are extracting only that particular rectangle starting from y till y plus the height of the rectangle and ending in x till x plus width of the rectangle and we are keeping it for later use we will be using it later in our code so we have the cropped source rectangle here and in this part we are going to remove Remove the rectangle points from the triangle points. Even though these points correspond to a triangle, like I said before, we cannot have a pure triangle.

We need to have it as a cutting of the triangle. That is, it will be a rectangular shape. We have to remove those rectangular part in order to get the actual triangular part. Finally we will have the source triangle points alone in this variable. So we have our cropped source rectangle and also the triangle area and just for demonstration we are trying to display them. I am trapping the for loop just for display while the for loop is at the 10th iteration that is while we are dealing with the 10th triangle.

Like I said before there are many triangles for example 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 maybe this will be the big triangle will be the 10th one. For demonstration I am drawing white line across these vertices of the triangle you can see and then displaying the triangle and also I am drawing a red line through the rectangle points you can see in the source image. Just to visualize it, this is an optional step. And then we are displaying the extracted cropped source rectangle.

You can see this is a cropped source rectangle. We are displaying that also just for demonstration. So this is the case of a single triangle. We know that this is a for loop and for every triangle the same extraction happens. So we have a bunch of triangles enclosed within a rectangular area with us. After completing these steps. Let's now proceed with the coding. We are defining a for loop here. So we have to indent outside the existing line. We have the code till here.

And now you can see the cursor is now in the main indentation. Let me have a comment. For every source triangle from the list of triangles, crop the bounding rectangle and extract only triangle points. This is what we are going to do. The indentation is defaulting here. Let me go back. Shift-Tab and you can see I am now in the main indentation. Let's start the code. Let's start with our for loop for i, triangle, index, index points in enumerate source, triangle, index, points list and this for loop we are going to get get x and y coordinates of the vertices source triangle point 1 equal to source face landmark points.

We can use this as our index. Triangle index landmark points. The first point is in index 0. So here we are trying to get the x and y coordinates of our first vertex point of the triangle and this will happen for every triangle in the source triangle index points list. And let's now have the lines for other two points. SourceTriangle point 2 and point 3. Here we have index point 1 and index point 2. And now we are combining all the three points into a NumPy array.

And here's a code, sourceTriangle equal to NumPy.Array and inside that we have to sourceTriangle.1, sourceTriangle.2, sourceTriangle.3 and the data type of this NumPy array is int32 or 32-bit integer numpy.int32 and now let's proceed with the next line which is drawing a bounding rectangle around Around the triangle, we are using a method called CV2.BoundingRect and inside that we are passing in the points around which we have to draw the bounding rectangle.

You can see these are the points, the three vertices that we have. We converted that into a NumPy array so that we can pass that into the method bounding rectangle and we are going to draw the bounding rectangle. Draw BoundingRectangle around the triangle points. We can have the BoundingRectangle in sourceRectangle equal to CV2. BoundingRectangle and inside that we have to pass in the array we just created and then we will extract starting point x and y then the width and height of the source rectangle so that we can use it for cropping.

We are copying that particular rectangle this area alone from the source image and we will keep that for later use. We can get the x by w and h, x, y, w, h equal to source rectangle and let's add and crop it for later use. Here we have crop source rectangle equal to source image. We are actually cropping the rectangle from the source image. This is a source image. You can see we are cropping it out from the source image. Specifying the area to crop.

Starting Y till Y plus height. The X coordinate X till X plus width. and now we have the rectangle we can create a mask in size of the cropped rectangle which will be like this cropped source rectangle mask equal to hope you are familiar with the NumPy dot zeros in which we are filling that mask with zeros array which means that will be a black mask in the dimensions height comma width that will be the cropped rectangle and the data type is NumPy. Unsigned integer 8 and now let's have the next step which is to remove all those rectangle points to obtain only the triangle points which we can keep for later use we can use it while swapping each and every triangle so this is the code source triangle points equal to numpy array we are taking the complete the whole rectangle with the triangle inside and we are subtracting the rectangular part to get only the triangle.

You can see triangle point 1, the 0 index minus x, 1 index minus y, then triangle point 2, 0 index minus x and 1 index minus y, triangle point 3, minus x and minus y and we are converting that into a NumPy array with 32 bit integer data type and saving it in source triangle points. RemoveRectanglePoints and keep the triangle points only for later use. SourceTrianglePoints equal to NumPy.ArrayOf, NumPy.ArrayOf, here we are defining an array inside the array, the first array point which will be SourceTrianglePoint1 with index 0 minus x comma SourceTrianglePoint1.

index point 1 of 1 minus y our first array comma let's paste this complete thing here once again enter comma for the third time point 2 point 3 here also point 2 and point 3 and we are converting the whole thing into a 32 bit integer numpy array comma numpy dot int 32 and we We closed this here. No, here. We have to close it after this one. Like that here also. Oh yes, we have a bracket here. We have to remove that. Okay, now it's fine. Now we have everything.

Let's insert some code like this. Just for displaying the lines, the triangle lines and also the rectangle. You can see with red color and displaying the source rectangle lines and also the cropped. This is the cropped source rectangle. Let's have it right now. For demo, select triangle 10. That is why this for loop is executing. Whenever the i-value reaches 10, we will have our demo display. Just to check what's happening. Display triangle lines in white.

We can have it like CV2.Line. We can have the line in source image itself, comma, starting from source. SourceTriangle.1 till SourceTriangle.2 in white color. Now we have to draw two more lines from 2 to 3 and 3 to 1. Copy and paste it two times. 1 to 1 to 2, 2 to 3 and 3 to 1. Now let's display that source image with the triangle inside it. So CV2.im show the title. Let's have it like 8.1 source triangle lines and we can display the source image itself to demonstrate that.

If you run it you can see. Before you proceed with another display right click and close all windows so that the next image will be appearing. Let's comment these. Control + 1. Convex hull also. Control + 1. Let's run it once again. Let's now run it and you can see we got all the lines. That's because we didn't specify the condition just to take only one triangle. Here we are specifying the condition that execute these lines only when i equal to 10. So let's do that.

If i equal to equal to 10, which means this code will execute only for this if condition, a colon here. Now run it and you can see here we have the triangle but it's displaying in blue. It seems like the short method of writing the color is not working. Let's have it as comma 255 comma 255 inside like this here also instead of this instead of this and now let's run it and now we have the triangle in white color you can see this is a triangle. Let's now go ahead and display the rectangle.

CV2.Rectangle, the image on which the rectangle need to be drawn and the starting point, the ending point and it will join these two points, X, Y, then the ending point is X plus W and Y plus height. This will be the ending point. It will join together these two points in red color with thickness of 1. So CV2.Rectangle, the image is source image itself. Point 1 will be X, Y, then point 2 will be X plus W, Y plus H and the color will be, let's have it as red color.

Let's now display it once again with the rectangle on it. Triangle lines in white. Rectangle red. 8.2 source rectangle lines. Run it. And you can see the rectangle, the bounding rectangle of this triangle. And finally we will for demonstration will display our cropped source rectangle. Let's use one more imshow, 8.3 cropped source rectangle. We had the cropped rectangle here. Run it. You can see it's here. This is our cropped rectangle. Right click on the taskbar where all these images are showing and click on close all windows.

Now, let's proceed with our next step which is to crop the destination triangle and create a mask. You can see almost all the steps are the same. Here it was for source triangle. There it's for destination triangle. Here we had the bounding rectangle for source. Here we have it for destination. And the only difference you can see is that for source image we have to cut this part out so that we can take it and place it in our destination image. But we don't have to cut it from the destination image.

We just have to create a mask so that this can be placed here. That's what we are doing here. Crop destination rectangle mask equal to NumPy dot zeros which is a zeros array mask which will be black in color with the height and width of the destination rectangle. So inside the destination image we are taking each and every triangle or the triangle while this for loop is executing. This is a for loop. Inside this for loop for every destination triangle we are not extracting this.

We are just creating a mask in the same size of this rectangle and then we are filling that mask, this is the mask you can see, the crop destination rectangle mask with white color in the area defined by these points, the destination triangle points. As you can see the source, triangle and destination triangle are of different sizes. What we have to do is we have to take this and place it inside this by actually stretching or squeezing based on the size.

This is what we are going to do in our next session. So before that we have to create a mask so that we can place this source bit inside that. The only changes you can see crop destination rectangle mask instead of our instead of we cropping the whole rectangle out of the image and then fill that rectangle mask with white color in the area destination triangle points and that will give us this one. So let's copy all the code is exactly the same. You can see.

Now let's copy everything and paste it once again here for every destination triangle from the rest of triangles. Crop the bounding rectangle. We are not cropping it. Extract only the triangle points and create a mask with the triangle. That's what going to happen. And let me change all these source to destination and our code will be matching this. I will come back after that. The only two additional lines we have is this one crop destination rectangle mask equal to numpy dot zeros.

In the height and width of the destination rectangle we are creating a black mask and then inside Inside the mask we are drawing a polygon which happens to be a triangle with color white inside this mask. You can see this mask. Those are the two additional steps that we require and then we are displaying everything. The destination image triangles and the rectangles of destination image then the destination rectangle lines actually we don't want this we are not cropping the rectangle.

9.2, 9.3 and let's run this code click on run and here's our source and here's our destination triangle lines then in 9.2 we have our destination rectangle and then we have our mask in black color and inside that we filled a polygon in the shape of triangle with white color. So what we are going to do in our later sessions is we will get this whatever the content inside this triangle and will try to paste it inside this triangle by adjusting the width and height.

That's actually the secret of face swapping. We have the source face divided into multiple triangles. We have the destination face divided into multiple triangles. Take each and every source triangle paste it inside the destination triangle you can see take this paste it here of course the size and shape will differ we have to adjust it to match the destination dimensions and this happens multiple times until all the triangles are filled and that will give us a swapped face of our source image in our destination image.

So that's all in this session. See you soon in the next one. Have a great time. Bye bye.

5. Custom Face Swap using Python  part 5
========================================

See the code [here](./1.ipynb)

Hello and welcome back. We are now proceed with part 5 of our custom FaceSwap using Python. We have completed cropping the source triangle and also creating a destination triangle mask for each and every triangle. And in this session we will proceed with whatever the content we have inside the source triangle. We are going to warp that into the destination mask that we had, you know, this is the mask and inside that mask we are squeezing and stretching this source image to fit inside this mask.

Let's see the steps one by one. We already have the source triangle points. You can see, if you scroll up, you can see this is the source triangle points. With all those rectangle remaining area subtracted from the source triangle which means the outside rectangular part of this rectangle will be black. Only the inside triangle will be the valid pixels. Those are our source triangle points and the destination triangle points will be the destination triangle points that we created.

Scroll down and you can see destination triangle points in exactly the same way like we created the source triangle points by subtracting the outside rectangular part and then we use that to create a mask in our previous session. We didn't crop the triangle. We created a mask and after these two steps we will be having the NumPy array of source triangle pixels and also destination triangle pixels and after that we will use a method called warp affine in which we are going to warp the cropped source rectangle into the destination.

This is a cropped source rectangle into the destination mask you can see and by placing this mask we will have only the white area the white portion visible like this but inside the white portion we have to fill in with this whatever the thing we have inside this triangle. We are using a matrix called transformation matrix in which we are telling the OpenCV warpAffine method how to transform this small strip of this triangle to fill in within this shape.

And while explaining I missed out one important step actually this thing happens when we do a bitwise AND operation where we are placing the mask which contains a black rectangle. With zeroes array rectangle with only a white polygon which is actually the size of the destination triangle. We are placing this mask over the warped triangle so that we can have only this much portion displayed. We can now use this part to place it in the corresponding locations of the destination face and we will have the swap face.

We are doing two imshows. You can see just only the warp triangle and the warp triangle after we do the bitwise and which means only the intersecting part bitwise and operation refers to an intersecting operation where only the intersecting part will be displayed or will be taken out. So let's type these steps here this one also should happen within this for loop because we are doing the same for each and every triangle even though we are using only one for demonstration we are doing it for every triangle so we have to place it in a single tab indentation like this so that it will match our for loop.

Now let's have the comment converting to NumPy array. We are doing it to pass that into our warp affine methods. So source triangle points equal to NumPy dot float32. A float32 NumPy array is accepted by our transformation matrix creation method of OpenCV. That's why we are doing this. Source triangle points. The same for destination also. Copy, paste. Destination triangle points equal to NumPy.float32 destination triangle points. Then we are creating the transformation matrix for warpAffine, a third matrix equal to cv2.getAffineTransform, the first argument is the source triangle points and the second argument is the destination triangle points.

And then we are creating the warp triangles. WarpTriangle equal to, we are using a method called cv2.warpAffine. The source. We are doing it only for the source triangle because we have to warp that so that we can place it in the destination triangle. So this need to be done only for the source triangle. The source is our cropped source triangle with the matrix as matrix and the destination size will be the width and height. We defined it here. You can see this is the width and height of the destination rectangle.

That is our destination size. Here we have cropped source triangle. No it's not triangle it's rectangle cropped source rectangle. And then we are placing this within the destination rectangle there will be a white triangle mask over the warped triangle let's have it as destination rectangle mask itself here we are doing that warped triangle equal to cv2 dot using the bitwise and the source image is we are doing the bitwise and using a mask so we have to specify only a single source but we have to specify only a single source but we have to Let me specify it in source 1 and source 2 the same source which is our warp triangle here also warp triangle then the mask comma mask equal to cropped destination rectangle mask we created in our previous session and close the method or actually we need to close it after the method you can see here close let me remove the space here.

Here also warped triangle. Okay, now it's fine. Now let's do the display just to demonstrate things. We are trapping the iteration number 10 which will be for the 10th triangle. Just for demonstration we are showing the warped triangle and also the warped triangle after the bitwise AND like this. Paste it here. If i equal to 10, cv2.imshow, let's have this here, copy and paste it here at first and then we will paste it after the masking. So imshow is 10.1, we will have the warp triangle.

Let's display like this, warp source triangle with respect to the destination triangle points. Here one more time after the masking, 10.2, warp source triangle with the mask and let's now execute this and see, run. Actually we are warping the rectangle at first and then we place the mask to get the triangle. So we have to do few changes in the names here, warp rectangle, rectangle, now it's fine. Now it's meaningful that we got the word rectangle. Now let's run this and see and before we run, let's close all our previous OpenCV windows.

And you can see 10.1 and 10.2. Here you can see the rectangle, complete rectangle is visible. After placing the mask, only the triangle area is visible you can see. We are cropping each and every rectangle. Then we are warping it and then we are actually placing the mask to get only the triangle which matches the destination. So actually the warping is done for the rectangle even though we mentioned like we are doing it for the triangle. This happens in a for loop which means it happens for all the triangles.

Now we have the single warp triangle. We are going to place that in the canvas that we already created for our destination image. The canvas that we created in the size and shape of our destination image. We are going to place each and every triangle that we have in the canvas. You can see triangle 1, 2, 3, 4, 5, 6, 7, 8, 9 and maybe this is 10. Then we will have 11, 12, 13. And everything joined together to form the face which matches the size of the destination face.

We will have it inside our canvas which we already created. You can see in line number 36 we created a destination image canvas, a 0s array canvas which means the canvas is fully black. We created it in the same shape and size of our destination image. So we are going to place everything inside that and this is the code that we are going to use. While placing these triangles we may encounter a problem where within the border of these triangles there will be a small white partition.

It's not actually the white that we draw. A default white part which occur in the border of the triangle. We need to remove that and that's why we have the steps till here. These four lines. At first we are just slicing a bit of the zeros array the destination image canvas then we are converting that into grayscale which means we have that in a single dimension and then using the threshold method we are converting all the pixels ranging from 1 to 255 excluding the zero zero means black so whatever the pixel that is not black should be taken as So we are creating a canvas and removing all those borderlines because whatever the value that is more than 0 will be converted to white and whatever is 0 will be retained as 0.

So we have a perfect mask for that triangle and then we are doing a bitwise AND operation which will place the mask over the warped triangle. We are going to add that triangle into the new destination face canvas area you can see. And we have a new destination canvas area which will look something like this. We are then placing that inside the destination image canvas. This will be the destination image canvas at the exact same place we mentioned here. Y starting till Y plus H, X till X plus W.

That is the designated place for that canvas, little canvas area that we have. We will repeat these steps for each and every triangle until we get the whole face filled up. Let's try these steps in our program. Let me close all the imshow windows and go down here. Let's have the code still inside our for loop. New destination face canvas area steps to remove white using masking. So new destination face canvas area equal to destination. We are slicing a portion, a small rectangular portion from our actual destination image canvas.

So destination image canvas in exactly the same size of the small rectangle which will be Y till Y plus H and X till X plus W. New destination face canvas area gray equal to CV2.CVT. Hope you are familiar with this method because we have already used it. The source will be our new destination face canvas area, the color code will be cv2.colorbgr to gray and then we are creating a mask to cut with the pixels inside triangle excluding the white lines. We are using the method threshold which will return two values so we are using two values here mask underscore created triangle equal to CV2 dot threshold the source will be the new destination face canvas gray and threshold will be starting from 1 and the maximum value will be 255.

The threshold type is cv2.thresh binary inversion which means and we are specifying that all the pixels from 1 to 255 should be black. Normal case it will be converted to white when using a binary threshold but here we are using an inverse threshold which means it will be converted to black and the background will be converted to white. In the next step we are placing the mask created. Here it will be WarpedTriangle equal to CV2.bitwise and the source and destination will be the same which is our WarpedTriangle, WarpedTriangle, WarpedTriangle, this is the WarpedTriangle.

The mask is the one we just created. The mask created triangle, mask equal to this one. Placing our masked triangle inside the small canvas area and that will be saved in the new destination canvas area itself. New destination canvas area equal to CV2.add. The two things that we are going to add is the canvas and also the process warp triangle. Now place the new canvas with triangle in it to the large destination canvas at the designated location. For every triangle there will be a designated location like this.

We have to place every triangle at that location to get the complete face pasted inside the destination image canvas. So we need to place everything inside our destination image canvas at the same position equal to our new destination face canvas area. We are just pasting this into this, this position. Now let's have few statements to do the demonstration. Let's have the whole thing copy and paste it here. 11, pasting the triangle at destination canvas.

Let's have our destination image canvas displayed and this will be for each and every triangle and we are trapping the triangle number 10. Now let's have one more statement which will be outside the for loop so that we can have the complete destination canvas image with all those triangles placed in it. So cv2.imshow have it here with the main program indentation completed destination canvas. So that's all. Let's now try to run this. Click on run. And yes, this was our 10th triangle.

And after completing the placement of all those triangles, we have our face like this. You can comment the lines which will draw this triangle and the rectangle. But anyway, let's keep it till the end so that we can trace that particular triangle we are referring to for demonstration. So that's all in this session. The code you can download it from the Google Drive link that I have provided in the final session of this course so that you don't have to get exhausted typing all these 300 lines of code.

In our next session, we will proceed with swapping this face. That is, we already have the face. We have to place it like this. Just take the face and paste it in the source image and the rest of the steps to smoothen out the two faces. So, see you soon. Have a great time. Bye-bye.

6. Custom Face Swap using Python  part 6
========================================

See the code [here](./1.ipynb)

Hello and welcome back. We are nearing to the completion of our custom face swap program. We have done reconstructing the destination face in our previous session. This was the code we completed in our previous session. We reconstructed the face. We did some techniques to remove the white line. For example, if you change this threshold to some 200 value and if you run the code, you can see the face will be having some white lines. We did the technique in these three lines, which actually removed the white lines using thresholding.

And finally, we got all the triangles arranged in the canvas to get our destination face. All that remains is we have to take out the destination face and replace it with this face just only this portion because we have created this face exactly in size with the destination face so we have to replace that much portion with our newly created face. We are proceeding with that step in our part 6. So this is the code using which we are going to swap the destination face with the newly created face.

At first we are just creating a canvas with the same size as that of the destination image. We are creating a zeros array. We are using the NumPy method zeros like and we are passing in the image as a parameter which will create a zeros array. The whole canvas will be black and we are going to draw a polygon in exactly the same shape of the convex hull of our destination image and when we create it the outer part will be black and this polygon will be white.

We will use one more method which is the bitwise NOT which will invert the colors you can see and then we are going to place this the created face mask. We are going to take this and place it on top of our destination image and the result will be an image with this much portion like this and then we are using the OpenCV add method to add the destination image canvas into the image that we just created by using the bitwise and that is we are just adding the face that we created in our previous step.

You can see this one. In our previous session, we created this one. We are going to place this on top of this to generate the final image. You can see there is a color difference between the face that we paste into the destination image. We will solve this problem in our next step. So let's proceed it till here. It's very easy. Only these steps. Create a new canvas for final image in exactly the same size of destination image. Let's have it like new destination or we can have it like final destination canvas equal to NumPy dot zeros like we are having only one argument which is the destination image.

but we want the canvas to be simple so we are not using the color image we are using the grayscale image because it will be single dimensional with single channel if we are using color image it will be more complex we will have a canvas with three layers we don't want that so we are creating the canvas with zeros array like the destination image grayscale and if you want to display that you can display it here and make sure you type this code in the main program indent not inside the for loop not inside any of the for loop this is the main program indentation you can see let's have it like 13.1 the final destination canvas if you run it you can see this is the final destination canvas exactly the same size as that of our destination image you can see let me right click close our windows and now we are proceeding with the next step which is to create the destination face mask. We can name it like final destination face mask equal to.

I'm just renaming it because this will be more meaningful. CV2 dot fill convex poly and inside that the image will be final destination canvas and inside that we are going to create a polygon with the points same as the destination, face, convex hull. Destination, face, convex hull. So we are creating a mask based on that points. Destination, face, convex hull and the color of the mask will be white which is 255. If you want to you can display that also.

Let's display them one by one as we approach to the final face. 13.2 final destination face mask. If you run it you can see this is our final destination face mask. But there is a problem. Whatever there in the white color will be visible and whatever there in the black color will be masked. We don't want to mask all these parts and display only this. We want to mask at first the face itself. Just like this, we have to mask only the face. So we have to invert these colors.

We have to change the color of this area to white and this to black using a bitwise NOT operation, final destination face mask equal to CV2 dot bitwise NOT, the source image will be final destination face mask itself. Now if you display this, the inverted final destination face mask, let me close all windows, click on run and you can see this was the original mask and this is the inverted one, the color inverted face mask. Now we will create this image by placing this mask over the destination image so that only the face will be masked.

Let's have the name like destination face mask equal to cv2.bitwise and and we are all loading this bitwise and we will be using both source and destination the same image which is our destination image here also destination image and we are using a mask there which is our mask equal to this one the final destination face mask. Now if you display this 13.4, the destination face mask. Click on run. You can see this was the mask we used and this is the destination image with only the face mask and let's have one more line in which we are going to add the face that we created here.

This one we created in our last session. We will add that into this image. And you can see we will have the new face. So let's proceed with that step. That is also a bitwise operation and add operation. So destination face. Let's have the name like destination with face equal to CV2 dot. We are adding the destination face masked comma with our destination image canvas and if you display this final image you can see cv2.im show the destination with face destination with face and let me close everything close all windows and run out again you can see we got our final image the destination with face we still have this triangle and the red rectangle.

Let's remove that. Close all. This is a line. Let's select everything and control 1. Here also we can remove all those imshow lines just to keep everything neat. Control, control 1. Here also select control 1. This one also. Select everything. Control 1. Comment this. This one. This one. This one. Let's select till here. Ctrl+1. And you can see we commented those lines also. Now we will have only a single imshow display. All the other things has been commented out.

Okay. Let's now run it once again. And you can see we now have only one single imshow window. We have the face placed on top of the destination face. Adjusted, stretched and skewed into the exact size of our destination image but still we have a problem. It's like some paper cutting has been placed on top of the image. You can see the complexion difference here. The lighting and everything is different. So we can easily find out the swapping here. In our next step, we will be using a method called SeamlessClone in order to seamlessly adjust the color of this much portion of the image so that the distinction between these edges will not be that much visible.

And the final image is expected to look like this. You can see we cannot trace those edges here. It has been seamlessly blended with the surrounding pixel color and also the lighting you can see. So in order to make use of this seamless clone we have to specify at which part of the image we need to apply the seamless clone. You can see we need to apply that to only this part which is the actual convex hull of the destination image. And in order to make use of the seamless clone method we have to find a central point.

We have to specify that to the function so that it can seamlessly adjust the pixels like this. We have to find the center point of our destination face convex hull and then adjust it using the seamless clone method. Let's have it like destination face center point equal to CV2 dot bounding rectangle. So in order to find the center point we need to have the dimensions or the x and y including the width and height of our destination face So let's have a bounding rectangle, CV2 dot bounding rectangle around the destination face convex hull.

So that will give the height, width and x and y point of the bounding rectangle around the convex hull. You can see this much portion. We have to get the center point. So in order to do that we need the x comma y comma the width and height. And now the destination face center point equal to and in order to find the center point of a rectangle you can use a formula similar to this x1 plus x2 by 2 divided by 2 y1 plus y2 divided by 2. And we are having x1 and x2 as x itself.

So x plus x divided by 2 comma y plus y divided by 2. And we have to convert these into integers. Int. Let's do the same here also. Int. And let's have both of these values inside like this. So that we can have the center point and now let's have the seamless cloned face in seamless cloned face equal to CV2 dot seamless clone. The first argument is the source image which is our destination with face. The second argument is the destination. So we are trying to get this destination with face in par with our original destination image.

Which will be this one. So we are specifying the program that we need to have our source image seamlessly cloned to look as the color and complexion, the lighting of this image. And let's specify the destination, which is our destination, which is our original destination image. Then the mask, we have the destination face mask. This one. Copy and paste it here. Then the central point, we have already found out the central point, the destination face central point, place it here.

And for flag, we can mention that it should be a normal clone. Remove the brackets, just only the flag and let's close the bracket here. So you can see we have the seamless clone face in this. The only thing now remaining is to display that. So cv2.imshow 14 seamless clone face which is inside this and let's now try to run this. We have a problem here it's saying that the region of interest is actually not matching which means there's a mistake when we calculated the center point.

I checked this and we missed to add the width. This will be the correct formula. To x plus x plus width, here y plus y plus height. That will give the correct center point. Let's now run once again. You can see we still have the error. We did another mistake also. Let's go and check here. Final destination canvas. Here you can see we are actually inverting the color of the face mask. We actually have to invert the color of the face canvas not actually the face mask.

Let's have it like final destination canvas and this will be our mask. The whole canvas will be our mask instead of this one. So these are the two changes. At first we have to correct the formula for finding the center point. And then here the canvas itself is getting the bitwise NOT and we are using the canvas itself as the mask here. So that's all. Let's now try once again. Run. You can see we have the two images. The first one without the seamless clone and the next one with the seamless clone.

You can see now this edges has been gone and this part is now adjusted with the rest of the face. It look really natural. Let's have a small addition also for convenience. Close all imshow windows when any key is pressed. So this will be like we will receive any key cv2.wait key of 0 which will get any key press and then destroy all the open cv windows because when you are doing the program some 10 to 15 open cv windows will be open. You just click on any window press a key and all the windows will be closed.

The method is destroy all windows. Let's now try that, click on run and now I am clicking on any of the windows, open windows and press a key, it will close all the windows. Or else you have to go here in taskbar, right click on the group of windows and select close all, but this will be more easy. So we have successfully completed our custom face swap for an image. In our next session we will do it for a real-time video using the webcam and also for a video that is already saved in your computer.

Since we already have the code with us right now it will be more easy and you can see the code folder including the programs, the images, tools, the data set, the whole folder including all these. I will upload to my Google Drive. You can download it and use it. So that's all in this session. See you soon in the next one. Have a great time. Bye Bye.

## 7. Realtime Webcam Custom Face Swap using Python

1. Realtime Custom Face Swap using Python - Part 1
==================================================

![76.png](./images/76.png)
![77.png](./images/77.png)
![78.png](./images/78.png)
![79.png](./images/79.png)
![80.png](./images/80.png)
![81.png](./images/81.png)
![82.png](./images/82.png)

Hello and welcome back. In our previous session we did the custom face swap using Python for a single image. We have completed the code and we obtained the results. This was our source image. This is our destination image. And finally we were able to swap the face of our destination image with the face of our source image. image. You can see this is our result. In this session we will reuse this code to make it work for a real-time video. So real-time video means the video which is playing right now.

We will try our face swap with a live video. And here is the code that we can use to get the frames or the video stream from our web camera. We are using an OpenCV method called CV2.VideoCapture. And inside this video capture we have to specify the index of our camera. If you are using the default camera of your computer, here I am using my web camera which is the default camera. I can use the index as 0, there is there is a second camera the index will be 1, if there is a third the index will be 2 like that.

So in most of the case the index will be 0 and this will give us back the webcam video stream. One by one it will be giving us the frames. What we have to do is we have to consider this frame as our destination image so that we can have a face as the source image and our own real-time video as the destination image. And we will be using a while loop, an indefinite while loop, which will execute until we receive frames from this stream, you can see webcam video stream dot read, which will give us back the current frame.

In a single second there will be multiple frames given back by our webcam video stream object, we will be getting each and every frame and another boolean which is a return status or you can call it. We call it as a retrieval status. We are not considering that as of now. We are focusing on this current frame object only and then using this while loop itself we can loop through whatever the code that we have in order to process the image and swap the faces.

Whatever the video you see is a sequence of frames so we are also displaying the sequence of frames so that it will look like a video and in order to break this while loop we have to give some condition here we are giving a condition like we have to listen for a key press for 1 millisecond and if the key press is the key Q then break the indefinite while loop. So if you focus on the window that is displaying these frames press Q in your keyboard and the while loop will be exited or the while loop will be broken and then after breaking the while loop we need to release the webcam video stream so that the camera can be used by other applications and also we will destroy all the CV2.im show windows.

Let's look into the changes that we have to make in the code. The first change is of course to receive the webcam video stream using CV2.VideoCapture method. Then the next change will be to create an indefinite while loop and loop through each and every frame of this webcam video stream. And the second set of change will be after this line here we are getting the number of destination faces. And we need to process only if the video contains at least one face.

I recommend you use a video with a single face or else it will try to keep on swapping the nearby faces and there's a chance that the program can crash. And the third set of changes will be to conclude the if statement with an else statement. And you can see if there is at least one face in that frame then we have to display the processed face the final face that we have or else we have to display the destination image as it is received without any processing and here comes our loop termination condition if the key Q is pressed we have to break the loop then release the webcam and destroy all the windows.

Now we will see how we can make these changes.

2. Realtime Custom Face Swap using Python - Part 2
==================================================

See the code [here](./2.ipynb)

We can reuse our previous code which is our custom face swap image .py. Let's save this file as file save as, instead of custom face swap image, we can have it like real time. Click on save and now we have another copy of the file we can make the changes here. And as a first step we have to get the webcam video stream. Webcam video stream equal to CV2 dot video capture of zero. Here after the frontal face predictor let's have get the webcam video stream.

Webcam video stream equal to CV2 dot video capture of the index of camera is zero and then here we are using another image because since I am using my face We will be getting the most out of the result by using a face which have the landmark similar to the destination face. In this case we are using an image of our beloved Prime Minister of India Mr. Narendra Modi. I will be using his face because the face landmarks are almost similar with my face. That is its round face.

If I was supposed to use a lengthy face like And with this the result may not be looking good. So I am using this image modi.jpg as our source image and instead of a static destination face we will be using our frame from the webcam video stream current frame equal to webcam video stream dot read and then we are using this current frame as our destination image. We can replace this with our current frame that's all and here we have to define the while loop while here so we are defining a while loop while true colon and this will be the while loop and all the statement after this will be within the while loop.

So let's have all the statements from here. Let me select and move the mouse down so that all the code will be selected till this imshow and press a tab so that all the code will be inside our while loop. You can see. And here's another change. We are introducing an if condition to check if the video have at least one face. Here's an if condition. If length of destination faces returned by our frontal face detector is greater than zero. We are also introducing a print statement just to display the current number of faces in the stream.

So here's the code. Scroll down till we reach. For destination image here we are going to insert the code. At first having a print statement. Print the number of faces in video stream. We can have a placeholder like this and let's have the placeholder filled with this value length of destination faces comma length of destination faces. We are using the format method instead of comma we can use. Format and place this inside the format and one more bracket to close the print statement let's have a colon okay now it's fine here we are going to insert our if condition let's have like if length of destination faces let's have it like equal to that is 2 equal to equal to equal to 1 we don't want multiple faces in the frame so if there is one face then This is if condition.

And just like how we did for our while loop we have to take everything and place it inside this if condition. Let's select everything from here till this imshow. Press the tab once again and you can see our code is now inside our if condition. And now we have to give the else part here. After this press a backspace so that you will be indented to our if statements indentation else colon press enter and if there is more than one face or if there is no face then we have to display the actual frame without processing it.

Make sure you keep the two titles same or else you will be having multiple windows we need to display everything inside a single window so let's have it like final frame here also exactly the same final or we can have video final video here also final video and if at least if there is a valid face show this or else just show the destination image. Without any processing just show that image and then as the final step now we have to define the termination condition within the indentation of for loop not inside the if else condition we have to press and enter and then press a backspace if CV2 dot wait key of one and we are waiting for a key press for one millisecond for every frame.

And if the keypress is Q, this is the code that is returned by the keypress, which is we are checking if it's equal to Q, 0, X, F, F, equal to O, R, D, which is used to convert the returned keypress code from a higher bit to a lower bit so that we can check this. And checking the last four digits is matching this, colon, enter. If yes, we have to break the while loop. Invalid center. Actually, we need only one. I am present here. OK, and we need to have the steps to release the webcam video stream and close all OpenCV windows.

We have the close all OpenCV windows. When Q key is pressed, release webcam stream and close all imshow windows when Q key is pressed, webcam video stream dot release and CV2 dot destroy all windows. That's all. We have our code ready. Now before I run it, I have to release my current webcam usage. You can see I am recording using my webcam. I have to release that so that our Python program can use this. Give me a moment. Now I have turned off the camera.

Comment out all the other imshow windows so that our program will display only our final video frame. Let's now try to run this and see how it's working. Click on run. We have a problem here. We have to find the length and then compare it with one. We had a typo here. If length of destination face equal to one, this should be the format. Click on run and here's our video. You can see it seamlessly integrated the face to my face and you can see even the shape is the same.

So that's why I recommend to try source and destination face with the same kind of face like this so that you will get a really good result while integrating. You can see if I frown, if I smile and if I open my mouth you can see everything is working here and if I cover my face you can see it will not be getting the image and it will stream the actual image. frames. If the program is detecting one face it will keep on displaying the processed frame. Our source image is having less lighting that's why this part is darker than the other part.

You can also play around with the other imshow statements just to see how things are working. Destination face mask, the inverted final mask, the final destination mask. Let's uncomment these lines and run once again. Here you can see our final video. Here you can see the mask, the destination face mask. This is how things work. You can see while I move my face the mask is also moving. That masked part is actually getting replaced. You can see. It will be interesting if you uncomment other parts also.

Uncomment this and run it. Actually the indentation does not match. Uncomment, press a tab. Now it's fine. Run. You can see this is the completed destination canvas that's being placed on top of my face which is our destination face. So this is what happening behind the scenes. So that's all in this session. See you soon in the next session.

## 8. Pre-saved Video Custom Face Swap using Python

1. Pre-saved Video Custom Face Swap using Python
================================================

See the code [here](./3.ipynb)

Hello and welcome back. We have successfully completed our real time custom face swap using Python in our previous session. Now in this quick session we will do it for a pre-saved video. The code will be exactly the same like as we have in our previous session. Let's save a copy, save as custom face swap video, save and then we can make the changes. You can see the first change will be to replace the video camera index that is zero index. So we are just replacing the stream with a file.

All the other mechanisms are the same. It will return each and every frame and we can process those frames. I have a video saved in the images folder. You can see Bruce Willis. This is the video. Make sure your video have the face, front face correctly The video name is brucewillis.mp4. So let's have the video name. Instead of this video capture we need to have the video path which is images slash brucewillis.mp4 and the face matching somewhat similar to Bruce Willis is of course our Jason Statham.

So let's use his image itself, jason.jpg, pre-saved video stream. Everything else is the same. Here we are not using an indefinite while loop because unlike our real-time video which will be keeping on sending the frames till the camera is on but here if the video ends you can see the video will be ending in some 17 seconds or so after the video ends we don't have to process the frames. So we have to define a condition like you can see. We are checking if the video stream is still opened.

Let's change it like this. File video stream dot is opened. Instead of this file let's change the name from webcam video stream to file video stream. So file video stream dot is opened. If yes proceed with the while loop. Here we have defined name. let's have this here instead of webcam video stream get the frame from file video stream that's all the changes here also we need to change the name of the stream instead of webcam video stream give file video stream release file stream and close all imshow windows click on run and here's our final video just like I said this is not a production version we'll be considering our deep.

Fake as our production version. This is just a demonstration. You can see it's still not that good but this is the basic working of a face swapping mechanism by splitting the face into triangles and taking that placing it in the destination image. This is how face swapping works. You can see it's fine. While the video end we had an error like just after the video end it got an empty frame. Let's have a condition here. If destination image is not none. In Python, null is called as none.

We can place everything inside this if condition. Select everything till here. Press tab and now everything will be inside that if condition. Let's run it once again. And here's our video. And we reached the final frame of our video. You can see, yes, gracefully reached the end of the video without any error. Click anywhere in this window and press Q and everything will exit. We have done with the part 1 of this course and we will proceed with the part 2.

So see you soon. Have a great time. Bye bye.

## 9. Introduction to First Order Animation Model and Colab GPU

1. Introduction to First Order Animation Model and Colab GPU
============================================================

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

Hello and welcome back. Previously in this course we were trying to create our own custom face swapping program in which we simply divided the face into triangular areas and swapped each triangle area from the source image to the destination image. That was just a very basic thing and you saw that it was not that perfect and now we will proceed with another technique called as the first order motion model for image animation for our deepfake implementation.

We are not actually doing a face swap here. We are just trying to copy the movements of a source video into a picture. The first order motion model for Image Animation is actually a paper submitted by Aliaksandr Siarohin, Stéphane Lathuilière, Sergey Tulyakov, Elisa Ricci, and Nicu Sebe. These people were the brain behind this first order motion model for Image Animation. And here's a paper which was actually submitted to Cornell University. If you go to this link you can find the details about this paper all the research and the other details here and this is the github link of first order motion model you can see if you scroll down you can see this gif animation you can see here this is the source video Donald Trump is saying something that is our driving video and these are the images the source image and the rest of the video.

The result will be an animated video based on the source image but copying all the movements from the driving video. You can see it's really fantastic. It seems like really they are speaking. If you have a driving video and if you have a source image, you can easily generate a real looking fake video. Click on GitHub. This is actually Aliaksandr Siarohin's GitHub page. If you scroll down, you can see they were using three different data sets. The first data set to generate the animated video where the source image is animated based on the driving video.

And even though the demonstrations and examples in the first order motion model paper can be done easily, the problem is that it requires a lot of CPU power. The CPU available in your desktop or laptop computer that will take even days to complete the training and generating of a video. And this problem can be resolved by using a GPU instead of a CPU. A CPU is a central processing unit of the computer. There all the instructions Terms are executed in a sequence, one after another.

But in a GPU, things are done parallel. You can see, the logical unit of CPU is very limited but in GPU, we have hundreds of cores compared to only 4 or 8 cores of a CPU. So things will be exponentially faster while using a GPU compared to a CPU. You have to get a separate GPU like this for doing your model training and processing and this can be very expensive you can see it's around $300. Here Google come for our rescue. Google will let us use their high speed Tesla GPU for free.

Even though there's a fair usage limit for the GPU time but it's free. We can use the Google GPU using a platform called Google Colab or Google Colaboratory to run our programs. Google Colab is offering a Python runtime environment in which there will be a CPU for normal Python execution and for deep learning and stuff like that. You can use GPU which is a Tesla K80 GPU and also there is a TPU which is a tensor processing unit which can be specifically used for tensorflow models.

We are not using that. We are actually using the GPU. So that's all about an introduction to first order motion model paper and also the Colab GPU that we are going to use. In our next session we will set up this Colab runtime Same environment so that we can proceed with our exercise. See you soon. Have a great time. Bye Bye.

## 10. Setting up Google Colab

1. Setting up Google Colab - Part 1
===================================

![96.png](./images/96.png)

Hello and welcome back. We are now proceeding with the deepfake implementation. Like we discussed in our previous session, we are going to do it with the free Colab GPU and also the free storage offered by Google Drive. So let's see how we can prepare the Google Drive and also the Colab for us to start with the process. So in order to do that, the first step will It will be of course to create a Google Drive account and create a new folder called DeepFake inside your Google Drive.

Since Google Drive is a Google feature, we should be having a Google account. So in order to create a Google account, you can just go to google.com and create a new account. I have created a Google account like this. So once you have the Google account, you can go to drive.google.com and then select your Sign in using your Google account and password. Now you will be inside the Google Drive. This is my Google Drive. And the next step will be to create a new folder in my Google Drive called as the Deepfake.

If you already have a Google Drive, you will be having all those recent files listed here. So if you see that confusing, you can always go to settings, click here on this gear icon And go to settings. Here you can see suggestions. You can turn off this feature. Click on done. So that all those unwanted recent file listings will be removed and you will be getting a plain Google Drive display. So let's create a new folder. Click on new folder deepfake. Create.

Yes. Now we have the deepfake folder. Let's go to the next step in which we will be uploading a sample Driving Video and also Source Images folder. I have it already ready with me. I will be sharing the complete code folder with you so that you can also access it. I have saved it in code-images-samples. This is our folder. I have downloaded these sample images from the repository itself. Like we said before, these images are called as a source image and we need a driving video to convert to the code.

So, in order to do that we need a driving video. I have already recorded a driving video. This is my driving video. I was just reading out a Wikipedia article on deepfake. So, this is our driving video and these are our source images. Based on this driving video, the program should animate these source images. So at first we have to upload these samples into our Google Drive. This is our Google Drive. Inside the deepfake folder we have to upload this samples folder.

Click on new folder upload select the folder you want to upload. This is the folder we want to upload samples inside code images click on upload you can see See it's getting uploaded. It will take some time based on the speed of your internet connection. The upload is now complete. Now we will discuss few tips about the source image and driving videos. So the best practice for creating a driving video is that it should be front facing. A little bit of head movement while speaking is fine, but it should be front facing most Most of the time and the face should be in a good range with the camera.

You should not be farther or you should not be that much closer to the camera. It should keep a decent range with the camera and it's advisable to keep a plain background and never cover your face with your hands while creating a driving video. About source images, you can see these are our source images. I recommend for best results, the source image should be in a square dimension. You can see these are the source images I downloaded from their GitHub itself.

You can see the dimensions, it's square images, almost within some 500 pixel range, a minimum of 256, it's a recommended size. You can reach up to 500 pixels, here you can see. So preferred minimum size is 256 pixels and preferably the format is PNG or JPG.

2. Setting up Google Colab - Part 2
===================================

![97.png](./images/97.png)
![98.png](./images/98.png)
![99.png](./images/99.png)
![100.png](./images/100.png)
![101.png](./images/101.png)
![102.png](./images/102.png)
![103.png](./images/103.png)
![104.png](./images/104.png)
![105.png](./images/105.png)
![106.png](./images/106.png)

Now we will create the Colab Notebook. In order to create the Colab Notebook you can go to New, More, Google Colaboratory. This will create a new Colab Notebook. But we are not going to do that. We are just copying the Colab Notebook that's already there in the GitHub account of Aliaksandr Siarohin. So that we will have all those steps already defined in it. Rather than we create a new Colab notebook and type out everything, we can just use their demo.ipynb which is our Colab notebook saved inside this GitHub account.

Let me go to this GitHub. This is the GitHub account. In the first order model folder, if you scroll down, you can see a demo.ipynb file. Click on it. This is the Colab notebook they have in their repository. We have to open it with Colab. Click on that. It will open with Colab. So this is the Colab window. Now we have the file, but this file is actually the file from the repository. We don't want to change anything here. We need to copy this file into our own Google Drive and then we can make the changes.

You can click on this Copy to Drive button here. Click on Copy to Drive. It's creating a copy of this Colab notebook. OK. Copy is now complete. Cannot open that in a new window because my pop-up blocker is blocking it. OK. It's OK. No problem. Let's close this and go back to our Google Drive. Click on my drive and here you can see we have a new folder called Colab Notebook. Inside that we will have the file, the Colab Notebook file we just created or we just copied from the repository.

We have to rename it. We have to remove that copy part from the file name. Let's rename it. Right click, rename, remove this copy off. Okay. Now it's fine. As the next step, we need to move that into the deepfake folder from the Colab Notebooks folder. Here now it's in the Colab Notebooks folder. Right click, move to, here go back and you can see the deepfake folder. Click on move. OK. Now back to my drive. We can safely delete this directory. Delete. Now we have the notebook inside the deepfake folder.

We also have the samples. You can see the sample source images and also the driving video. Now we can connect to the runtime and in order to do that we need to open this notebook. You can right click, open with Google Colaboratory, click on that and that will open our notebook. And here we need to connect to the runtime. Runtime can be considered as a virtual computer, a small virtual computer that Google is giving to us, an Ubuntu computer in which you can run your Python programs.

So in order to do that, at first we have to change the runtime type, then we need to click and connect to the runtime. So let's do that, runtime, change runtime type, change it to GPU, click on save, and here click Click on connect. You can see it's connecting to our virtual runtime, initializing the resources. You can see the RAM and the disk space that is allocated for us. And in order to check the details about our runtime, you can include a command.

So in order to include a command, you can click on code. And before that, if you want to include a heading, you can click on text wherever you want to insert. I want to insert just below this heading. You can click on text and runtime details, select, click on bold and click outside that and you will have the heading and here you can insert code. This is the command cat. You can see when we type cat it's suggesting to use a percentage so we have to insert a percentage.

For all the Linux commands we need to insert a percentage and for shell commands we need to insert an exclamation like this. So here we are inserting a percentage so %cat space /etc/lsb-release. So don't worry about this command we were just trying to print the details of our runtime. If you run this by clicking this icon, you can see this is the details of our virtual computer that Google allocated for us. We are running an Ubuntu Linux 18.04 LTS version and this free GPU or free runtime provided by Google is having a problem.

It will last only 12 hours. So, if you have a Google account which has already exhausted the GPU time, it will be refilled within some few days or if you want to have it refilled immediately, there is no other way rather than creating a new Google account and use it. But anyway, this GPU and its storage here, if you click on this folder, you can see we have a storage here, a sample data folder. If you go up by clicking on this icon, you can see this is a complete file system of our mini Ubuntu computer.

So whatever you have here will also be deleted whenever you exhaust your runtime. So in that case what we can do is we have to save our files inside a permanent storage which is our Google Drive. So this is our Google Drive. Whatever you save inside this Google Drive will be permanently saved. And in order to do that we need to connect our Google Drive with our runtime. And for that all you have to do is click on the mount drive icon and it will automatically mount your drive.

Here this is the mount drive icon. And before that let me clear all these Let's go to edit, clear all outputs and now we have only the commands, all the outputs have been removed. Let's now mount our Google Drive. Click on this icon and you can see a suggestion to run this cell. Click on run and it's asking me to go to this URL. Click on that. Select your Google account. Click on allow and here's a code. Click on this button to copy the code and paste it here.

Press enter and you can see the message that your Google Drive is currently mounted at content drive. So here we have the content folder and inside that we now have a new folder called drive and inside drive we have my drive and the deepfake folder is within the my drive. So whatever we have in our permanent Google Drive folder is now accessible from our virtual environment. That is our Colab notebook. We can access it here. So we completed mounting the Google Drive.

Now it's accessible from our Colab. We will proceed with the rest of the commands in our next session. So keep your Colab notebook running. See you in the next session. Bye bye.

## 11. Creating Deepfake Animation

1. Creating Deepfake Animation - Part 1
=======================================

See the code [here](./Resources/My%20Drive/deepfake/first-order-model-demo.ipynb)

Hello and welcome back. In our previous session we successfully uploaded our contents to google drive. Inside the deepfake folder we have the samples, we have the colab file and this is our colab file. Here we already mounted the google drive. You can see we already have the drive, the files inside the drive folder which is mounted at content drive and also we checked the runtime details, that is the details about the virtual machine. Our runtime is connected and also let's check the runtime type.

It's already GPU, so let's now proceed with the rest of the steps. The next step will be to clone the first order model GitHub repository into our Google Drive. If you clone into the runtime, it will be a temporary storage. When you close the browser or the runtime gets reset, everything in the runtime will be deleted. So we can clone into our Google Drive. In order to do that, at first we have to go inside our deepfake folder, we can use the cd command, place a percentage sign before the cd command, here just after runtime details we have to insert a text called go inside the deepfake folder of Google Drive.

And here's the code %cd/content. You can see it's getting autofilled /drive/mydrive. We have to place a backslash here just to escape the space or else system will think that the space is for another argument. So we are giving a backslash for escaping that, my drive, and inside my drive we have deepfake. So let's go inside that, run this cell, and you can see right now we are inside this directory, and here in this directory we have to clone the first order model repository.

Since we are using the demo notebook, it's already mentioned here, git clone, Then the GitHub link. Let's click Run Cell and you can see the cloning is happening. Once the cloning is complete, we should have a new folder inside our deepfake. Yes, we have that, the first order model. You can see this was our GitHub repository of first order model. You can see all those files and folders here also. If you go inside, let me change to list view and here you can see config data modules like that.

Here also config data modules. So it's an exact copy of what we have here. And let's now proceed with the next step which will be to go inside the first order model folder. Add a text. Go inside the FirstOrderModel folder. I will share this notebook along with the code folder. The complete code folder. You can download it and use it. That's why I'm including comments here and there so that you can understand it later when you look at the notebook. Now it's fine.

Let's run this. And now we are inside the FirstOrderModel. Since we were already inside the deepfake we can easily run this command and in order to check in which directory you are currently in you can issue a command called pwd or present working directory. Let me include that also. Check current directory and the command will be %pwd. If you run it you can see the present directory we are currently in. Now as the next step, we have to clone the face alignment library from this URL.

So let's do that at first. Here insert text clone face alignment library, select bold and here's the code just like how we did here, exclamation, git clone, then the URL. If you go inside this GitHub and scroll down, you can see we have the, yes, this is the command that we have to use. Copy, put an exclamation sign, then paste the rest of the command, Ctrl V and run it. It's cloning the face alignment repository. If you go inside deepfake, first order model, you can see the face alignment cloned here.

Now, the next step, which will be to go inside the face alignment and then install the requirements of face alignment. So, let's go inside the face alignment. Here, text. Go inside face alignment. The code will be to %cd face alignment. Run it. And now we are inside the deepfake first order model face alignment folder. Now once again add a text. Install the requirements for face alignment. And here's the code. pip install -r requirements.txt. So the command should start with an exclamation, exclamation, pip install -r requirements.txt, you can see there is a file called requirements.txt inside the face alignment, click on run and you can see it's checking if all the requirements are satisfied, you can see almost everything is already installed.

And now in the next step, we can go ahead with installing the face alignment library itself. The command is !python. We are running the setup.py file inside the face alignment. So the complete command will be !python setup.py install. So here the text will be install face alignment library. Select and now the command will be exclamation Python setup.py install. Here we are going to run this setup.py file. Click on run. Here you can see it's getting installed.

Finish processing dependencies for face alignment. Okay, the installation is complete. Now let's proceed with the next step which will be to move our samples. The samples we uploaded into the first order model folder and then we will check if the copying was successful. Let's at first copy the samples into first order model. Here go to Google Drive, My Drive, inside deepfake we have the samples. Right click move to select first order model and click on move and now go inside the first order model and you can see the samples there.

So in order to verify it we have to go inside the first order model folder. Check the current directory. We already had the command before. It's %pwd. Run it and you can see we are now inside the face alignment folder. Or we have to go back to this folder and for that go one directory to the back and here's the code %cd space dot dot. If you are familiar with Linux commands you already know what this command is. When running this command we will be going back to the previous directory.

Now our directory that we are currently in is first order model and here we are running an We have an ls command which means list the contents of directory and we can find the samples. Let's run that text list contents of directory and code percentage ls run and here we have the samples.

2. Creating Deepfake Animation - Part 2
=======================================

See the code [here](./Resources/My%20Drive/deepfake/first-order-model-demo.ipynb)

Now let's move on to the next step in which we need to crop the driving video. We have the driving video you can see here inside first-order model. Here inside first-order model, inside the samples, we have the driving video. Before we pass this into the model for training, we need to crop this driving video to match the input layer of the neural network. So we have to crop that. We are not doing it manually. We have a code. We have a program called crop-video.py.

We just have to pass our driving video as input to that Python program and it will automatically do the cropping. Let's at first run the crop-video.py and that is located inside the first order model. Here you can see crop-video.py. And while running this Python program we are not actually cropping the video we are just generating an ffmpeg command to crop the video. In the next step we have to execute that. So let's have the heading like generate the command to do the crop.

Here text generate the command to do the crop. And now let's have the code. The code will be Python, space, crop video.py, put two hyphens, input, then the path of our driving video.mp4, exclamation Python, space, crop, hyphen video.py, then space, two hyphens, input, space, then our driving video is located inside the samples folder. So we have to give the path samples /driving_video_. Here inside the samples, driving_video_sample1.mp4, sample1.mp4. That's all.

We don't want this slash in the front. Just samples driving video sample1.mp4 is enough. And run it. It will be installing all the dependencies that it requires for generating the driving video crop. So it will take some 5 to 10 minutes to complete this process. You can see the execution is now complete. Here we have the command. Let's select everything. Right click copy. And let's proceed with the next command which is to run the command we just copied. Don't forget to add an exclamation sign before the command that we are going to run.

So let's have the command. Run the ffmpeg command to do the crop. Let's have the text. Run the ffmpeg command to do the cropping. Code will be at first you have to put an exclamation and then paste. Control V. We have the command. Click on run. Here our driving video sample 1.mp4 will be cropped to a dimension that is compatible with the first layer of our convolutional neural network and now you can see if you go inside deepfake first order model you can see a file called crop.mp4 which is a cropped version of our sample.

The original file was around 10.86 MB and if you go to the cropped file, the file cropped.mp4, you can see it's only 1.75 MB, so it's reduced to the size of 1 by 5th of the actual video. Let's now proceed with the next command which is to download the frozen inference graph which is actually the pre-trained file that we are going to use for our model. So they have already pre-trained a deep learning model for doing this face animation. We are going to use that learning so that we are utilizing whatever the model has already learned from the previous training And use it as the initial weight for our model.

Here we are doing the same we are copying the frozen inference graph which is the trained model from the Google Drive link. This is the Google Drive link. Here if you scroll down we can see the Google Drive link. Click on that and it will take to the first order motion Google Drive. And the owner of the files inside this Google Drive you can see it's Aliaksandr Siarohin. And here these are the sample files. We have already copied some sample files and placed inside our first-order model samples folder.

You can see we already have those samples. Since we already have those sample files, we just have to create a copy of only the frozen inference graph. You can see this is the file vox-adv-cpk.pth.tar. So this is the file. We want to copy it. It's around 716 MB in size. It's owned by Aliaksandr Siarohin. So we need to copy it from his Google Drive into our drive. So right click on that. Select make a copy and it's creating a copy of this file. It's around 716 MB.

It's a tar file. We are not going to extract this tar file. We can use the tar file as it is. The copying is complete. Now if you go to the Google Drive, our Google Drive and My Drive, you can see the copy of this file. The current owner will be yourself. So you can execute it. We have created a copy of the file. Now we have to rename it. Just remove the copy of here. Right click. Rename. OK. And now we need to move that into the Samples folder. Let's go. Right click.

Move to Deepfake. First order model. Here. Samples. Move here. And that has been moved to the Samples folder. And if you go inside deepfake, first order model, we have to move one more file, which is our crop.mp4, we just generated, we have to move that, that's inside the first order model, crop.mp4, right click, move to, scroll down and select samples folder, move here, and if you go inside the samples folder, you can see the samples, along with that, We have the cropped driving video and also we have the pre-trained frozen inference graph we just downloaded you can see 716 MB in size and now we are all set to start the animation.

3. Creating Deepfake Animation - Part 3
=======================================

See the code [here](./Resources/My%20Drive/deepfake/first-order-model-demo.ipynb)

We are going to generate the animated video based on our driving video, the movements inside our driving video, which will be transferred to whatever the source image that we are giving. So let's have the command. You don't have to type it. You can just copy the command from this GitHub URL. If you go inside the github you can just copy this command and make the changes accordingly. You can copy everything, copy and let's have a text here. Run the animation using command from the github repo bold and here is a command.

Since it's a Python command you can see it's a Python command we are running the Python command using an exclamation so exclamation then paste the command let's check the command demo dot py okay we have demo dot py space config hyphen hyphen config if you go inside the config you can see the data set name that is currently matching what all we downloaded. You can see we have vox-adv-cpk. We have to give the matching configuration file here which is vox.

It's auto-completed, vox.advanced, the second one, enter, space, hyphen, hyphen, driving video space, the path to driving video which will be inside the samples folder. So samples/crop.mp4 which is our driving video. Then we need to give the source image here the path to source image that's also inside the samples folder. Let's give the source image at first the image name is 02.png so that this image, this face will be animated based on the movements I have inside the driving video.

So our source image name is 02.png, okay, now the checkpoint path, so this is the path to our tar file, we just copied, so that's also inside samples, samples slash vox-adv-cpk.pth.tar, okay, that's a file, and leave the rest as it is, so let's review once again the command, Python space demo.py config which we have to provide the config file. Inside the config directory we have vox-adv-256.yaml. For the next parameter is the driving video. We have it inside samples crop.mp4.

So make sure you are inside this directory. You can execute a pwd and see if we are inside the first order model directory. Then only this path will be valid. And the next parameter is source image. Our source image is this one. 02.png. That's also inside the samples folder. And the checkpoint. That file is also inside the samples folder. This is the file. That's all. Let's now go ahead and run this. Click on run. It will take few minutes to do the animation. There are few warnings that it cannot read the last frame of the file.

So don't worry. It's okay. It's just a warning. May take few minutes. You can see it's indicating the progress here. It's now complete. You can see it's 100% so it's complete. Now let's see if we have the file. Go inside the first order model. Here if you refresh. Click on this icon to refresh. You can see a file called result.mp4. Click on download. Let me save this file. Here, this is our file. If you run it, you can see this is our animation based on whatever the driving video we gave.

You can see this MP4 file is just video only. We don't have the audio. We will be giving the audio. We will be mixing the audio in our next session. The audio will be the audio of the driving video sample. If you open it. So this is the audio actually. Let me open this with another media player which is Windows Media Player. Let me pause this and also I will open the video that we just have. Let's run this. Once it's reach 3, you can see it's really cool. Deepfakes leverage powerful techniques from machine learning and artificial intelligence.

We just completed the video for 02.png. Let's have it for 03.png. You can use all these images. So at first let me go to the downloads folder. Cut this file and go inside our code folder. Inside the samples, let me have a new folder called results and let me paste the result here and rename it to result_02. Okay, now let's have the next one. We can have it for the source image 03.png. Click on run and once the running is complete our result.mp4 will be overwritten with the new result for.

The new sample image that we gave or if you want to do it later you have to repeat all these commands because this runtime will be reset and you have to repeat all these commands if you plan to do it later if you do it right now you can do it you can get the results immediately. Give me few minutes. Let me come back after that. I have generated 1, 2, 3, 4, 5, 6, 7, 8 of them. You can see I named it in such a way that for example for GOT06, I have a result here.

GOT06. You can see I was changing the name of the samples here. Changing it one by one. I generated all those files and have them saved in the result. In our next session, we will try to add the sound, the audio to all these files, we now have only videos. Now we have completed using the Google Colab. Let's go to the Google Colab and Runtime. Go to Manage Sessions. Make sure you copied all those results files and everything that you want. Click on Terminate. So the current session is now terminated. Even though Colab is free, Google will be limiting the time. So we need to preserve our GPU time with our Google Colab. Whenever you are not using the GPU, go to Runtime, change the Runtime to None and save so that GPU time will not be used. Or else what happens is that we'll be in a situation where Google will be blocking our Colab GPU access. You can access Colab using a CPU. Colab will be available but the GPU will not be available.

Whenever you try to change your runtime to GPU, you will be getting a message like this. So make sure you are preserving your GPU time just like how I explained before. Wait for some two or three days to reset your GPU Quota. And if you are not in a situation to wait for these much days to complete your project, you can always create another Google account. You will be allocated another set of GPU Quota. But you have to repeat all those steps like uploading the files, doing all these steps once again because we have a fresh Google account.

In the next session we will be adding the audio to our video files the result files we just generated. So see you soon in the next session have a great time bye bye.

## 12. Adding Audio to Video

1. Adding Audio to Video
========================

See the code [here](./Resources/My%20Drive/deepfake/first-order-model-demo.ipynb)

![107.png](./images/107.png)
![108.png](./images/108.png)
![109.png](./images/109.png)
![110.png](./images/110.png)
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

Hello and welcome back. In our previous session we have generated the video files. You can see we generated all these result files using our driving video and also the source image. And the problem is that these files, these videos does not have the sound or the audio in it. So we have to mix our actual audio with these video files. So that's what we are going to do in this session. We will be adding the audio to the generated video. In order to do that we can use any of the simple video editing software available online.

If you search for a video editor you can download many freewares but this one I prefer because it's open source and that source is already verified. So we don't have to worry about those adwares and all. You can use your own favorite video editing software. I am just downloading this one. Click on the link and it will take you to the page. Here you can click on download. In the downloads page I am going to download it for Windows. 64 bit Windows. My computer is having a 64 bit Windows 10 operating system so I am going to download it.

Download. I am going to download it into Code Tools. Click on save. It's around 131 MB in size. It may take a while to download. The download is now complete. Let's go to the folder and run it. Double click and run it. Go ahead with the installation just like you install any other Windows programs. Click next, next, next and install. The installation is now complete. Click on finish. Now let's open the video editing software. Here's a window. It already opened.

As the first step we have to import the original video so that we can separate the sound, the audio from it. So let's go ahead and import the original video. Let me open the video editing software. Here we have you can see an icon like this here. Click on that and it will import files. Let's go to Code, Images, Samples and we have the driving video sample one. Open and here we have the driving video. We can just drag and drop it here. If you play it, you can see it's a video file with the audio.

Let's right click and select Separate Audio. Select Single Clip, All Channels so that it will get the left and right channels of the audio. Click on that and you can see we have the audio now separated and in the next step we have to remove the video because we just want the sound, the audio of this file so that we can merge it with our results which does not have the audio. Click and select. Make sure this red outer selection is there. Right click and remove clip.

You can see the video clip has been removed. Now once again play this and you can see we now have only the audio. Okay, let's keep this. Now let's go ahead and import our results, any one of the results. Let me have the second one. You can drag and place it here. Make sure you are dragging it to the leftmost side so that it will be aligned with the audio. You can see. Make sure you are aligning it perfectly. Just drag it to the leftmost side. If you run it, you can see our video is now having the audio attached to it.

Let's now export this. You go to File, Export Project as Video, Export Video and we have to select the folder path. We are going to save it to our samples folder itself. In the samples results we are going to save it and the file name we can give it like this is the result underscore 02 dot mp4 let's give the name like result underscore 02 underscore with audio let's name it like that just for the sake of it I am naming it whatever the name you want you can give it let's export video you can see it's exporting let's wait till the exporting is The Exporting is complete.

Click on run. Now let's go to the folder and see in code, images, samples, result. We have result 02 with audio. You can see the audio and video is now merged together into a single video file. And now let's go ahead and do the same for other files also. Give me a few moments. Welcome back. I have completed the rest of the files also. So you can see 3. You can see the audio is playing. You can see I have included all the files that is inside the code folder.

I will upload it to my Google Drive and I will provide you with the link. You can download all these files from the Google Drive. So see you soon in the next session where we will be concluding our course. Have a great time. Bye bye.

## 13. Course Conclusion

1. Course Conclusion
====================

Hello and welcome back. This is the concluding session of our course. In our previous session we combined audio with video files and generated all those files. To make things interesting I have created a carousel video. You can see. Deepfakes are synthetic media in which a person in an existing image or video is replaced with someone else likeness. While the act of faking content is not new, deepfakes leverage powerful techniques from machine learning and artificial intelligence to manipulate or generate visual and audio contents with high potential to deceive.

Just for demonstration, I did that. We now have all those files with the audio also. And just like I mentioned in our first session, deepfake is a very powerful technology. It can even bring dead people back to life. You can see, we can make them speak, we can make them sing. So make sure you are using this technology very responsibly without interfering in others' privacy or using their video and images to defame them. Those are criminal offenses which can make you legally liable.

So make sure you are not using the deepfake technology for those kinds of illegal purposes. You have to use it responsibly. Make sure you are using the content of this course also for research purpose and also not to do any defaming of other people. So that's all. All the files, the videos, the images, the samples, everything I have uploaded to my Google Drive. I will share the link in the final session of this course. You can scroll down and see in the final session you will have the link to download all these contents.

So that's all. See you soon with another interesting course. Have a great time. Bye bye.

