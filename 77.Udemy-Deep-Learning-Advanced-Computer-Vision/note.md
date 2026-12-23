## 1. Welcome

1. Introduction
===============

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

Hello and welcome to advanced convolutional neural networks deep learning in Python part 9 this is one of the most exciting courses I've done and it really shows how fast and how far deep learning has come. Over the years when I first started my deep learning series I'd never consider that I'd make two courses on convolutional nets but I think what you'll find is that this course is so entirely different from the previous one. You'll be impressed at just how much material we have to cover and as massive as this course is I still have more ideas that I want to add as updates in the future.

So let me give you a quick rundown of what this course is all about. First we're going to bridge the gap between the basic CNN architecture you already know and love to modern novel architecture such as VGG, ResNet and Inception which as you might have guessed is named after the movie. We're going to apply these to images of blood cells and create a system that is a better medical expert than either you or I. That's a pretty neat idea if you think about it that the doctors of the future are not humans but robots.

Second one of the major themes of this course is that we're moving away from the CNN itself to systems involving CNN's. So what do I mean by that. Well a CNN does one basic thing image classification in this course you'll see how we can turn a CNN into an object detection system that not only classifies images but can locate each object in an image and predict its label. You can imagine that such a task is a basic prerequisite for self-driving vehicles.

We'll be looking at a state of the art algorithm called SSD another very popular computer vision task that makes use of CNN'S is called neural style transfer. This is where you take one image called the content image and another image called the style image and you combine these to make an entirely new image that is as if you hired a painter to paint the content of the first image with the style of the other unlike a human painter. This can be done in a matter of seconds.

I hope you're excited to learn about these advanced applications of CNN's. I'll see you in class.

2. Outline and Perspective
==========================

![18.png](./images/18.png)
![19.png](./images/19.png)
![20.png](./images/20.png)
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
![34.png](./images/34.png)
![35.png](./images/35.png)
![36.png](./images/36.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. So let's talk about this course and why it's different from the first convolutional neural networks which was deep learning in Python part 3 in the previous course you were introduced to convolution. We had a whole section devoted to just convolution by itself looking at how it works. Looking at some ways to use it for some classical applications once we had a good grounding on convolution we added it to the neural network that of course gives us convolutional neural networks.

We saw that these could be used to build much more powerful image classifiers than regular feedforward nets because the filters found by back propagating through convolution lets us look for image features such as differently angled edges and different colors and textures. In short using convolution allows us to take advantage of the structure of images whereas feedforward net is more general. It assumes nothing about the data but that makes it less suited for images in particular.

The structure of a CNN is such that each layer finds progressively more and more complex features of the input. We looked at how to do both training and inference with CNN and we looked at how the same basic architecture of the LeNet has inspired newer architectures such as AlexNet and VGG. This course is way different because I'm already assuming you know what CNN is and how to build one and train one and use one for image classification. The first thing we're going to look at in this course is a direct follow up to what we did previously.

Now that we have an understanding of the basic CNN architecture What are some more complex architectures that don't follow the same pattern. What are some of the innovations that have been made in CNN architectures in the past few years. So in this course we'll be looking at VGG, ResNet and Inception these three are the foundation of pretty much every state of the art computer vision system these days. But this isn't just a course about building more and more CNN's.

That's just a tiny part of this whole course. The real reason we want to look at these concepts is because understanding them is the key to understanding more complex systems. So what's one huge problem with the state of the art CNN's. One comment I hear a lot is that neural networks take an extremely long time to train even if you use a GPU. That was the case even in my old courses with three and five layer of neural networks in this course will be looking at 50 layer neural nets.

Well luckily deep learning researchers these days are committed to openness. And so what is pretty cool about this industry is that we have an unprecedented connection between state of the art research and the average joe no such thing exists elsewhere. If you look at finance biology medicine physics pretty much any other field. They are very hard to get into and it's pretty much impossible for you to do something like say build the state of the art particle accelerator in your bedroom.

But deep learning is special. Researchers have done us a great service by sharing their state of the art code and pre-trained neural network weights. In other words there is pretty much zero training that needs to be done. What I'll show you in this course is something very cool that builds off this idea. This is called transfer learning. What we're going to do is take an existing pre-trained neural network do some fine tuning and make that state of the art neural network work for completely new problems.

So for example you could take a state of the art inception network and use it on a dataset that it's never seen before and it takes less time to train than in previous courses because we make use of transfer learning that is pretty amazing. One thing we didn't get into in the previous CNN course was what are some practical systems that involve CNN's. We touched on this in part eight, GANs and variational autoencoders we saw that CNN's can be used not only to classify images but to generate them too.

We created a small system of CNN's involving a discriminator and a generator that worked together synergistically to produce very real looking people that are not actually people. But that was all about unsupervised learning in this course. We're going back to supervised learning but looking at much bigger and much more complex systems that involve CNN's The first of these systems is object detection. We'll be looking at a state of the art algorithm called SSD.

SSD is a real milestone in object detection because it is both faster and more accurate than the previous State of the art. This is not just a nice computer science project but a prerequisite safety requirement to any self-driving vehicle you can imagine that if cars are going to be driving around safely they need to be able to recognize all the objects around it. And they need to do it fast another application of computer vision. One of the most popular is style transfer.

This is where you take one image which we call the content. Another image which we call a style and we combine them together. The final image has the content of one image but the style of another. It's as if you hired a painter to paint a skyline but to do it using the style of starry night you can imagine that this would take a real human painter some time. Whereas a neural network can do it within seconds and it looks great. So the main theme of this course is that in previous courses we looked at what goes inside the neural network specifically.

CNN's In this course we take one step outward. Now we are outside the neural network. We want to ask what can we do with the CNNs. What systems can contain neural networks and how can we use our knowledge about neural networks to make them better. Thanks for listening and I'll see you in the next lecture.

3. How to Succeed in this Course
================================

![37.png](./images/37.png)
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
![48.png](./images/48.png)
![49.png](./images/49.png)

Hey everyone and welcome back to this class this lecture is intended to help you succeed in this course and to provide a useful set of guidelines in order to optimize your learning experience. I've come up with these guidelines over years of teaching and I've found that students who follow these guidelines tend to succeed whereas for the students who have the most trouble it's usually because they are not following these guidelines. If you've seen this lecture before please feel free to skip it.

Also note that this is the summarized version of this lecture for the long version. Please check the appendix guideline number one. Make generous use of the Q&A. Typically you'll be answered within a few hours maybe even a few minutes. If I happen to be on the site and I get a notification remember that I want you to succeed. There is no excuse for being confused because anything you're confused about can easily be clarified on the Q&A. Sometimes I may ask you to do some investigation on your own but this is only because I am confident in your ability to connect the dots and determine how this helps you arrive at the correct answer.

This type of thing leads to the strongest insights and it's something you won't forget which is what would happen if I just told you the answer and you didn't have to work for it. Guideline Number two make sure you meet the prerequisites to this course. These are listed in the course description which is free to view before signing up for any course on this site. So hopefully you've identified them. If you don't meet the prerequisites then a lot of the concepts in this course are just not going to make any sense.

While we do have some review there has to be a limit. We can't do a review of the review and then if someone else has a review of the review of the review and so on you can see how this just gets out of hand really quickly and then becomes irrelevant for a lot of students. If you need a review of the review there's probably a lot for you to catch up on anyway so if you need extra resources please note that I've already provided them in many places. Just ask using the Q&A guideline number 3:

implement everything we learn the coding lectures are designed to help those who prefer that approach. However that may not be the right approach for you. I've recommended several possible approaches in the lecture called how to code by yourself which you can find in the appendix. Implementation is the real test of whether or not you understand this material and it is also what makes up the practice activities for this course.

## 2. Review

1. Review of CNNs
=================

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

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture, We're going to do a quick review of CNN'S just in case you need to get up to speed. What I would assume in this lecture is this. Number one you already know how to write a feedforward neural network using some library. Number two you already know generally how a neural network works how to train it on data what data looks like. Or in other words what format it takes and how to make predictions.

And number three you already know about convolution we are definitely not going to go over convolution from scratch in this course because we already did that in the last course. So if you find anything in this review confusing or you need more review remember that this is just a review, because the rest of the course isn't just dependent on you knowing this stuff but also having experience with it. So just as an example since I know you guys love examples you can't walk into a quantum mechanics class and ask them to teach you Newton's laws and even if they were nice enough to review Newton's laws that still wouldn't be enough for you to learn quantum mechanics.

You're not going to learn Newton's laws this afternoon and then start learning quantum mechanics tonight. This stuff takes time. And it's the experience that matters. That means using your brain to think and ponder about the subject and doing the exercises and so on. So let's start this by doing a quick review of convolution. This is a picture of convolution. The big square is the image and the small shaded square is the filter the filter is a weight matrix or tensor where the weights are learned by back propagation.

This is a common mistake with students by the way. They assume that we design the filter somehow to be edge detectors or something. But of course this is deep learning and the programmer never designs any of the weights. Everything is learned by back propagation. There can also be thousands of filters in a neural network so there's no way you could design them all yourself in a scalable way even if you wanted to. So what does this doing. Well the filter essentially slides over every possible position on the image and each time it does that the overlapping parts get multiplied element wise and added together that's all there is to convolution multiplication and addition.

Now Conceptually we know that this is sort of the equivalent of a matrix dot product and we know that a dot product is conceptually like a distance measuring technique or in other words it measures correlations. So if the filter is very correlated with this piece of the image then it's going to output a very large number. If the filter is very different from this piece of the image then it's going to output a very small number in actuality what we call convolution in deep learning is actually more correctly known as cross-correlation.

So for some people this is a really helpful analogy because convolution can seem like a weird exotic concept but really what you're doing is just going over every part of the image and saying hey how correlated are you to this filter. That's pretty much it. Once you know about basic 2D convolution we can start to talk about convolution over images that have depth. We know that color images are usually represented with the RGB color channels. So an image is represented as a 3-D matrix: height by width by color, but you also have to be careful about what library you're using.

For example if you're using Theano then the color channel comes first, so it'd be color by height by width. In this course we'll be using Keras, which does have a Theano backend, But we'll be using the TensorFlow ordering convention where color comes last so how do we do convolution when we have a 3-D tensor as input Well it's still a 2D convolution. We still slide the filter across the image just that the filter also now has three color channels so you can think of it as a small box instead of a small square.

But the operation is the same. We slide the filter over every part of the image. Multiply everything in the 3D box element wise and add them all together and we get the output. The weird thing about this though is that the output is a 2D image. And that's because we still have one more piece to add so to speak in more general terms. Images are not just height by width by color but height by width by feature maps we can think of the color channels as the initial feature maps but deeper into the CNN they no longer represent different colors but different features.

So a full CNN filter is actually four dimensional. We can say it's C-One by height by width by C-2. Again what order these dimensions are in are dependent on what library you're using. But at least in these theory lectures I'm going to use the convention that C-One represents the input feature maps. So it goes in the front and C2 represents the output feature maps. So goes at the end. The key part is that the input image is of size height by width by C1 and the output image is of size height by width by C2. So images in a CNN are always 3D where the third dimension is.

feature maps or color. Now that we've talked about convolution What does a full convolutional neural network look like? The standard architecture, inspired by the original LeNet, is basically a series of convolutions followed by a series of fully connected layers or dense layers. We also add pooling which can be of the max variety or the average variety to downsample the image after certain convolutions. So a standard architecture would be like this: conv, max pool, conv, max pool, flatten, dense and then a final dense with softmax.

One of the general patterns we have in a CNN is that after each convolution the image generally gets smaller but the number of feature maps increases so we shrink the spatial dimension but we increase the feature dimension conceptually you can think of this as the neural network learning to represent more abstract features of the original image. This is going to be a really important concept in this course. So it's worth exploring more. One of the main successes of CNN is their interpretability.

Researchers have shown us a pretty intuitive result. Each layer of the CNN learns more and more complex features of the input at the beginning. We just have these basic edges but by the time we get to the end we're looking at macro objects like facial features and so on. This makes sense because every time you pool or do a convolution with a stride of greater than one you shrink the image but the filters generally stay the same size. So the filter is effectively covering a larger part of the original image after each step allowing it to find bigger and more complex features.

We'll see this theme repeated throughout the course in this course. The main library we're going to be using is Keras. The big question some of you might have is why in the past we've always used lower level libraries like Theano and TensorFlow. Well it has to do with levels of abstraction. As an extreme example that's why we are not writing code in assembly or C that's way too low level for us given that we're interested in a much higher level concept actually as a side note many people actually do write machine learning algorithms in C.

It would just be prohibitively painful for us because there would be too many irrelevant details. So the next level up might be Python and then NumPy and then Theano and TensorFlow. And if you recall we actually did write neural networks in NumPy. But there is a level where that gets too cumbersome in the study of CNN's We wrote convolution and we wrote CNNs in Theano and TensorFlow because it taught us to pay attention to how they worked. But at this stage we already know how they work.

And that's no longer what we're interested in. Now what we want to know is how to use them within larger systems. And so we take the abstraction up one level again to Keras. The goal is to be writing in the ballpark of hundreds of lines of code per exercise in this course. If we were to use TensorFlow or Theano we'd be getting into the thousands, whereas in previous courses if we had used Keras we'd be in the tens or even less. So the idea is to always try to stick to hundreds of lines of code.

Basically what this means is this. Number one we no longer need to write our own layers. Number two we no longer need to write down the gradient descent update rules like we did in Theano, although they already come built in with TensorFlow. And number three we no longer need to write the training loop for batching the dataset. This is both very long and repetitive. So with Keras all that stuff is written for us you can imagine if you're trying to learn how CNNs work and the solution is just a function call to make a CNN you're not really learning anything at all.

So that's why we avoided Keras in the past. But now it's the perfect abstraction. If you don't know Keras, it's extremely simple to learn, so you'll at least be able to pick it up in the next example where I walk you through the code. But there are a few more files in the repo you can look at to get a better feel for how it works.

2. Where to get the code and data
=================================

![75.png](./images/75.png)
![76.png](./images/76.png)
![77.png](./images/77.png)
![78.png](./images/78.png)
![79.png](./images/79.png)
![80.png](./images/80.png)
![81.png](./images/81.png)
![82.png](./images/82.png)
![83.png](./images/83.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to discuss where to get the code for this course. So as usual the code in this course can be downloaded from my GitHub page, github dot com slash lazyprogrammer slash machine_learning_examples. In order to get that code please don't try to copy and paste it from the web page itself. Use Git instead. I've seen students do this in the past and it frequently causes errors.

So just use the command git clone and then my GitHub URL. The relevant folder for this course is cnn_class2. Also, I would recommend not forking the repo as this makes it harder to get updates and I'm updating the repo pretty much constantly so you don't want to be stuck with an old version. Furthermore if you already taken one of my classes and you already have this repo just type in git pull and you automatically have the code. For the data in this course,

You'll be introduced to it as we go along. In each section of the course we'll generally be looking at a different dataset will show where to get the data in two places both in the lecture and in the code. So you don't have to type in any URLs by hand. Note that in the case where we won't require large datasets but rather just a few images those will be included in the repo itself. One request. I've been getting a lot lately is that students have asked me to give them starter templates for coding exercises so I just wanted to let you know that I've been listening and several exercises in this course include starter code.

So now you have absolutely no excuse for not coding. If you aren't coding then you are not taking this course. This course is not designed for couch potatoes. In some cases the code will be so new that you'll have never seen any of it before. So in that case it won't make sense to give you starter code but what I'll do is walk you through the code as is point out the interesting parts and then give you some exercises like modifying and extending it.

3. Fashion MNIST
================

![84.png](./images/84.png)
![85.png](./images/85.png)
![86.png](./images/86.png)
![87.png](./images/87.png)
![88.png](./images/88.png)
![89.png](./images/89.png)
![90.png](./images/90.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to talk about the dataset we're going to use for the next example called Fashion MNIST. I thought this was interesting because we had always used MNIST in the past and it's sort of now the basic sanity check for whether or not your algorithm works. But it's so common that people think we've essentially over fitted to it and given the progression of our algorithms we need a new standard.

Basically the motivation is that MNIST is too easy and an algorithm working on MNIST no longer suggests that it's going to work on today's problems. So Fashion MNIST attempts to be the new benchmark. So what is Fashion MNIST? Well it's a set of images, about the same number of samples as regular MNIST, and exactly the same dimensions 28 by 28 images in greyscale. Just like MNIST, there are 10 classes, but these are things people can wear such as t shirt dress sneaker and so on. To get Fashion MNIST,

I'd recommend just googling it which should take you directly to the Kaggle page where you can download the dataset as usual. Note that you have to log into Kaggle and accept the terms of agreement before you can download anything for this dataset. We're going to place the files in large_files slash fashion MNIST and we're going to be using the file train.csv as usual. Note that you could theoretically also use the ubyte files which are convenient because they are smaller in size but the data structure is more complex than a CSV, so the code to load it in is also more complex.

So we won't do that. We'll just use the CSV, since then we can use Pandas to load in the data with just one line as usual. So as an exercise I want you to write the code from the next code lecture but without looking at it first. If you've written any deep learning code in the past this should be really easy. Even if you've never used Keras before. As usual we're going to follow these same three steps. And by the way sometimes people aren't familiar with these steps.

Sometimes there's a fundamental misunderstanding about what we're trying to do in machine learning. So if any of these three steps confuse you please use the discussion board or the Q&A. We simply cannot move on. If you do not understand these three basic things. The reason is most machine learning scripts we write will consist of just these three steps. So if this confuses you then most other scripts are also going to confuse you. So step number one is to load in the data.

Step Number 2 is to build a CNN. Remember that this is just a few lines in Keras. Step number three is to fit the model to the data and plot the loss and accuracy. Remember you can always check the Keras example from ANN class 2 if you don't remember how the basic syntax of Keras works. Good luck.

4. Review of CNNs in Code
=========================

![91.png](./images/91.png)
![92.png](./images/92.png)
![93.png](./images/93.png)
![94.png](./images/94.png)

See the code [here](./machine_learning_examples/cnn_class2/fashion.py)
See the code [here](./machine_learning_examples/cnn_class2/fashion2.py)

Hey everyone and welcome back to this class at advanced convolutional neural networks. In this lecture we are going to look at the code for how to implement a CNN in Keras and use it on the Fashion MNIST data. What you're going to see is really how easy this is in Keras, pretty much just a matter of reading the Keras documentation for a few minutes. So our strategy is as usual load in the data create a neural network which you'll see is basically just a matter of declaring a list of the layers you want train the network which is just one line and then plot the costs and other metrics.

But of course this is easy because this is review. If you're having trouble understanding anything you see here then you'll probably want to take a second look at what you are supposed to know before starting this course since that will better prepare you for the rest. So we are looking at the file fashion.py in the course repo. At the top we have some Keras imports just the model type we want which is sequential and then all the types of layers need.

We've studied all of these layers in the past so you have a very good idea of what they're doing and why we're using them at the top. We have a function called y2indicator. This is because Keras targets can't be a list of indexes. They have to be one-hot encoded. Keras also has a function that is called to_categorical, But I decided just to keep my own since I already had it next. As promised we loaded in the data. This is the same format as MNIST on Kaggle.

So you could essentially copy any code from a previous course that loaded in the same data. Keras is going to do a train validation split for us. But I'm also shuffling the data here just in case. Remember that we want the data to be in the shape of N by height by width by color. So we reshape it to minus one, 28, 28, 1. Since the images are 28 by 28 and they are grayscale we also like our image pixels to be normalized so we divide everything by 255 and just like the original MNIST dataset the labels are in the first column.

So X is everything from column 1 and onward. And Y is everything in column 0. Next we get K which is the number of classes and on the next line we turn Y into an indicator matrix so that we can use it in Keras. In the next section of the code. We create the model. We start by initializing a sequential object and then we call the add function for every layer we want to add. So here I am using a pattern you're going to see a lot in this course. Conv, batch norm,

max pool. We do that twice and each time the image gets shrunk down but the number of feature maps increases. So here it's 32 and then 64. Next we flatten the data so that we can do a couple dense layers. So we have a dense activation dropout and then a final dense with softmax. Pretty standard CNN. Next we compile the model. We're going to tell it we want to use the categorical cross entropy since we're doing classification and we want to use the Adam optimizer and we want the accuracy to be returned in the history next we call the fit function.

Notice that is just one line but this actually does a lot of stuff. First it automatically splits up the data so we don't need to do that. It applies the optimizer and prints out the progress and saves it. So we also don't need to do that. This is usually a big chunk of code for us. Lastly we plot the loss and accuracy. Notice how we get both the train loss and validation loss as well as the train accuracy and validation accuracy for free. So let's run this and see what we get.

So we get about 90 percent validation which is pretty great considering this basically took no effort. And so we just built a standard CNN with the usual architecture with just a few lines of code and we're already doing pretty well. And by the way just as an aside you can also check out fashion2.py, which is the exact same as fashion.py but it uses the Keras functional API. So if we scroll down to the relevant part that's where we make the model.

So with the functional API you build up your model by creating layers as usual but instead of adding them one by one to the sequential model you instead pass a data graph node through each layer. So this is called functional because each layer is actually callable meaning you can put parentheses after it and call it like a function. It takes as input a data graph node and returns an output graph node. When you're done passing it through all the layers you create a model instance and then you just tell it what are the inputs and what are the outputs of your model.

Note that it's pretty usual just to name everything x in Keras and we'll be using the functional API pretty often throughout this course. So make sure you're comfortable with this syntax.

## 3. VGG and Transfer Learning

1. VGG Section Intro
====================

![95.png](./images/95.png)
![96.png](./images/96.png)
![97.png](./images/97.png)
![98.png](./images/98.png)
![99.png](./images/99.png)
![100.png](./images/100.png)

Hey everyone welcome back to this class at advanced convolutional neural networks. Now that we've reviewed the basic structure of a convolutional neural network we are ready to take our first leap over to new knowledge. It may surprise you that this is not going to be very hard at all. In fact if you made it through the review section you'll be surprised at just how easy this will be. So in this section we're going to learn about a very popular model called VGG.

The name VGG stands for visual geometry group which is the research group that invented it. So just some history one of the main benchmarks in image classification is the ImageNet dataset. It's a dataset with millions of images and every year there is a competition to see what new models can outperform all the others. And so VGG came out and did extremely well in both Image localization and image classification. We'll explain image localization in more detail later.

But basically the task is to draw a bounding box around the object of interest in an image. So here's the neat thing about VGG. We know that the LeNet architecture is as follows. We have a convolution followed by pooling then another convolution followed by more pooling, then another convolution followed by more pooling and then a couple of dense layers. So the awesome thing about VGG is it's exactly the same except with different numbers of each component.

So the VGG architecture is as follows. And by the way there are multiple types of VGGs. So VGG 16 has 16 layers and VGG 19 has 19 layers. We'll be focusing on VGG 16, but the principles remain the same. So there is no loss of generality. So for VGG 16 we have two convolutions followed by pooling, two more convolutions followed by pooling, now three convolutions followed by pooling. Now repeat the three convolutions plus pooling two more times.

And then we have three fully connected layer's. So basically you could build this exact same thing with just the knowledge you have now the three unique components are convolution pooling and fully connected. All of which you know how to build. So there are no new components here. Just more of the existing components you already know how to build. So that's all well and good but as you can imagine if that was all I needed to teach you then this probably wouldn't be worth talking about in this course.

What's actually interesting about VGG is what we can do with it. So if you're unsure about why we'd want to look at VGG in-depth that's what we're going to discuss in the next lecture.

2. What's so special about VGG
==============================

![101.png](./images/101.png)
![102.png](./images/102.png)
![103.png](./images/103.png)
![104.png](./images/104.png)
![105.png](./images/105.png)
![106.png](./images/106.png)
![107.png](./images/107.png)
![108.png](./images/108.png)
![109.png](./images/109.png)
![110.png](./images/110.png)
![111.png](./images/111.png)
![112.png](./images/112.png)
![113.png](./images/113.png)
![114.png](./images/114.png)
![115.png](./images/115.png)

Hey everyone. Welcome back to this class advanced convolutional neural networks in the previous lecture I taught you about the architecture of VGG. Now you might be wondering, this is pretty much the same thing as the LeNet except you have more convolutions and more dense layers. So what's the point you might say I already know how to build that from your last course. You might say and of course that is true. So has the lazy programmer just conned you into learning about something you actually already learned.

Well of course the answer to that is no. You'll notice that in my course descriptions I always have this little blurb that the Course isn't just about how to use the models it's about how they work. Part of understanding how they work is first understanding the underlying theory and then building the model based on that theory and using it on data. So using the model is always the final and most trivial part. Except for VGG this is a little different.

Yes we know how to build it. And once we build it we know how to train it and use it to make predictions. That's just two lines of code: .fit and .predict. So in a trivial sense sure we already know how to use VGG. But do we really know how to use VGG? That's what we'll be discussing. But first what is a major pain point when it comes to this approach. Well you may have noticed that the bigger your neural network gets the longer it takes to train.

In the past we looked at models with maybe three to five layers sometimes that would take hours or days to train. And of course the more data you have that's going to multiply your time data itself is growing exponentially. In terms of development time or in other words the time you spend as a developer creating a system to perform some task waiting for a neural network to train makes a big impact. Is there a way we could maybe shorten overall development time.

Of course the answer to this is yes. Luckily we live in an age where the idea of open source is very popular. Researchers are much more open nowadays and it benefits everyone. So instead of having journal papers with barely any detail that make things impossible to reproduce we now have the exact opposite. Authors of journal papers often host their code on GitHub. The papers themselves are no longer hidden behind paywalls papers are usually first published on arXiv, which is totally free.

But most importantly developers often contribute pre-trained neural network weights for you to use in other words you don't have to train anything. You spend zero time training and not only that but you benefit from the author's expertise and intuition about finding hyperparameters and optimizing the training process. That's not to say you couldn't find better ways but you already know that the pretrained weights that have been found have been proven to work well in the past.

OK so other than the fact that you now don't have to spend any time training why are pre-trained weights good well you can imagine some scenarios where having pre-trained weights wouldn't work at all. For example suppose I'm using one of my favorite datasets some e-commerce data. So I have some input features like how much time the user spent on my site. Which products they looked at what Web site they came from. And so on well pre-trained weights wouldn't be feasible in this case because nobody's data looks like mine only I have data from my website.

So it's not possible for there to exist any pre-trained weights for this task which is to optimize my personal web site. However images are different. An image is an image no matter where it came from. As I always say images and text are very special types of data. Sometimes people call these unstructured data but I'm not a fan of this name because there is clearly structure in this data images are images no matter where they came from, text is text no matter where it comes from.

So for example if I take a picture with my iPhone it's going to have the same structure as a picture I take with my Android phone it's going to have the same structure as a picture you take with your digital camera or a tree or a bush is going to be a green object no matter what device you used to take the image. We have the same generality with text. The structure of the English language is the same whether it's on Wikipedia or WikiLeaks. English is English.

Nobody invents their own kind of English. Well actually sometimes they do in which case a pre-trained model wouldn't work on that sort of weird English. So what does this mean in terms of actual code. One of the easiest Python libraries to use when it comes to pre-trained models is Keras. Keras makes it super duper easy for you to download and use these models. Luckily Keras supports both TensorFlow and Theano as its backend. So there's not much for you to do in terms of installation if you've already been taking my courses.

In fact we've already covered how to use Keras in a previous course. If you haven't seen Keras yet I wouldn't worry too much because it is so easy to use. You can probably pick it up in a few minutes. So here's some code for using VGG in Keras. Just look at how simple this is, as many lines of code as scikit-learn minus the training part because it's already been pre-built. One line to create the model one line to make predictions. What's cool is that Keras comes with a lot of other pre-built models too.

So on top of VGG you get other advanced models like ResNet and Inception which will be looking at later in this class. Now you might be thinking OK who cares. I could have done that myself. How is it possible to have an entire section in your course on advanced CNN's about this topic and of course I just told you that I don't make courses about how to use two lines of code because I know all of you can do that by yourselves. So if we're going to build something here what exactly is it that is the topic of the next lecture.

3. Transfer Learning
====================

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

Hey everyone welcome back to this class at advanced convolutional neural networks in the previous lecture I showed you that we're able to use state of the art pre-built neural networks for image classification tasks very easily because they are already a part of Keras. We saw that we were able to use any of these models with just two lines of code. This is possible because as we know all machine learning interfaces are the same. So what haven't I told you yet.

Well suppose I have a totally new dataset that only consists of pictures of cats and dogs. So I don't need the 1000 classes that VGG gives me. I know for sure that if VGG outputs airplane that the image is most definitely not an airplane because I don't have any airplanes in my dataset of cats and dogs. Or suppose I have images that belong to classes that VGG has never seen for example I want to classify between different types of exotic plants. Is there a way we can make use of VGG for these tasks? and the answer is of course yes.

We learned this concept way back in deep learning part one, but it's worth reviewing now. Recall that a very useful way of thinking about a neural network is that it's a combination of two pieces. The first piece is a feature transformer. The final piece is a simple linear model that works on those features. So for classification you could put a logistic regression on top of your feature transformer for regression. You could put a linear regression on top of your feature transformer.

And so the way to use VGG for new problems is to use all of VGG except for the last layer. That last layer is just a linear classifier designed to recognize whatever the 1000 classes of ImageNet are. So we can just throw that out. We want to make the assumption that the first part of VGG is a state of the art feature transformer. It's been trained on millions of images. After all sometimes people call this chopping off the head once we've removed the last layer of VGG we can put on our own linear classifier and train it on our dataset.

One ambiguity here is whether or not you should allow gradient descent to back propagate through the VGG weights. If you recall from unsupervised deep learning we call this fine tuning. So whether you want to do this or not is up to you it will probably lead to better results. The downside to this is that it will take longer since you're effectively having to train the entire neural network so supposing that you decide not to fine-tune the VGG weights, the major benefit of this approach is that training is going to be very fast.

You're basically only training a logistic regression model which takes only seconds but of course you're not just restricted to these options. Yet another approach might be to first train the logistic model only and then after that fine-tune some more; yet another approach might be to tack on a full multilayer neural network instead of just a logistic regression. There are many possible variations. One thing that might help you understand this process a bit better is thinking of your data as a CSV file.

We know that it's OK to store image data as a CSV. We've seen this in the past with the MNIST dataset. Practically speaking we know this doesn't scale but for simplicity's sake let's just assume it's fine. So all your images are now in the form of a CSV. So if you were to train say a neural network we can visualize this process as a CSV going into the neural network and predictions coming out. We know that in general a CSV of data is just a list of features.

So there's nothing stopping us then from converting our original CSV of features, which happens to be images, to a new CSV of different features. We call this feature transformation. And you've seen many examples of them in the past such as RBF kernels, SIFT and so on. well in this case it just so happens that a feature transformer is the VGG network. The key point being we trust that the VGG network will give us good features because it has produced state of the art results in the past and has been trained on millions of images.

Images are images no matter where they come from. So if they worked with random images on the Internet they'll probably work for my images too. So one way to think of this is suppose you had two separate scripts script number one it takes your original dataset which are the images and apply the VGG transformation and then saves that data to a new CSV. Script number two just runs logistic regression on that new CSV. You could even do that in scikit-learn if you wanted to. One major advantage of transfer learning is when you don't have that much data.

We always want to be mindful of our parameter to sample ratio. If you recall we discussed this way back in linear regression. Generally speaking we can think of our data as an N by D matrix. This means we have N samples and D input features. So for a linear model we'll have D parameters. For a more complicated model like a neural network we'll have many more, but the main idea is we don't want D to be too big with respect to N. we phrase this as we want our data matrix to be skinny rather than fat.

We want D much less than N. So when it comes to images, Suppose we just can't help but have a small number of samples Well this is not a problem because VGG has already been trained on millions of images. And on top of that by letting VGG do a feature transformation you're already reducing the dimensionality. So the benefits are twofold. Number one it's almost as if you've augmented your dataset with millions of images from ImageNet, and number two you reduce the number of parameters.

So there is less risk of overfitting. And so this is very helpful when you don't have large N. And one question you might have is why VGG? We know that deep learning progressed very quickly and that even just a few years in this field can be considered a long time. VGG came out in 2014. Since then other models with more layers and more novel architectures have come out. So why don't people just use those and the simple fact is VGG just seems to work better.

Nobody knows why. In other applications such as neural style transfer VGG works great while other networks don't. Of course when it comes to classification of everyday objects newer models have already proven that they can achieve better classification performance but that doesn't extend to other types of tasks. So for many applications you can expect to see VGG. That is part of the reason why VGG is so special. Not only is it great for transfer learning and classification.

It's been widely used for many other tasks and it performs better than superior classifiers when you try to apply it to new tasks of course because nobody really knows why it's this way. There's no reason someone can't do something like discover a better neural network next week. Deep learning is a rapidly growing field and new discoveries are being made all the time.

4. Relationship to Greedy Layer-Wise Pretraining
================================================

![133.png](./images/133.png)
![134.png](./images/134.png)
![135.png](./images/135.png)
![136.png](./images/136.png)
![137.png](./images/137.png)
![138.png](./images/138.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. Transfer learning might remind you of something we studied in the past. Greedy layer-wise pre-training. Recall how this works as follows. First we take a shallow autoencoder and then just train it to reproduce its input then we chop off the second half and use the first half as the first layer of our final neural network. Next in Step Two we do the same thing again but instead of trying to reproduce the original images we instead try to reproduce whatever transformation we got from the previous layer.

So after training the second autoencoder we again chop off the second half and append the first half to our final neural network. We keep doing this until we get a deep network which is actually just full of the first halves of many autoencoders. Finally when we decide to stop we simply add a logistic regression to the end. And this gives us our final neural network. Note that when it comes to training the logistic regression we again have a few options.

Like I mentioned in the previous lecture first we can choose to only train the logistic regression part and assume the features from the previous layers are optimal. Second we can choose to fine tune the entire neural network or we could even do number one followed by number two. So it's interesting to see past concepts appear again. It makes you realize how important it is to learn all aspects of deep learning most new deep learning stuff is closely related to old deep learning stuff.

Most new inventions are variations on a theme rather than something entirely new. A lot of beginners in deep learning don't really understand unsupervised learning or why it can be useful. But here is a great example.

5. Getting the data
===================

![139.png](./images/139.png)
![140.png](./images/140.png)
![141.png](./images/141.png)
![142.png](./images/142.png)
![143.png](./images/143.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to talk about where to get the data for the next few lectures and where to put it so that the code can read it properly. The dataset we'll be using is images of fruits. Our task of course will be to classify between different types of fruits to get the dataset you want to go to this Kaggle URL. If you don't want to type this manually, you can just search for Kaggle Fruits 360, or you can grab the raw from the code file.

in the course repo. Once you've downloaded the dataset you'll notice that it has a very particular structure inside the root folder. There's the train folder and the validation folder inside these folders there are folders for each class which in this case means which type of fruit. So if you go into the train folder for example you'll see Banana peach pear and so on. Inside these folders are the actual images. You'll notice that this is a pretty standard structure for datasets of images nowadays.

In fact Keras has functions to read from folders with this exact structure which is perfect for our uses as usual you'll want to put the root folder which I'm going to name fruits-360, into the folder large_files, which is adjacent to the class folder. All of our code is going to expect the data to be here. So if you don't put the data here the code is not going to work to give you a short description of the data. It's a set of fruits at various angles,

and hence the name Fruits 360. So the job of the CNN is going to be to classify between the types of fruits and recognize the fruit no matter what angle the image has been taken from you can see where some fruits this might be tricky as these are not very large images and many types of fruits look the same. For example a green lemon could be mistaken for a green avocado or a Kiwi.

6. Code pt 1
============

![144.png](./images/144.png)
![145.png](./images/145.png)
![146.png](./images/146.png)

See the code [here](./machine_learning_examples/cnn_class2/make_limited_datasets.py)

See the code [here](./machine_learning_examples/cnn_class2/use_pretrained_weights_vgg.py)


Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we are going to look at the code for doing transfer learning with VGG on the Fruits 360 dataset. The first thing we're going to do is limit the size of our dataset just so you can see it working to do this you want to run the script make_limited_datasets.py. What this is going to do is select a subset of the total number of fruits make some links to those folders and then we're going to run our script loading the data from the symlinked folder.

So to start we'll be looking at three fruits only. So I'm going to select raspberry banana and strawberry. Next we want to go to the main file for this lecture which is use_pretrained_weights_vgg.py. So at the top we have a list of paths to our data. You'll see multiple paths here because later in the course we're going to look at some different datasets. For now we'll be focusing on the fruits dataset. But you're free to jump ahead and try other datasets if you want and it involves nothing but commenting out the old dataset and uncommenting

the new dataset. Next we're going to use the glob function to grab all the images that match a string pattern. So recall that this reflects the structure of the dataset which we talked about earlier within the training and validation folders. You have a subfolder for each class and then within those you have the jpg files remember that JPEG files can have the extension .jpg or .jpeg. So we need to be able to capture both. Next we do the same thing to get all the actual folders.

This is so we can easily get the number of classes later in the script. Next we have some code to look at an image just for fun. We can use the built-in Keras image module to do this. We just call the load_img function and pass in a file name. We use np.random.choice to randomly select an image file name from our list of file names. Next we create our VGG model, which automatically loads the pre-trained weights. So let's talk about some of these arguments here.

Recall that with libraries like Theano and TensorFlow we need to specify the input shape of our data. Since the backend of course is either Theano or TensorFlow, we need to do the same thing here. Technically you can specify the image dimensions as none to allow for images of arbitrary sizes. But this requires us to use another special technique later on we'll discuss how to do this later in the course. The next argument we want to look at is the weight argument.

This allows us to specify which pre-trained weights we want to use. For us we're just going to default to ImageNet. You could even start from purely random weights if you wanted to. Finally the last argument here is include top which we're going to set to false. This is because as we discussed in the lectures we want everything except that the last layer of VGG, since we'll be training our own final linear classifier. Next we have some code to make it so that we do not train any of the weights we want to train the logistic model only.

This is very simple in Keras: you just set the trainable attribute to False on each layer. Next we use the Keras functional API to add more layers to the neural network to do this we just declare a Flatten layer, pass in VGG's output as input, and assign the return value which is the output of this Flatten layer to a variable called x. This is standard notation and is where you just call everything x. Next we pass X to a dense layer, of which there is only one,

Because this is logistic regression and we give it the softmax activation because that's what we use for multiclass classification we assign this to the output variable prediction. Note that you can also add more hidden layers if you want to. Next we create a new model instance and pass in the input and output. The input is just VGG's input and the output is the prediction variable. We just created. Now the next step is optional. But I think it's helpful to do in pretty much every script and that's to call the summary function.

This is going to print every layer of the neural network to the console. It's going to tell you its type size number of parameters and so on. Finally we call the compile function. This is where we pass in the loss function to use, which optimizer to use, and any metrics we want to calculate when we're doing gradient descent, in this case accuracy. Next we have some code that might look a little strange at first. The gen variable is an object which is an instance of ImageDataGenerator.

A generator is something in Python where basically you can loop over it but the object itself is not a generator. How we get a generator will be shown later When we create an instance of ImageDataGenerator we pass in a bunch of arguments that tell the generator the ways in which it's allowed to modify the data. We like to do this with images because it helps with the generalization. For example we know that if we flip a picture of a dog that should still be categorized as a dog we can't do something like this with e-commerce data.

For example I can't suddenly change your time visited on my website from 12 noon to 12 a.m. because that could have a significant impact on the outcome. But for images these transformations are invariant. So the next thing we're going to do is see how this gen variable works. Now remember you are very welcome to paste this into your Jupyter notebook as we go along so you can observe the results. Remember that I want you to code how you like to code. So testing out this gen variable at this point allows me to accomplish a few things at the same time.

First it allows me to show you how to get an actual generator. In this case we want to call the flow_from_directory function. This is a special function that's going to look for images with the precise folder structure that I described earlier. Remember that each class being a separate folder and then all the images belonging to that class within the respective folder. This function also allows us to pass in some parameters like target size which is a convenient way to resize all the images to something your neural network can handle.

We'll see some other possible arguments to this function soon. Next we have a function that we can call in this generator that will return a dictionary where the key is of the class name and the value is the class index. So the class indices as you know will just be integers from zero to K minus 1. Later in the script we'll need to make use of the opposite mapping. So from class index to class name. So that's what I'm creating this labels list for the final thing I want to test with my test generator.

Is that the data has been processed properly. You may or may not have noticed that I pass in an argument into the image data generator constructor a few lines up. Now why do we do this. So essentially a lot of the pre-trained weights that other researchers have released were written in different libraries. VGG specifically was written in a library called Caffe. In their particular setup the VGG authors used the BGR format for representing images rather than RGB,

which is typically more popular. So one thing this function is going to do is reorder the channels. In addition they also subtracted the mean pixel intensities for every channel from each image and so Keras provides a function called preprocess_input that we imported above that we want to pass in here. Now note that every built in neural network has its own version of preprocess_input, so ResNet has one and so does Inception. So getting back to our little test what I want to do is just plot the first image from a dataset to ensure that the colors look weird if the colors do look weird.

That means the channels have been reordered successfully. We can also print the min and max values of the image. They should not be zero and 255 but rather in the negative and positive mid 100s. Now this lecture has been pretty long already so lets take a little break here and I'll see you in the next lecture.

7. Code pt 2
============

See the code [here](./machine_learning_examples/cnn_class2/make_limited_datasets.py)

See the code [here](./machine_learning_examples/cnn_class2/use_pretrained_weights_vgg.py)

So now we are going to create the training validation generators that we're actually going to use during training. So I just call the same function gen.flow_from_directory as before. But now I pass in other arguments such as shuffle and batch size. And finally we're ready to fit the model. Now here's something you may not have known. In addition to the usual fit function which takes NumPy arrays, Keras also has a fit_generator function which takes in generators.

This is great because that's exactly what we have. So we don't need to loop through each batch manually. Not that that would be hard but this code is much easier to write because it's just one line. You'll recall that the training loop is one of the most long and repetitive pieces of code we write in both Theano and TensorFlow and most of it is just boilerplate. So this is nice to have. Next we have a function for getting the confusion matrix. This would normally be simple because scikit-learn already has a function for calculating the confusion matrix which we're actually going to make use of.

But the problem is we need to pass in an array of targets and predictions which we don't have because all we have are data generators. However since we already know how data generators work we can use them to build the arrays we need. So that's what most of this function is doing. First I create an empty list for both predictions and targets. Then I loop through the data using the generator. Notice I've constructed a new generator using slightly different parameters.

This function is going to take a while to run, so I just print out the iteration number every few steps then for each batch x and y I make a prediction p. Note that both y and p are of size N by K, not to be confused with the N that's an argument to this function which I'll tell you about later. So y is one-hot encoded targets and p is an array of probabilities. I can turn these into a 1-D array of labels by taking the argmax, and then once I do that I concatenate it with my existing targets and predictions.

Now one thing to note is that the flow from directory generator actually never ends. So if you never break out of this loop you'll be in an infinite loop. This is why we had to pass in an argument called steps per epoch into the generator function earlier. That was to tell us when to break out of the loop. So here we break out manually when the size of our targets or predictions is equal to or greater than the number of image files once we've broken out of the loop we can call scikit-learn's confusion_matrix function and return this as the result.

And finally we can plot the results. So first we plot the train and validation loss. Remember that Keras stores this as a history object when you call fit; then we plot the train validation accuracy. And finally we plot the confusion matrix if you want to check out the function that does this. You can go to the util file. But note that I just took this from the scikit-learn documentation, so it's not important for understanding this class. So that's all the code.

Let's run this and see what we get.

8. Code pt 3
============

See the code [here](./machine_learning_examples/cnn_class2/make_limited_datasets.py)

See the code [here](./machine_learning_examples/cnn_class2/use_pretrained_weights_vgg.py)

So this is fascinating in just two epochs. We've seen that we can achieve 100 percent on this dataset for both train and validation. If we look at the confusion matrix we can see that there is absolutely no confusion as to which fruit is which. Since that was so easy let's try the same thing but with all eight classes now to do this you just run the make_limited_datasets.py script again. But make sure none of the classes are commented out. Of course you can feel free to add more fruits if you want.

The training script requires no change which is nice. So let's run that and see what we get. So we can immediately see that the results are not as good as expected. It's more difficult to classify eight classes than it is to classify three classes. We get about 74 percent which is not bad but not great either. Also note that I increased the number of epochs to 5 but the loss didn't seem to change much. You are of course welcome to train it more if you want.

Which could possibly lead to better results. Also note that I've run this many times and the results have seemed to vary wildly. So when you run it you may not get the same thing. What's interesting is what we get when we look at the confusion matrix. Some of this seems to make sense. It makes sense to confuse kiwi with avocado because they are both green. It also makes sense to confuse kiwi with mango because the mangoes in this dataset are also green but there are some things that don't make sense. The mangoes are green but Apple golden ones are yellow and lemons are also yellow.

So maybe it's just not doing a good job of separating color. The next thing we want to try is to classify the entire dataset so instead of working with a limited dataset. Let's just use all 48 classes. We can be pretty certain that this is going to perform worse than the limited dataset to do this. Just go to the paths at the top of the file uncomment the original dataset and comment out the small dataset. Now let's run this and see what we get. OK so this is really interesting.

We do very poorly. Much better than chance but still no one would call this an accurate model. We'll see how we can improve these results in a later lecture. Remember that I always explain things which I consider non-trivial and I don't explain things that I think are trivial at this level and that I assume you already know. So if I assume that you know something that you don't know where there's a piece of code that you're confused about please ask a question on the Q&A.

Also remember that the best exercise is trying to code this stuff by yourself if you haven't done so yet. Give it a try and if you need some guidelines for how to approach this problem. Don't forget to check out the lecture how to code by yourself in the appendix.

9. VGG Section Summary
======================

![147.png](./images/147.png)
![148.png](./images/148.png)
![149.png](./images/149.png)
![150.png](./images/150.png)
![151.png](./images/151.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we are going to summarize everything we talked about in this section. This section was what I call the VGG section, but there's a lot of hidden meaning in that. This section is not just about the architecture of VGG, which as you've seen is actually quite simple. You could build VGG with just the knowledge from CNN's part one. The real insight in this section was transfer learning.

The fact that we don't need to train neural networks from scratch we can just take the body of an existing network and attach our own head. This helps us spend less time training which is a very good thing for speeding up development cycles. The reason that VGG is relevant for this is because VGG is the network most often used in transfer learning. It's the same network that's used for later applications in the Course such as SSD and style transfer.

In short VGG is everywhere. And for some reason it has very wide applicability. We know that Inception is a superior classifier and yet VGG still produces better results when it's used for various transfer learning applications. As with many things in deep learning nobody really knows why. VGG is the last of the vanilla CNN architectures we'll study. Starting with the next section we'll be looking at novel architectures made from building blocks that are completely new.

## 4. ResNet (and Inception)

1. ResNet Section Intro
=======================

![152.png](./images/152.png)
![153.png](./images/153.png)
![154.png](./images/154.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this section of the course we are going to look at a novel. CNN architecture This is a very interesting architecture in deep learning because it diverges from typical LeNet derivatives, where as you've seen they basically look like the LeNet but with different numbers of convolutions and dense layers. So what is our action plan for this section of the course.

First we're going to discuss the ResNet architecture. We're going to explain where it comes from why it makes sense and what problem it solves. Once we understand that we can look at some code Like VGG, ResNet is also built into Keras. So there's nothing you really need to do if you just want to use it. However I thought this was a great opportunity to exercise our TensorFlow skills. And so as an optional exercise we're going to build ResNet in TensorFlow. We'll copy the weights over from Keras,

since Keras makes it really easy to download pretrained weights, and we'll prove that our TensorFlow implementation is equivalent by showing that it outputs the same thing as the Keras model. This one is going to be tough. So you want to make sure you have pretty solid TensorFlow skills. Just remember that it's optional so you don't have to do it if you don't want to it won't affect your understanding of the rest of this course. It is however a very good exercise.

Finally we're going to use ResNet on the Fruits dataset which you saw in the last section and also a new dataset which looks at images of blood cells. This is really cool because most of us myself included probably have no idea what we're looking at when we look at blood cells. So it's kind of interesting that we can already build a program that's smarter than us in some sense. It also touches on what I believe is one of the most important applications of machine learning and that is machine learning for medicine and healthcare.

Machine learning has a lot of potential here. We've already created models that can look at various images like MRI and CT scans to diagnose disease on par with experts and by definition experts are rare and so not every hospital is going to have them. The great thing about machine learning models is that they can replicate very easily. So if you have an expert machine learning model it's really easy to deploy it to every hospital in the country versus whereas a human expert is only going to have so many hours in a day when they're available to work.

2. ResNet Architecture
======================

![155.png](./images/155.png)
![156.png](./images/156.png)
![157.png](./images/157.png)
![158.png](./images/158.png)
![159.png](./images/159.png)
![160.png](./images/160.png)
![161.png](./images/161.png)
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
![172.png](./images/172.png)
![173.png](./images/173.png)
![174.png](./images/174.png)
![175.png](./images/175.png)
![176.png](./images/176.png)
![177.png](./images/177.png)
![178.png](./images/178.png)
![179.png](./images/179.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. So what's great about ResNet is that in order to learn about ResNet we don't have to talk about CNN at all. Let's just consider a really deep feedforward neural network for the time being one thing you've heard me mention in the past is that deeper is better. This is generally the case if you add more layers you get more expressiveness and better generalization. The question is does this rule of thumb have a limit.

Can we do something like create a neural network with five thousand layers and expect it to be the best neural network ever? And of course like all rules of thumb there are points at which they break down. And so if you continue to add more layers what researchers have found is that performance starts to degrade. Let me explain why this is surprising. Suppose we have a neural network that performs very well. Now as we recall neural networks are great function approximators, therefore a neural network should have no problem at all learning the identity function.

In other words that just means whatever I put in is the same thing I get out: f of x equals x. as this is such a trivial function you would assume that it is very easy to learn. So let's assume we have a neural network that does exactly this. We attach our identity neural network to our very good neural network. Logically we know that this must perform exactly the same as the small neural network because the second part does nothing but pass the value to the end.

Now suppose we add yet another identity network. This too should give us the same answer. So what one might deduce from this is that very deep neural networks are great. They should perform at least as good as a smaller neural network because each layer has the potential to just learn the identity function. So what's the problem with this. The problem arises when you actually try to train these networks while theoretically if you add on an identity network to a very good network you get the equivalent of a very good network.

In reality you have to train all the neural network weights simultaneously. And so this approach just doesn't work in practice. The idea that a small neural network should be able to learn the identity function in theory is the most important fact to keep in mind. So let's say we have this mini neural network. It cannot learn the identity function. So what's one way we could help it learn the identity function well that's just to pass the input directly to the output.

So we draw this extra line here that bypasses all of the intermediate layers. So if my final expression is f of x Plus-X then to get identity I just have to learn that f of x should always give me zero. the intuition researchers had was that it should be a lot easier for the neural network to learn that f of x should output 0 than to output whatever other function was required. And if that function was identity then the neural network would have an easier time just copying X over and making f of x equals zero than actually trying to get f of x to learn identity.

And in addition if the neural network wants to learn something better than identity it can do that too because it still has f of x to learn with. So with this new addition you can think of it as we can learn at least identity. But if we want to do better that's okay too. The key concept being f of x can focus on only having to learn the residuals or in other words the desired mapping minus identity so this is what is called a residual block. It consists of two paths.

The first path is just a series of regular neural network layers. We call this the main branch. The second path is a direct path from the input to the output. We call this the shortcut branch. Sometimes this is called the skip connection but we won't be using that terminology. Now onto some details and conventions. So the previous slides were just meant to give you a basic overview but now that you understand the concept we can move on to the details. The first detail that isn't obvious from the usual diagrams that people show you is that the final activation function actually goes after adding the shortcut branch to the main branch.

So you see here we have two ReLUs, but the second ReLU comes after the plus. Another addition is that the authors also apply batch norm to each layer in the main branch. So recall that batch norm also comes before the activation function. So you have the weight matrix, batch norm, ReLU, weight matrix, batch norm, add it to X, and then the second ReLU. You also recall that when you have batch norm you no longer need to have bias terms in your dense layer.

So now we can finally go back to CNN's and look at the actual blocks that were used in ResNet. Note that we are now going to stop assuming we're looking at feedforward neural networks and go back to convolutions. Since all of the residual blocks occur in the convolutional layers of the ResNet. ResNet typically refers to a specific CNN architecture. So that's what we'll be discussing although there's no reason you couldn't experiment with this principle using other types of layers.

In fact there have been many other kinds of deep residual networks that were inspired by ResNet, some over 1000 layers deep. When it comes to ResNet, There are actually two different types of residual blocks that we need to learn about. This is sometimes confusing for new students because you're usually taught about the main intuition behind ResNet. But when you get to the details there are actually two different kinds. So the first kind is exactly what we just talked about.

We pass the input directly to the output. However in terms of what neural network layers go in between. It usually goes like this. First we have a convolution then we have a batch norm. Then we have the activation function; recall that we typically use ReLU. Next we have a second convolution, batch norm and activation function. But for the third part we only have convolution and batch norm. Then we add this to the original input X and then on top of all that we reapply the activation function.

We call this the identity block. One question you might have at this point is well in order to add X to the output of the third layer doesn't this require them to be the same shape. And you're right that this is the case. So typically we structure our neural net. So that this automatically happens. recall that if you use same mode in a convolution then the output is the same size as the input. There are however some exceptions in which case what you would do is multiply X by a matrix or a tensor called W-S in order to make it the same shape as the last output.

This could be a trainable parameter so you could optimize it using gradient descent or it could just be an identity matrix with zero padding. This brings us to the second type of ResNet block, which is called the convolution block, or the conv block. This is similar to the identity block in that we still have three layers of convolutions, batch norms and activations. So instead of the short cut branch just being identity we now do one convolution and one batch norm.

It's still a shortcut since there are still less operations than the main branch the final step is again to add the output of the main branch and the shortcut branch and apply the activation function. What's really interesting about these two blocks is that while they do contain a novel idea which is creating this side branch or shortcut branch in a neural network you still know how to build all these components. In fact if you're like me you're already thinking about how you could build this right now without any of my help.

The only really interesting operation we have is adding the two branches together. And of course by now we all know what addition does. So now that we have a good understanding of ResNet blocks, what does the ResNet actually look like? So the ResNet that we're going to use has 50 layers. That's over three times larger than VGG16, which is pretty significant. ResNets with over one hundred and even 1000 layers have been built. Good thing we have all these pre-trained models to use and just one note when we count the layers here we do not include batch norm and pooling as layers.

So the only layers we count are convolutions and dense layers. This is despite the fact that a batch norm layer also has parameters. So what's interesting is if you look at the ResNet paper, I actually found their chart which describes the architecture to be very confusing. You are of course welcome to try and parse this if you want. It's not really clear to me from this which is a conv block and which is an identity block, although other than this the paper is an interesting read.

So I suggest taking a look at it some time So the ResNet architecture is this. We first have a convolution, just a regular convolution, then batch norm and then max pooling. Then we have a conv block, two identity blocks, and another conv block, then three identity blocks, then another conv block, five identity blocks, then another conv block, two identity blocks, and then average pooling and then flatten and then one final dense layer. So you can see I had some trouble fitting this on the page so the identity blocks have actually been compressed.

So anytime you see some depth that means there are multiple identity blocks. Now if you count these there are 16 ResNet blocks which gives us 16 times 3 which is 48 layers. And then there's the final convolution and the last dense layer which totals 50 layers. Let's summarize what we learned in this lecture, since it was pretty long. First we discussed the motivation behind why really large neural networks might work in theory although they don't actually work in practice.

We then looked at the short cut branch concept which is quite literally a way around this problem. We took this idea to define the actual blocks used in the famous ResNet architecture, which are the conv block and the identity block we saw that it doesn't actually consist of any components we don't already know about. Finally we were able to combine these blocks to get the full ResNet, which is a 50 layer neural network. One interesting aspect of the ResNet is that, unlike many of the other deep learning components we've learned about is that this technique adds zero new parameters.

In other words we train exactly the same number of parameters as we would have had there been no residual connections only the architecture has changed. That's pretty nice because as you know more parameters can lead to overfitting and less parameters means less training time. What's also interesting is if you read the paper you'll see that they mention a ResNet with 34 layers actually only requires 18 percent of the number of operations as a VGG with 19 layers.

That's pretty significant savings considering it's almost double the number of layers.

3. Building ResNet - Strategy
=============================

![180.png](./images/180.png)
![181.png](./images/181.png)
![182.png](./images/182.png)
![183.png](./images/183.png)
![184.png](./images/184.png)

Hey everyone and welcome back to this class advanced convolutional neural networks in these next few lectures we're going to practice our TensorFlow skills and actually build ResNet. They should actually be pretty easy since ResNet doesn't contain any new components we haven't already used in the past. In practice there might be some new details you have to pay attention to that will throw your calculations off if you get them wrong. Now remember that this exercise is totally optional and it will be challenging.

So if you want to just skip ahead and use the ResNet on some data please feel free. So in this lecture we're going to discuss the strategy. We're going to take in order to build ResNet. The main principle here is that we want to be test driven. Let's take the answer we know is right which in this case is the Keras implementation and make sure that what we build outputs the same thing. Before we do that however we're going to do something even more basic.

And that's just to build the conv block and the identity block that we discussed earlier. For this there's no output we need to compare to. We know the operations that have to happen. Now we just have to write them in code. So in effect this becomes Can I write this function in code. Now on paper this function looks pretty simple but in practice there are probably some details you haven't considered yet. Once you get your identity block and conv block running, the next step is to put them to the test.

So recall that we can create a model out of any subnetwork of a Keras model. So our strategy before building the full ResNet is just to get past the first conv block. So that's just the first few layers of ResNet. Once we do that we can be pretty confident both of our ResNet blocks are working. And so putting together the rest of that should be pretty simple at that point. Of course you can still test the output at intermediate layers to see how things are going so far.

4. Building ResNet - Conv Block Details
=======================================

![185.png](./images/185.png)
![186.png](./images/186.png)
![187.png](./images/187.png)
![188.png](./images/188.png)
![189.png](./images/189.png)
![190.png](./images/190.png)
![191.png](./images/191.png)
![192.png](./images/192.png)

Hey everyone and welcome back to this class advanced the convolutional neural networks in this lecture we're going to discuss some details that might be helpful in your implementation of the conv block. The reason we want to implement the conv block first is because it shows up first in the ResNet. So if we're aiming to build the first few layers of ResNet we at least have to do this. But once you know how to do this building the identity block should be easy since it requires less operations.

The file you want to look at to get started is tf_resnet_convblock_starter.py. Your job is to modify the conv block class so that it actually does the desired operation. Note that I haven't set any arguments into the constructor which you probably need. Remember that there are four convolutional filters will need here three for the main branch and one for the shortcut branch. One big question is what shapes should the convolutional filters be. For this information there are two places you could look.

Number one. Check out the Keras ResNet summary. Remember that this gives you an overview of each layer including the sizes and number two. Check out the ResNet paper itself. At the same time your ConvBlock class has to be general enough to accept any size filters because of the fact that it's going to be used multiple times in the ResNet. And each time it's called it's going to be called with different sizes so you have to decide what and how many arguments are actually needed to give you a hint.

Remember that to specify convolutional filter we typically need four shape parameters and two stride parameters. The two stride parameters are typically the same. So you can consider it to be just one parameter. The shape parameters of the filter are a number of input feature maps. Number of output feature maps kernel height and kernel width. Like the stride, kernel height and width are usually equal. But don't forget that the number of output feature maps of one layer must equal to the number of input feature maps of the next layer.

Now one really important note that you might not have caught until later. If I hadn't told you now is that you have to be careful about what mode to use for your convolutions. Recall that I said we would use same mode because we want the main branch output to be the same size as the input but this is not entirely true. In the conv block and the identity block. We have a few convolutional filters that are one by one. What happens in this situation is both valid and same mode yield output

that is the same size as the input. This is because of valid convolution as the output size big D minus little D plus 1, where big D is the size of the image and little D is the size of the filter. So if Little D equals one then the output will just be of size big D. The problem is in this case valid mode and same mode still yields different results. So in order to have results consistent with Keras you actually have to make sure you do not use same mode when you have a one by one convolution.

5. Building ResNet - Conv Block Code
====================================

See the code [here](./machine_learning_examples/cnn_class2/tf_resnet_convblock.py)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to show you my implementation of the conv block in code. Remember that this is just the way I decided to do it. You could have done it in a different way as long as you get the same answer in the end. Everything is good. The relevant file in the course repo is tf_resnet_convblock.py. So keep in mind that this script contains some stuff that we'll need in the future too.

So a lot of it is not relevant for the task you just did which was just to get from the input to the output. I'll talk about it briefly but it won't make too much sense until you have the context of the full implementation. So at the top we have a little helper function to initialize the filters. This just gives us a random normal with a variance equal to two divided by fan-in. Next we have the ConvLayer class. I'm sure this is all old stuff to you if you've written a ConvNet in TensorFlow before.

In the constructor we take in the filter length number of input feature maps number of output feature maps the stride and the padding mode which by default will be valid. We are going to use the filter length as both the height and width of the filter. Next we have the forward function. We do the convolution and then the bias add. Note that in the past we usually included the activation function as part of this class but because the activation function shows up much later in the conv block, we actually want to keep it separate.

Also note that we don't explicitly need a bias because we have batch norm, but we are including it anyway because all Keras conv layers also have a bias term. Next we have a couple of functions that are only going to be useful later on a function to copy the weight values from a Keras layer and a function to collect all the parameters of a model why exactly we need to do that will be explained later. Next we have the BatchNormLayer, again probably not new to you.

This has the same structure as the ConvLayer. In the constructor we initialize the parameters in the forward function and we do the forward operation and then we have the copy_from_keras function and the get_params function. Note that batch norm typically has two modes of operation train and test for which we do slightly different things. Since we only care about getting the output and not training we are always going to be in test mode and therefore we don't need any flags to specify this Finally we have the ConvBlock class. here you can see which arguments I decided to add as inputs.

So we have the number of input feature maps the feature map sizes for each convolution the stride and the activation function. What's notable is also what's not included here. So I haven't included the filter length because if you looked at the shapes in the model they're always the same. The first convolution always has length 1. The second convolution always has length 3. And the third convolution always has length 1 and the shortcut convolution always has length 1.

Note that I technically didn't need to specify the activation function because it's always ReLU. So the first interesting thing that happens in here is making use of the ConvLayer and BatchNormLayer that we just wrote. As you can see we have three convolutions and three batch norms in the main branch and one of each. In the short cut branch. Notice how only the second convolution is using same mode. The next interesting thing here is where we define some graph nodes in particular a placeholder for the input and the output.

We need these in order to pass in an array to get an actual output from a session which is required to run the test from the main section. Note that these won't be needed for the full ResNet, because the full ResNet is going to have its own input placeholder that's going to get passed through the entire network. Next we have the forward function. I think this is pretty self-explanatory given what you already know about the architecture of the conv block.

Next we have the predict function. As per convention this will accept a NumPy array and spit out the output, also a NumPy array. And then we have some stuff that's only going to be relevant later on. So we need a way to set the session for this object and all the other sublayers that are part of it. The session is needed to run anything; in particular it is needed to copy the weights from Keras to our model. We also have a copy_from_keras function here too; this just calls the copy_from_keras functions on the sublayers.

Note that to do this in the right order you have to check what order the Keras layers are listed in. That may not be obvious because several of them are the same size and technically the short branch is in parallel to the main branch. So it could theoretically be listed at the beginning or the end. Finally we have the get_params function, which just collects the params from the sublayers. Note that I'm not going to bother running this for you since it's not going to print anything useful but I hope this help you understand some of the nuances of writing the block.

6. Building ResNet - Identity Block Details
===========================================

![193.png](./images/193.png)
![194.png](./images/194.png)
![195.png](./images/195.png)
![196.png](./images/196.png)
![197.png](./images/197.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to give you a quick overview of the identity block exercise. If you've already done the conv block exercise then this should be pretty trivial as it's the same thing except with one less component. Nevertheless it still needs to be built in order to build ResNet. The starter code that you'll want to look for is tf_resnet_identity_block_starter.py. Again, don't change anything in the main section and just fill in the identity block class.

Note that because we already wrote the ConvLayer and the BatchNormLayer we can just import those. Rather than writing them again. Another thing you could also do is just skip ahead and see if you can get the first few layers of ResNet, up to the first block, to work correctly. This is a much tougher exercise because unlike the previous exercise we actually need to make sure the values are correct. Here it's just a matter of the code not crashing and getting the output to be the expected shape.

So in the next lecture you'll see how to get set up to build the first few layers of ResNet.

7. Building ResNet - First Few Layers
=====================================

![198.png](./images/198.png)
![199.png](./images/199.png)
![200.png](./images/200.png)
![201.png](./images/201.png)
![202.png](./images/202.png)
![203.png](./images/203.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to move onto the next exercise which is building the first few layers of ResNet. So far we've built the conv block and the identity block which are two essential pieces of ResNet. Once we have these it's just a matter of patching them together to make the full ResNet. But as a sanity test what we would like to do is just build the first few layers and confirm that we get the same output as the Keras version of ResNet.

This is a much harder exercise than the previous exercises because before we only needed to make sure the shape was right. Now we have to make sure we actually end up with the right values so the starter file I made for you is tf_resnet_first_layers_starter.py. Again, I've left a lot of it empty on purpose. So you are free to make your own design choices. Just make sure you don't change anything in the main section because that specifies the standard interface that the model needs to have.

One major note is that ResNet will have a different number of layers depending on which version of Keras you're using. So you'll need to upgrade to at least version 2 for your code to be consistent with mine. And just to recap what we want to do is build everything up to and including the first conv block. So we have, starting from the input, a conv layer, a batch norm layer, a ReLU, a max pool and then the first conv block. We go up to there check that the output is the same as Keras and then exit.

So your job is to fill in the class PartialResNet. One of the hardest parts is going to be copying the weights over from Keras. Note that in order to get the parameters of a Keras layer you just call the get_weights function. It usually returns the matrix and a bias vector If that layer has them otherwise it returns an empty list. This may be particularly tricky with batch norm, because all four parameters have the same shape. So you need to figure out which one is which.

Good luck.

8. Building ResNet - First Few Layers (Code)
============================================

See the code [here](./machine_learning_examples/cnn_class2/tf_resnet_first_layers.py)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to walk you through the code to output the first few layers of ResNet. Hopefully this helps to explain any of the nuances you may have come across in your implementation. So the first interesting thing we have here is the ReLU layer and the max pool layer. Again I don't normally do this in my code but I did this time to be more consistent with Keras.

We just need to make sure that they have the same interface as all the other layers which means a forward function and a get_params function. Next we have the PartialResNet class. In the constructor we define all the layers as expected: the convolution, batch norm, ReLU, max pool and then conv block. Remember you can find all of the shapes from the Keras summary function. We also define an input placeholder and get the output so that we can use these in the predict function later. Similar to the other layers we have the copy_from_keras function, which just calls the copy_from_keras function on the sublayers.

We also have the forward function and the predict function. Notice how the forward function is nice and simple because of the fact that every layer has the same interface even if it's just applying the ReLU. Next we have set_session and get_params, which just recursively set the session and get the params. We'll see why these are useful very shortly. Next we have the main section. The first thing we need to do is get Keras's version of ResNet, since that is our target to create a partial model.

We just create a new Keras model instance and set its output to be the output of a ResNet layer at index 16. Remember that to get this number you just look at the model summary to find where the conv block ends. Alternatively you could just print out resnet dot layers. Next we create an instance of our own class, the PartialResNet. Then we create a fake image and get the output from the Keras model, which is what we're going to compare to. Now here is the interesting part.

Normally in TensorFlow you can use tf.global_variables_initializer. Here you cannot. The reason is Keras is also using TensorFlow as a backend. And so the existing Keras ResNet weights are also TensorFlow variables. So you don't want to initialize them you only want to initialize the parameters of our model. This is why we needed to define the get_params function on each of our layers. Next is another very interesting thing you do not want to call tf.

Session to make a new session. This is because in the Keras backend a session has already been made. So you'll get some pretty strange errors if you try to make your own session once we've set the session and initialize the session. We can use the ResNet to get an output. Remember that this is still just with random weights. This is a sanity check to make sure everything goes through without crashing. The next step is to copy the weights from the Keras layers.

That part is not trivial. So hopefully you were able to figure it out once we've done that. We get the output again and then check that it is the same as the Keras output.

9. Building ResNet - Putting it all together
============================================

See the code [here](./machine_learning_examples/cnn_class2/test_softmax.py)
See the code [here](./machine_learning_examples/cnn_class2/tf_resnet.py)

![204.png](./images/204.png)
![205.png](./images/205.png)
![206.png](./images/206.png)
![207.png](./images/207.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this final lecture on building ResNet we are going to build on what we did in the last lecture and finish up the rest of the layers. The only thing we need to watch out for is that TensorFlow's implementation of softmax is different from the Keras version of softmax. So they both output slightly different answers. What's actually super weird is that even if you try to do a little hack where you replace softmax in our model with the Keras version of softmax, this still results in a slightly different answer.

If you want to see some tests I did to compare different implementations of softmax, check out the file test_softmax.py. Note that the common implementation of softmax is to subtract the max over all the elements first. This is because we know that exponentiating something will give us a very large number so we don't want any of the inputs into softmax to be too large. Otherwise we get something called numerical overflow. You can prove pretty easily that adding a constant to an array doesn't change its softmax, so I'll leave that for you as an exercise.

The actual solution I ended up using was to remove softmax from both models completely. This requires a little bit of surgery in Keras, but nothing you haven't seen already. It also fits with the way TensorFlow is used, because as you know TensorFlow computes the cost over the logits rather than applying the softmax directly. so essentially this script is the same as the previous script except longer and with more of the same stuff. I suspect you know by now that if you want to look at the shapes of each element you can print out the Keras model in the console or use the summary function.

So basically it's all the same as we had before but now with the additional ResNet blocks, and then the final dense layer remember that the layers are different depending on which version of Keras you are using. for these experiments. I was using version 2.1. The first thing we do here is defined the additional layers we need for this script. That's average pool and flatten. We just want to have the same interface as all the other layers. Next we have our custom softmax function, which we discussed earlier.

We are actually not using this but it was used in the comments. Next we have our final dense layer. Note the lack of activation function. We also have the copy_from_keras and get_params functions as usual so the architecture which I'm sure you're familiar with by now is convolution, batch norm, ReLU and max pool, and then for the conv block, identity block pairs we have 2 3 5 and 2. That's the number of identity blocks following each conv block, and at the end we have average pool flatten and dense.

The copy_from_keras function is particularly annoying because you have to track down each layer from the Keras model. It is a good exercise however. And then as usual we have forward, predict, set_session and get_params. So the main section is mostly the same as it was for getting the first few layers. Except now we're going up to the end of ResNet, and there's just a bit of extra code here where we get the second last output of ResNet, pass this through a new dense layer and then copy the weights from the old ResNet's final layer. So let's look at the results.

10.  Exercise Apply ResNet
=========================

![208.png](./images/208.png)
![209.png](./images/209.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to introduce you to the next exercise. This is all about applying ResNet. The goal is for you to see just how easy this is. To start, you want to grab the script from the last section, use_pretrained_weights_vgg.py. This is currently using VGG, which is just a Keras function. Your job is to replace it with ResNet. That should be pretty simple since you're only replacing one function call with a different function call. Run it on the existing datasets and observe the results.

Remember this is our Fruits 360 dataset and our blood cells dataset. Also feel free to plug in any other dataset you want to try. Take note of which performs better, VGG or ResNet. If you want you can also try different optimizers and compare between RMSprop, Adam and just plain momentum. In the next lecture We'll look at the solution in code and discuss the results.

11. Applying ResNet
===================

See the code [here](./machine_learning_examples/cnn_class2/use_pretrained_weights_resnet.py)


Hey everyone. Welcome back to this class advanced convolutional neural networks. In this lecture, we're going to go back to our old datasets from the previous section and see how ResNet performs. The code changes are trivial so I assume everyone knows what they're doing. All you need to do is import ResNet from Keras. Make sure you also import ResNet's version of preprocess_input so that you're not accidentally using the VGG version, and then comment out the data path you want to train on.

That's this stuff here. So if you want to look at the code at the relevant file in the course repo is use_pretrained_resnet.py. Let's look at the results. So we can see that ResNet easily does much better on this dataset. It reaches almost 100 percent pretty much instantly. The next thing we're going to do is look at a new dataset which is the blood cell images. Again the data URL is in the code file. So you can download the data and put it in the appropriate directory.

Now we do pretty well. But what's really interesting is if we look at the results from the guy who posted the dataset you can find these on Kaggle dot com. What he did was he trained a CNN and an ANN for this task. And the result was that CNN predicted the same class for every input in general. Problems like these are very hard to diagnose without a lot of work. It could be the hyperparameters, the model, the code, the initialization, dead neurons and so on.

So trying to debug that issue isn't really an efficient use of time. However what we can see is that the ResNet using transfer learning manages to avoid this problem completely. And just to remind you of the big picture. Most of us are not experts at looking at blood cells. If not all of us I certainly have no idea what I'm looking at. When I look at these pictures and yet a neural network a general purpose algorithm has managed to classify these images quite proficiently.

So this neural network, trained, is a better medical expert than us.

12. 1x1 Convolutions
====================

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

Hey everyone and welcome back to this class advanced convolutional neural networks. This lecture is going to discuss one by one convolutions in depth. Now you may have noticed these already appeared in ResNet and we kind of just glossed over them. Oh, here's a one by one convolution. No problem. But if you perhaps think more deeply about it maybe you realize there is a problem. Recall what is convolution. Well what we do is slide the filter along the image multiply everything.

element-wise, sum all the results, and that becomes the output. Well if we have a one by one convolution and what happens first there's nothing to sum. And so this is just the equivalent of multiplying the original image by a scalar. The result is the exact same image because as you know when we plot an image we scale it first. So now you might be thinking isn't a one by one convolution kind of pointless. The trick is to remember that a convolution on an image with feature maps is actually a dot product or a matrix multiply first.

Let's just think about the single filter case. So the filter effectively has no output dimension. We can see that effectively what we end up doing is the dot product between the filter and every pixel of the image which is of length C. As it maps, the output is a 2D image. Since we're pretending we have no output dimension you can almost think of this as a mini repeated logistic regression since logistic regression is just the product. Now if we add back the output feature maps the output image is again 3D.

If we let the number of input feature maps be C-1 and the number of output feature maps be C2, then this is equivalent to taking every pixel of the input image and multiplying it by a C-1 by C-2 matrix to get a length C2 output pixel of the output image. So in actuality a one by one convolution is not pointless. In fact it's almost the equivalent of a dense layer with the same shared weight matrix for every pixel. Note how I ignore the one by one part of the filter since it's impossible to draw a four dimensional box.

You can even draw the weight matrix as an actual matrix like we do for feedforward neural networks. In fact this was the original motivation behind the one by one convolutions. They wanted to have mini neural networks for each pixel. The original paper was called Network in network. In case you want to search for it on arXiv. But there is another important bonus to using one by one convolutions. One application is what you'll see when we discuss inception.

So for that you'll have to wait till the next lecture. Finally there is yet another important bonus to using one by one convolutions. For this you'll have to wait until the object detection section but the basic idea is this. We know that using a one by one convolution is the equivalent of having a layer over every part of the input image. And so another way to think about this is we're applying the same neural network over multiple boxes of the input image.

And so if our neural network is let's say a cat finder then it allows us to look for a cat by looking at every sub image of the main image in parallel. So it allows us to take advantage of parallel processing rather than having to loop over each part of the image individually.

13. Optional Inception
======================

![225.png](./images/225.png)
![226.png](./images/226.png)
![227.png](./images/227.png)
![228.png](./images/228.png)
![229.png](./images/229.png)
![230.png](./images/230.png)
![231.png](./images/231.png)
![232.png](./images/232.png)
![233.png](./images/233.png)
![234.png](./images/234.png)
![235.png](./images/235.png)
![236.png](./images/236.png)
![237.png](./images/237.png)
![238.png](./images/238.png)
![239.png](./images/239.png)
![240.png](./images/240.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture which I consider to be optional for this course I'm going to show you the intuition behind another new and novel CNN architecture called inception. Inception was invented by the guys over at Google and also won some of the ImageNet challenges, like ResNet. You can sort of break it down into the main principle and specific implementations. So in this lecture we're going to talk about the main principle and some of the famous implementations include Inception v3, Inception v4 and GoogLeNet.

In fact there's even a network called Inception-ResNet, where they combine the ideas behind both Inception and ResNet. So what is the motivation behind Inception? Recall that choosing hyperparameters is hard what should our filter size be. What size are the patterns in the image that we're trying to find. In fact we may not even know these things when we're building our net and perhaps such assumptions shouldn't be built into it. So the idea behind inception is this at every layer instead of doing just one convolution with a particular filter size we do multiple convolutions with multiple filter sizes.

So for example a one by one convolution a three by three convolution and a five by five convolution by using same mode for all the convolutions the outputs end up being the same size and we can therefore concatenate them all together along the feature maps dimension. So they just all end up being different features. In actuality the picture is a little more complicated but it follows the same idea. Basically we just add more stuff stuff as in more convolutions, batch norms and pooling, all the stuff you already know and are comfortable with.

So in the actual Inception module the one by one convolution branch stays the same. In the three by three branch we actually do a one by one convolution first and then two layers of three by threes and the five by five branch we do a one by one convolutional first and then one five by five convolution we also add an additional branch called the pooling branch which does a three by three average pool. And then one by one convolution. Note that every time I say convolution I actually mean convolution and batch norm, since batch norm has become pretty standard nowadays.

There are quite a few variations on this with filters of different sizes but this is just the first block of Inception v3. One question you might have at this point is well how can we concatenate everything together if we do an average pool. Doesn't an average pool downsample the image? And in this case it doesn't because we just use stride one. So this sort of has a blurring functionality just mixing in nearby pixels. At this point the question you might be wondering is why do we add these one by one convolutions in the first place.

And the reason is actually very practical. Let's consider how many operations are required in the naive implementation of the Inception block Looking at the 5 by 5 convolution, we're going to have to start putting some numbers on these. So let's assume our image is of size 32 by 32 by 192, which means it has 192 feature maps. Then the total number of multiplies we have to do if our filter is of size 192 by 5 by 5 by 64 is about 350 million. But what happens if we insert a one by one convolution before the five by five convolution with 48 feature maps? Then the total number of multiplies we have to do is about 8 million.

If we draw a picture of just the feature map dimensions we can see that we go through a bottleneck you first learned about this in the context of autoencoders. So you already know why this concept is useful. The idea is by forcing the data to fit through a smaller space we encourage the neural network to find a more efficient feature representation. This is a form of data compression What's neat: if you do a Google image search for GoogLeNet you'll see this network architecture that I often paste around in my courses when I'm trying to give you an example of a very large neural network.

Well this is in fact an instance of an Inception network. If you look closely you can recognize all the little Inception blocks in this network. What's also very curious about this image is that there seem to be these side branches sticking out of the intermediate layers. So another novel idea that comes from inception is that rather than just using the head of the neural network to make a prediction we can actually use these side branches as well during training to get some intuition on why that might be.

Remember that an image is shrunken down as it passes through the CNN as this happens each convolution is looking for features at a different scale. At the beginning we might be looking for tiny features in the middle we might be looking for medium sized features at the end. We'll be looking for the largest features so training like this ensures that if perhaps there are different sized objects in the image that we can capture them all by using different features at different scales.

This is an important idea to keep in mind since as you'll see we'll be applying it again when we look at object detection. And this also gives you an idea of where the name Inception comes from. It's based on the movie which contains a very similar idea. So remember that I consider this lecture to be totally optional if you want to use inception. It's no more difficult than using VGG or ResNet, because all of them are included in Keras. if you want some implementation practice.

A great exercise would be to take the approach we used for ResNet and first try to build an Inception block. once you get that working try to build the first few layers of inception and keep adding to it until you get the whole thing.

14. Different sized images using the same network
=================================================

![241.png](./images/241.png)
![242.png](./images/242.png)
![243.png](./images/243.png)
![244.png](./images/244.png)
![245.png](./images/245.png)
![246.png](./images/246.png)
![247.png](./images/247.png)
![248.png](./images/248.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we are going to talk about how to deal with different sized images when training a neural network. This is a really practical question since as you know images on the Internet come in all shapes and sizes. If we're going to build an AI that can learn to recognize things in images, then a prerequisite to this is handling images of different sizes. What you'll find is that the solution to this problem is rather simple so recall the basic architecture of a neural network.

We begin with a series of convolutions and we end with a series of dense layers. What happens at the interface between the last convolution and the first dense layer is that we flatten the final output image. Let's say it's of size five by five by 1024; then the input dimension of our first dense layer must be twenty-five thousand six hundred. So where does this break down. Well the final image size is always dependent on the size of the input image.

The key point being everything up to and including the final convolution will just work irrespective of the size of the input. For example if you have a series of two convolutions with a stride of two and your input image has length 32 then at the end of those two convolutions the image will have length 8. But if your input image has length 28 then the final image will have length 7. So the problem is the final image can have different heights and different widths depending on the input shape.

The solution to this then is to use an operation that yields the same result no matter how tall or wide the image is. We call this global pooling. There are two variants global max pooling and global average pooling both behave analogously to their non-global versions. So global max pooling. We'll look at a five by five by 1024 image and output a one by one by 1024 image, where it's just taken the max over the height and width global average pooling.

We'll look at a five by five by 1024 image and output a one by one by 1024 image, where it takes the mean over the height and width This way it doesn't matter if the output image is five by five or six by six or seven by seven. It always gets shrunken down to one by one and only keeps the feature map dimension Implementation-wise in Keras this is very simple. They are just different layer types called GlobalAveragePooling2D and GlobalMaxPooling2D. In TensorFlow you could just use reduce_mean or reduce_max,

Or in other words you don't need to think of it as a layer at all. So why does this work and why is it OK to just take the whole image and squash it down into one pixel well. We've discussed this before but it's worth repeating. CNN finds more and more global features the deeper you go into the network. This is simply because the image itself shrinks. So in the very early layers CNN will find a very detailed tiny edges then progress onto broad strokes and then finally to big objects like animals and vehicles.

Thus by the time you get to the end the image itself has gotten so small that the features are more or less global and you can take the max or average to give you some translational invariance. In other words it doesn't matter where in your image there was a cat. We just want to know was there a cat at all. And by the way you can apply this strategy to any of the pre-trained networks we use in this course such as VGG, ResNet, Inception and others typically we just chop off all the fully connected layers and connect our own.

15. ResNet Section Summary
==========================

![249.png](./images/249.png)
![250.png](./images/250.png)
![251.png](./images/251.png)
![252.png](./images/252.png)
![253.png](./images/253.png)
![254.png](./images/254.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture I'm going to summarize everything we did in this section. This section was the first section of the course that looked at novel CNN architectures. In other words these are CNN's that are built from new building blocks that you've never seen before before the section. We only know about a few basic building blocks such as convolution pooling and fully connected or dense in this section.

We were introduced to a new type of block called the residual block the residual block is made up of parts that we already know about. But it joins them together in an interesting way. In particular it adds a shortcut branch so that the entire block which consists of multiple regular layers can more easily learn identity we motivated this section by looking at the problem of very deep neural networks. Logically a very deep neural network should be able to do just as well as a smaller neural network because any extra layers should be able to learn identity.

But when we take into account real training we find that this is not the case. And so the residual block was created in order to make learning identity simpler and the result is that because of the ResNet architecture researchers have been able to build much deeper neural networks than ever before. Up to hundreds and thousands of layers. We also saw that using ResNet is pretty easy. We just replace any calls to VGG with ResNet in our code, and magically we get better performance without even really trying.

In this section we also looked at inception which is yet another novel CNN architecture made up of parts we already know about this solves a different problem which is we don't know the best filter size. So let's try multiple at the same time. Importantly we looked at concepts like one by one convolutions and side branches which are going to come in handy later when we talk about SSD.

## 5. Object Detection (SSD)

1. SSD Section Intro
====================

![255.png](./images/255.png)
![256.png](./images/256.png)
![257.png](./images/257.png)
![258.png](./images/258.png)
![259.png](./images/259.png)
![260.png](./images/260.png)
![261.png](./images/261.png)
![262.png](./images/262.png)
![263.png](./images/263.png)
![264.png](./images/264.png)
![265.png](./images/265.png)
![266.png](./images/266.png)
![267.png](./images/267.png)
![268.png](./images/268.png)
![269.png](./images/269.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this section of course we are going to move on to a new topic object detection. This is the first section of the course where we will transition from the study of the neural network itself to something more like a system involving a neural network. As you can imagine an object detection is a task that has been around for a very long time way before deep learning became popular. neural networks and CNNs in particular are just a small piece of the puzzle.

So in this section we'll see how CNN's are used for the purpose of object detection and in particular a very popular algorithm called SSD. SSD stands for Single Shot MultiBox Detector, and after going through the lectures in the section you'll understand why it has this name SSD shares a lot of techniques with another famous algorithm called YOLO. So you'll essentially be learning both at the same time. SSD is a real milestone in computer vision because before this object detection was quite slow and required multiple stages even with the state of the art hardware you still couldn't get real time performance.

That's basically a prerequisite for things like self-driving cars because you absolutely have to be able to recognize objects right when you see them. It's not just an interesting computer science problem. It's now a safety requirement. So SSD can do everything in a single shot which is what makes it fast and we're now able to process images in real time. If you want to check out the original SSD paper by Wei Liu, you can follow this link, which is also provided in extra_reading.txt.

What's also awesome about SSD is how much better it is than the previous State of the art. So if we look at this chart comparing precision and speed basically higher up and more to the right is better we can see how SSD compares to other algorithms such as YOLO, R-CNN and its variants. Usually there is a tradeoff between speed and accuracy but SSD improves on both. What's also interesting is in the context of CNNs how much the field has improved after deep learning started being used.

Computer vision research didn't always embrace deep learning like it does today but it's clear what impact that deep learning has had on the field so what are we going to cover in this section. First we are going to build up from concepts we already know we know about classification and regression. Now we are going to put these together and see how we can do a task called object localization. Next we are going to broaden our scope a little bit and go from object localization to object detection.

After that we'll look at one simple strategy for object detection called sliding windows. We'll examine why this is slow and how we can improve it just by making use of tools we already know about. We'll also examine the problem of scale. For example in this image you can see that the car only takes up a very small space but the bicycle takes up a very large space because it's closer. Ideally your object detection system should be able to find both.

So we'll see how SSD solves this problem. Quite serendipitously the solution to this problem is precisely like another concept we looked at earlier in this course finally we'll look at the SSD architecture at a very high level and then I'll show you how to use an industrial-strength SSD implementation provided by the nice folks on the TensorFlow team. you'll see that even just using this code is quite a task. Next we'll modify the code a little bit so that it will work on videos so you'll be able to generate a video like this to annotate a video with all the objects that were detected by the neural network.

You could even use your webcam or build your own security system. It's pretty cool how widely applicable this is. Finally for those of you who want to look at some of the more formal concepts behind SSD We'll look at topics like Landmark detection intersection over union, or Jaccard index, and non-max suppression. These aren't necessary if you just want to do the practical stuff. But if you're going to be reading the literature you're going to see these things mentioned.

So it's nice to know what they are.

2. Object Localization
======================

![270.png](./images/270.png)
![271.png](./images/271.png)
![272.png](./images/272.png)
![273.png](./images/273.png)
![274.png](./images/274.png)
![275.png](./images/275.png)
![276.png](./images/276.png)
![277.png](./images/277.png)
![278.png](./images/278.png)
![279.png](./images/279.png)
![280.png](./images/280.png)
![281.png](./images/281.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to take our first step toward understanding object detection. As you'll come to see, this is actually a multi-step process. So why do I say this well so far we have only done one task of CNN's that's classification that's where we fit an image into the CNN and the CNN tells us what the image is of. For example it could be a cat dog or a rabbit. But what if we have an image with multiple things in it.

As you can imagine this is probably the most realistic scenario. For example if you're building a self-driving car the camera is going to take pictures of the environment and it's going to have to recognize a lot of different things. People cars bicycles traffic lights traffic signs lane markings and so on. So classification by itself is sort of a very limited problem. But now we're getting ahead of ourselves. What if we want to let's say just go one tiny step further than what we get is this problem of object localization as its name suggests.

This is the problem of not just determining whether or not an object is in an image but also its location. Typically this is done using bounding boxes or in other words rectangles but there can be other variations on this such as using ellipses for faces. You can have actual facial keypoints. This is called landmark detection, and so on. So in other words now we don't just want to know what it is. We also want to know where it is. So how does this change the code.

I think you'll find this to be pretty intuitive. So recall that what we've been doing in this course is using state of the art feature extractors and adding logistic regression on top of that well predicting the coordinates of a rectangle would be regression rather than classification. So instead of just adding a logistic regression on top of our ResNet, we can add an additional four linear regressions, and these will predict the x and y coordinates of the center of the rectangle and the height and width of the rectangle.

Now some details if you wanted to try to implement something like this for yourself instead of using the absolute coordinates of the bounding box what we usually do is normalize it so that there are always between 0 and 1 for example in this image the X center is about 0.45, just to the left of the middle the Y center is about 0.3 or 0.25 closer to the top than the bottom. Remember that in programming we usually use the top left as the origin. The height is about 0.5 of the total height and width is about 0.35 of the total width. Another consideration is what should the loss function be?

Now that we are no longer doing just classification, our loss can't just be a cross entropy. So to understand this first we have to understand what the targets and predictions will look like. These will now be the number of classes plus a few more dimensions rather than just the number of classes. First we have a target for telling us whether or not there is even an object in the image. As you can imagine some images just won't have any objects in them.

For this we can use a binary cross entropy then we have the multiclass cross entropy for the logistic regression the length of this part will just be the number of classes. So if you want to recognize people, motor vehicles, bicycles, traffic lights and stop signs then the number of classes would be five. Finally we have four regression outputs for the bounding box. For this you could just use squared error, but the Huber loss is also a common choice. Now of course you could also just get rid of the binary indicator for whether or not there's an object because you could just consider no object to also be a class.

Then you just have the multiclass cross entropy plus regression loss. Note that when you don't have an object in the image then the regression targets shouldn't contribute to your loss. So you have to make sure that the regression loss is zero when there is no object. Similarly for the categorical cross entropy, if it doesn't contain the no object class because we have multiple components to our loss function, we still need to think about how to minimize the whole thing.

Remember that we must have a scalar loss in order to have something to minimize. And so the solution is to just add the two or three depending on how you structure your output you just add them together. Importantly you have to decide how to weigh each of the factors which basically is just a matter of trial and error and maybe some cross-validation. It's a hyperparameter just like any other. This idea of weighting losses will appear again when we talk about style transfer.

So that's everything about object localization. To summarize this is our first step away from the basic task of simple image classification. However we are still far away from our final step. What's interesting is that even if object localization is not your goal it has been shown in the past to improve image classification results. So even if you only care about image classification you might not want to just build an image classifier but rather an object localization network.

Intuitively this might help because once your CNN focuses on where in the image an object is it can focus its efforts on classifying just that part of the image rather than trying to do a classification over the whole thing. In the next few lectures We'll look at how we get from object localization to object detection.

3. What is Object Detection
===========================

![282.png](./images/282.png)
![283.png](./images/283.png)
![284.png](./images/284.png)
![285.png](./images/285.png)
![286.png](./images/286.png)
![287.png](./images/287.png)
![288.png](./images/288.png)
![289.png](./images/289.png)
![290.png](./images/290.png)
![291.png](./images/291.png)
![292.png](./images/292.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to answer the question what is object detection. In the previous lecture we looked at object localization. This is the problem of: given an image, Tell me is there an object and if there is an object. Tell me what is the object and where is it. But this problem is still limited the most general scenario is that there may or may not be several objects in an image if there are multiple objects we would like to identify them all along with their locations.

There also might be no objects in the image at all. As I mentioned earlier this is not just a nice computer science problem but an absolute must have in self-driving car technology at least. It also must be fast because we need to be able to detect objects in real time. So we'll see how SSD accomplishes these things. What's interesting to think about at this point is what exactly will the data structures will be working with look like? Just think about this at a very high level.

I mentioned earlier that a major theme of this course is going from working with the insides of CNN to the outside working with systems where the CNN is just a part of the system as a whole. It's no longer just a CNN by itself. The CNN still has a very basic task: given an image, output some numbers. Typically those numbers are stored in a vector, and all these data structures have constant size in TensorFlow and NumPy. But now what we're doing is something very different.

Some images might have zero objects and some images might have 50 objects. So how can a CNN output something meaningful in both cases if it has a constant size output. What does the code look like. Perhaps a naive strategy would be to look at an image and pick the object for which we get the highest class confidence. Then we output that object and its bounding box. Then we erase that part of the image and run the CNN again and pick the objects with the next highest class confidence.

Then we output that object and its bounding box, and we keep going until we hit a threshold of confidence that's too low for us to output any more objects. In other words some kind of while loop. This is just a naive suggestion but I hope it gets you thinking about how this system that incorporates CNN's might work.

4. How would you find an object in an image
===========================================

![293.png](./images/293.png)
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
![305.png](./images/305.png)
![306.png](./images/306.png)
![307.png](./images/307.png)
![308.png](./images/308.png)
![309.png](./images/309.png)
![310.png](./images/310.png)
![311.png](./images/311.png)
![312.png](./images/312.png)
![313.png](./images/313.png)
![314.png](./images/314.png)
![315.png](./images/315.png)
![316.png](./images/316.png)
![317.png](./images/317.png)
![318.png](./images/318.png)

Hi everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to continue the thought process I suggested in the previous lecture how can we find objects in an image. Well perhaps one of the simplest ideas we can readily apply which only makes use of skills we already have. It's called the sliding windows technique. The idea is this you take some window and for each position in the original image you pass this sub image into your CNN and output

what you would usually output for your object localization system. This is why it was important to study object localization first in code this is basically just a for loop and then using your models predict function. Now this idea is so simple you could go and implement it right now and just back to this idea of having a systems perspective. What are the other components you'll need. Well when you do object localization your bounding box is always going to be in terms of normalized coordinates.

So as part of your system you'd still need to write code to keep track of what is your current window and then using that to convert your normalized coordinates back into coordinates from the original image. So you can see that a lot of this code isn't machine learning per se but what I like to call regular programming. So what is one major problem with this method. I think most of you can already intuit that this is going to be extremely slow. Neural networks are already pretty slow.

Now imagine doing it over N squared times; that would just be infeasible. So how can we solve this problem. The trick is to realize what a sliding window actually is. Incidentally a sliding window is precisely what convolution is. And we know that convolution is implemented very efficiently in deep learning libraries and that they can be sped up by orders of magnitude. when you use a GPU. So this is a very good use case for convolution. So how does this actually work.

Well it helps to put some numbers down for these calculations so that's what we're going to do. Suppose you have an input image which is of size 32 by 32 by three. Now we pass this through a very small neural network. We do a convolution with a three by five by five by 32 filter. So the resulting image is 28 by 28 by 32 then we do a max pool with pool size equals 2. So the resulting image is 14 by 14 by 32. We do another convolution with a 32 by five by five by 64 filter.

And then another max pool. So we go down to 10 by 10 by 64 and then 5 by 5 by 64. Then we do a dense layer to 128 hidden units, another dense layer to 128 hidden units, and then a final dense layer to get the output classes. Let's say there are three classes. The first trick is converting the dense layers into convolutional layers. Recall that at the interface between convolution and dense we usually have a Flatten and the first weight matrix is of shape height times width times C by M, where C is the number of feature maps out of the convolution and M is the number of hidden units in the first layer.

But let's suppose instead that I keep this as a convolution of size 64 by five by five by 128. So I have the same number of parameters just a different shape 4-D instead of 2-D; we have 64 input feature maps and 128 output feature maps. What's interesting about this is what happens if you look at the image dimensions if the image length is five and the filter length is also five then the output image length is 1. So we get an output image size of one by one by 128.

What's fascinating about this is this 3-D image with depth 128 is the exact same feature vector you'd get out of the dense layer also of size 128. We can do the same thing for the next layer using a filter of size 128 by one by one by 128. If we ignore the one by one part this is just like a 128 by 128 dense layer weight matrix as you might expect. Our final dense layer is 128 by one by one by three. Since we have three output classes what we can conclude is that we have the exact same number of parameters and we're doing the exact same operation.

It just so happens that doing convolution is the same as doing matrix multiplication. In this scenario. OK so that was a lot of work and it's a really neat trick. But how does it actually help us well the trick is if you consider the 32 by 32 by three input image what if that's not the input image but just the window. Suppose we have an image that is slightly bigger say 36 by 36 by 3 we pass that through the same CNN and we set it up so that there are exactly four windows we can go through all the calculations to get the image size at each layer.

Remember that as I showed you earlier in the course when you only have convolutions passing in an image of any size always works. So after doing the first convolution our images of size 32 by 32 by 32. After downsampling it becomes 16 by 16 by 32 after the next convolution it becomes 12 by 12 by 64. And after downsampling it becomes six by six by 64. Here is the cool part. When you pass this through the next 64 by five by five by 128 filter which if you remember was originally the dense layer weight matrix, we get an image of size two by two by 128, and because the rest of the convolutions are one by one the image remains of size two by two.

What's really interesting about this is that these final four softmax outputs correspond to the four windows from the original image. So this is the same result we would have gotten had we done a slow for loop over the image but we've managed to implement it using convolution and hence we've taken advantage of parallel processing. So just to summarize what we did in this lecture first we looked at a simple solution to a very basic problem. Given that we already have a CNN classifier how do we find objects in an image a simple and intuitive solution is just to take a small window and do a for loop over all the windows in the image.

Of course that's slow because neural networks are slow and so we discovered a trick where we can turn a CNN into a network that consists only of convolutions that automatically does sliding window detection. This is where part of the name SSD comes from in particular single shot it's single shot because we only have to pass the image through the CNN once. Pretty neat. One last note on this topic is that if you read the original SSD paper you'll see that one way SSD improved on the previous State of the art was that it no longer required region or object proposals with Region proposals.

You would first have to as its name suggests propose regions where an object might be found and then use your CNN to tell you more about the object. So we see why SSD gives us a huge speed advantage. We no longer need to be told where in that image to check for objects because we can check everywhere in parallel using convolution.

5. The Problem of Scale
=======================

![319.png](./images/319.png)
![320.png](./images/320.png)
![321.png](./images/321.png)
![322.png](./images/322.png)
![323.png](./images/323.png)
![324.png](./images/324.png)
![325.png](./images/325.png)
![326.png](./images/326.png)
![327.png](./images/327.png)
![328.png](./images/328.png)
![329.png](./images/329.png)
![330.png](./images/330.png)
![331.png](./images/331.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we are going to discuss another issue when it comes to object detection as you've seen each lecture in this section is designed to tackle one issue at a time. Remember that this isn't just a CNN but a system that makes use of CNN each component of this system is designed to tackle a different issue. So here is the next one. Previously we looked at sliding windows as a solution to finding objects in an image.

But what was one limiting assumption that this solution makes it is of course that we know the size of the object which generally we cannot assume we know distance matters too of course if you're in a self-driving vehicle a car very far away is going to appear smaller than a car right next to you but you want to be able to recognize both. This is therefore a problem of scale. We would like to be able to find all objects whether big or small as some motivation.

Let's look at this image. What can we see here. Well it appears to be nothing. It could be something but that's not enough context. We are looking at this image at the wrong scale. This is in fact an image of a tiger at the same time. Take a look at this image. What can we see here. Well it appears to contain many objects but they are way too small to tell what they are. We are looking at this image at the wrong scale. So how can we solve this. The key is to think back to a concept that I've repeated in this course before.

And as it happens we'll repeat again later. The general pattern of CNN is that as you go through each layer the image is shrinking and therefore the features you are finding go from small to big. How can we make use of this fact well instead of thinking of an entire CNN as our state of the art feature extractor we can think of each subpart of CNN as a feature extractor. We can therefore take the output from multiple parts of the CNN and attach many neural networks to them and let them do their own object detection.

You can see this diagram if you look at the original SSD paper. So what's cool about this is we can take a basic fact. We already know about CNN's that we've seen numerous times in the past and this helps us achieve state of the art results in object detection. Just this one simple concept is so powerful this picture might help you see things more clearly. And by the way if you watch the optional inception lecture you might also recognize this same concept being used there as well.

What's cool about SSD is it also applies to any of the state of the art neural networks we've discussed so far in this course. It makes use of transfer learning, which we've discussed. And so people have plugged in VGG, ResNet, Inception and so on. So I hope that helps you see how all of the concepts you learn in this course tie together and relate to one another.

6. The Problem of Shape
=======================

![332.png](./images/332.png)
![333.png](./images/333.png)
![334.png](./images/334.png)
![335.png](./images/335.png)
![336.png](./images/336.png)
![337.png](./images/337.png)
![338.png](./images/338.png)
![339.png](./images/339.png)
![340.png](./images/340.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we are going to tackle another issue when it comes to object detection. This is the problem of dimension, or shape, or more correctly aspect ratio. Some objects like cars and buses are going to be very wide compared to their height other objects like people are going to be very tall compared to their width. In addition we might be looking at a window where both objects might appear in the same window with one occluding the other.

The only way that we as humans can tell the difference is by the context of the surrounding image. Of course if one object is completely behind another object it wouldn't even appear in the image. So in that case it doesn't matter. This case you see here matters however, if we have any hope of achieving human level perception let's start with some motivation. Let's take the common task of trying to find people. We know that people are tall so because I want to build a people finder,

I make my window a tall window. But now we have a problem. This person is not tall because this person is lying down. Of course you and I have a general enough pattern recognition abilities that we can still tell this as a person. So how can we teach an object detection system to do the same. The solution that SSD proposes to the problem of shape or aspect ratio is to have preset default boxes where for each window we're going to check if that box contains an object.

It's a simple and fast solution. It's interesting because it's sort of the opposite of regression with regression in particular localization. We were trying to find the box. Now instead we have the box. We just have to decide if something is there or not. So that's a pretty neat trick. For each window we're going to test to see if the object fits into one of those four boxes. We have a small square the big square little rectangle and the fat rectangle. Just a small detail.

We do still have to do some regression but it's easier because we are constrained by the box. So as an example suppose I have this person again. But now I'm not limited by my tall person box. My tall person box says that there's no person which is fine. My big square and my small square also tell me that there's no person which is fine but my wide person box says that there is a person which is perfect. An important fact about default boxes is that they are applied at every scale.

So in this image from the original paper we can see that the dog because it is large is found at a larger scale but the cat since it is small is found at a smaller scale and they are both found using different shaped default boxes. So in essence the we combine the two ideas from this lecture and the previous lecture. We not only look at the image at multiple scales but we apply each box to each window at each scale. So even though we discuss each of the pieces of the system separately in SSD they are all working together to achieve state of the art performance.

7. SSD in Tensorflow
====================

See the code [here](./object_detection_tutorial.ipynb)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture. We're going to look at how to use an industrial strength library to do object detection and then the next lecture will modify the code a little bit to make it work on video that we'll end this section with some very practical knowledge you'll be able to apply SSD to any image or video that you want. But in this lecture I'm going to walk you through TensorFlow's own tutorial so that we're better prepared for the next lecture to start.

You'll need to go to github dot com slash tensorflow slash models and check out this code on your local machine. Next you want to start a Jupyter notebook from the folder research slash object detection. We're going to be looking at the notebook with the file name object detection tutorial. So at the top we import all this stuff we're going to need. Notice how you'll need to have upgraded to at least TensorFlow version 1.4. This might be troublesome for some of you if you have a Mac with a GPU, then it's very non-trivial to get things working with later versions of TensorFlow since they are not officially supported.

If that's the case then I'd suggest setting up the CPU version of TensorFlow in a virtual environment. Next we import some new tools from the repo. These will help us map from class indexes to class names and also draw bounding boxes with labels on top of the original image. Now it's time to load the model. By default it points to a neural network called MobileNet, using the SSD algorithm. What's actually cool about this is that because the entire algorithm is built as a TensorFlow graph you're allowed to load up completely different graphs as well.

For example some powerful algorithms that we didn't discuss such as Faster R-CNN are also available so you can click this link detection model zoo, which takes you here so you can see the different models available. What kind of performance they get and so on. Note that for the next few blocks of code to work you'll need to have installed protocol buffers on your system. If you don't know what protocol buffers are you should definitely read about them as they are a pretty cool concept.

Essentially they allow you to serialize objects and then read them in different programming languages to install protocol buffers. It depends on what OS you're on. So here are the commands for Mac Linux and Windows For Mac it's brew install protobuf; you'll want to install Homebrew on your Mac in order to do that. On Windows, assuming you're using Anaconda, it's conda install minus c anaconda protobuf. And if you're on Ubuntu or Debian you can do apt install protobuf-compiler.

Once you've installed protocol buffers you can check that it's been installed correctly by running protoc minus minus version, and it should print out the version if that's all good. Then you can run this command: protoc object_detection slash protos slash star dot proto dash dash python_out equals dot. Notice the dots don't forget these as they are very tiny. This is going to create all the files you need to run the rest of the notebook. OK so back to the notebook.

We were going to download the file we specified in the previous block. Next we are going to load the graph which is downloaded into memory. Next is just some grunt work. So we need to create a mapping from class indexes to class labels using the util we imported earlier. We also define a function to load images as a NumPy array. Note that later on we won't be using this function because we'll be loading in individual video frames as NumPy arrays using a different library.

Finally we are ready to do some object detection. First we need to tell TensorFlow where to look to grab the images for testing. Note the format it expects here. We're looking in a folder called test images and we want files to be in the format of image number dot jpg. You can of course just replace all this code with your own image files. Or you can just paste some of your own image files into the folder. Test images as I've done. Either way is fine. Next we have our detection loop.

So you see how this is going to be really easy to modify to work on video. This is already a loop and a video is just a collection of images. So all we have to do later is instead of telling TensorFlow to look in a folder for images will load a video file and extract images from it one frame at a time. The first thing we need to do in this block is get all the TensorFlow graph nodes. These are either placeholders like the image input or output graph nodes like the detection boxes scores and so on.

Luckily the TensorFlow team has made the entire thing part of the TensorFlow graph, so there's absolutely no work to do. Next We loop through each image filename. Load the image convert it into a NumPy array, run the graph nodes in a session and then use the visualization util we imported earlier to plot the image along with the bounding boxes. So let's scroll down and look at the results. I've already run this so we don't need to do it again. So here is two dogs both successfully annotated.

Here's some kites and some people. I believe that these two images were already part of the repo so here are some images I added all these are just random. I don't remember how I found them. So this it doesn't find anything. Here's an umbrella and I feel like there's a shopping cart on top of the umbrella is a dishwasher. It doesn't find anything. Also remember that this is not the most accurate model in the detection model zoo but it is the fastest. So we just stuck with that one.

So if you want to try to get a more accurate model you can try to load up one of these other ones but they take longer. Here's a car. It doesn't find that. Maybe it's because it's at a weird angle. Here's a car that's found it doesn't find the boat. I'm not sure what this is. Here's a boat in a car. Neither are found here a bunch of cars that are found in some cars and traffic lights. So not all the traffic lights are on there. There's some here on the right side that it can't find.

Here's a backpack that's pretty good. I wouldn't have thought that that was a backpack. And here's a person here's a dog and a bowl, refrigerator. So you can recognize a partial refrigerator in the car. A car and dog it's not a dog but it is a four legged animal. And by the way by default these labels are very tiny so you may not be able to see them with the code that you check out so I'm going to show you the code that I edited in the TensorFlow repo to make these a little bigger.

So if you go to the file visualization_utils, You're going to see a part in the code where they're loading up an image file. So my computer didn't have arial.ttf. So it went with the default image file for which you cannot set the font size. So what I needed to do was make sure that arial.ttf was available and then changed the font size using this type function.

8. Modifying SSD to work on Video
=================================

See the code [here](./ssd.ipynb)

Hey everyone. Welcome back to this class advanced convolutional neural networks. In this lecture we're going to see how we can modify the SSD code we saw in the last lecture to work on a video to do this. You want to look at the file ssd.py in the course repo. So I'm going to walk you through all the parts that I modified or changed. First we need to add the relevant paths from TensorFlow's repo to the sys path. This is so we can import the same utils that we needed in the previous notebook and the part where we load the model.

Note that I assumed you've already run the notebook from the previous lecture. So the model has already been downloaded. This script won't download the model for you. So you want to make sure you did the previous step first. Now let's scroll down all the way to the object detection section. So after getting all the graph nodes is where all the new stuff happens. First you pick your input video. I've included these three videos which you can download at this URL: either a video of a cat and a dog a video of a safari which is cool because it contains both a car and a lion and a video of traffic which contains lots of various objects.

The first thing we need to do is create a video reader and a video writer the video reader is an object that allows us to read the video frame by frame as NumPy arrays, and the video writer allows us to save a video frame by frame. Note that all the videos are at 10 frames per second just to save on execution time and therefore we also write the video at 10 frames per second. So in the main loop we want to keep track of time so we know how many frames per second we process the video.

This should give us some idea of whether or not this code could be run in a real time environment. What's cool about the video reader is that it has this very simple iterable interface. So all we need to do is say for frame in video reader. After that the code is all the same as the previous notebook except at the end where instead of plotting the annotated frame we call video_writer.append_data and append the annotated frame. After the loop is finished.

We print the duration and the frame rate. Also don't forget to close the video writer. This is good practice whenever you're writing to a file. So let's check out the annotated videos. So here is the cat and dog video. Notice that it's kind of hard for the system to differentiate between which is the dog and which is the cat because they're right beside each other. This is actually another task in computer vision called segmentation. And here's our safari video.

So it detects the car most of the time. And the lion it thinks is a dog but sometimes it thinks it's other animals too. But to be sure a lion is one of the detectable classes I believe. And here is the traffic video. So notice how it has many more objects it has to detect and it's pretty successfully detecting all the cars the traffic lights. So as an exercise here's a really cool thing you can do instead of loading in videos. You can use your own webcam and see how SSD can be used to annotate you and objects in your environment to do this.

You'll need to install OpenCV, which is somewhat non-trivial but not impossible. And then modify the loop in the code to load in the frames from your webcam in real time rather than looping through frames in a video. I hope this gives you a very real perspective on how object detection can be useful. You can do things like build your own security system analyze footage from your store maybe even count how many people enter and leave so you can create a time series model for when you can expect to have the most customers and so on.

9. Optional Intersection over Union & Non-max Suppression
=========================================================

![341.png](./images/341.png)
![342.png](./images/342.png)
![343.png](./images/343.png)
![344.png](./images/344.png)
![345.png](./images/345.png)
![346.png](./images/346.png)
![347.png](./images/347.png)
![348.png](./images/348.png)
![349.png](./images/349.png)
![350.png](./images/350.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this optional lecture we are going to discuss a couple of more technical details in regard to the SSD algorithm. Just a reminder that this is totally optional. You wouldn't need to know this unless you are implementing SSD or a similar system and it's not required to know to just use it. First let's talk about sets. Let's forget about computer vision and object detection for a moment suppose my task is to tell you given two sentences how similar these two sentences are to each other.

So sentence 1 is the quick brown fox jumps over the lazy dog. Sentence 2 is the quick fox jumps over the lazy turtle. We know intuitively that these two sentences are similar. But is there a way we can quantify this one simple and intuitive way is to use what is called the Jaccard index. The Jaccard index is like a score that tells us how related one thing is to another. If we treat each sentence as a set of words and you remember two operations we can perform on sets the intersection and the union then the Jaccard index is just the intersection divided by the union.

In particular, their sizes. So in this example there are eight words in each sentence. There are nine words in total but there are eight in the set since the word shows up twice. The sentences have six words in common. The quick fox jumps over and lazy. So the intersection is six. That union is 10 because each sentence contains two words that do not appear in the other. The Jaccard index is therefore 0.6. You can imagine that for two sentences that contain completely different words, the Jaccard index will be zero.

So 0 is completely different. One is exactly the same. Now back to object detection. In object detection we are always going to have a labeled training set. Sometimes we call this the ground truth. So after we've trained an algorithm in addition to looking at classification rates we can also look at how good the bounding boxes we predicted are. And of course the tool we can make use of here is the Jaccard index. We can look at how much overlap is there between the ground truth bounding box and the predicted bounding box to do this on an image.

We use areas rather than words as in our previous example. So we take the area of the intersection divided by the area of a union. In practice we would set some threshold. So for example if the Jaccard index is bigger than 0.6 0.7 we consider it successfully detected. So this is one way of measuring how well our algorithm is performing. Note that in the literature the Jaccard index is also known as simply intersection over union or the IOU. There's another useful application of the intersection over union.

Recall that in our SSD diagram earlier in the final step is this little non-max suppression block. So what is this exactly. Remember that as per the theme of this course we are working with systems involving neural networks rather than just neural networks themselves. So there's a little bit of post-processing that has to happen after the neural network makes a prediction. In particular what's going to happen is the neural network is going to suggest multiple bounding boxes for the same image.

This is not a bad thing because it means that our neural network is capable of recognizing an object given just a part of it. But the problem is how do we decide which of these bounding boxes is the right one. Which one should we consider to be the prediction. And so this is where non-max suppression and the IOU comes into play. So suppose each box comes with a score. So I know how confident the neural network is in that prediction then what I can do is pick the box with the highest score.

The next step is to find all the other bounding boxes that have a high IoU with this box and just get rid of them. Because they have a high IoU, I know that they all probably correspond to the same object. So this process is called non-max suppression and it allows us to output just one bounding box per objects rather than many possible but less confident bounding boxes suggested by the neural network.

10. SSD Section Summary
=======================

![351.png](./images/351.png)
![352.png](./images/352.png)
![353.png](./images/353.png)
![354.png](./images/354.png)
![355.png](./images/355.png)
![356.png](./images/356.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to summarize everything we did in this section. This section was all about object detection specifically SSD object detection has been around for a very long time. And so you can be sure that there are a lot of concepts we didn't discuss simply because they are obsolete. We saw that SSD doesn't just make a trade off it is better in both speed and accuracy than older technologies.

We know that this is important in applications such as self-driving cars. Imagine you are driving down the road and you see only 90 percent of traffic lights or 90 percent of people, that's simply unacceptable. So I hope you can see the real world importance of a task such as object detection. We looked at various components of object detection and SSD in particular. We started with object localization and we saw how this just combines classification and regression.

We saw how object localization generalizes to object detection. We looked at various challenges when it comes to object detection such as sliding windows. the problem of scale and the problem of shape. We looked at how SSD solves all of these problems. We also looked at the IoU and non-max suppression, which is the final stage of the SSD algorithm and it's something you have to understand if you're reading about object detection in general. We looked at some industrial strength code that implements SSD and we looked at how to make that code work on our own data such as videos.

One thing you may have noticed is that we did not implement SSD as you may recall me saying earlier in the course I always want the code we write to be in the low 100s in terms of lines of code low tens is too little and up to 1000 is too much. It's my thinking that implementing SSD would be too large of a task and because it involves so much non machine learning code what I call regular programming. It would just become too tedious and too boring. So I thought it would be better to just talk about the main concepts to give you a pretty good understanding of how SSD works and how it makes use of CNNs. Personally,

for me I found this understanding to be sufficient. However I'm always open to requests. So if you're interested in trying to implement SSD please let me know. If enough people show interest I'd be happy to consider adding it to the course.

## 6. Neural Style Transfer

1. Style Transfer Section Intro
===============================

![357.png](./images/357.png)
![358.png](./images/358.png)
![359.png](./images/359.png)
![360.png](./images/360.png)
![361.png](./images/361.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this new section of the course we are going to talk about one of the most popular modern applications of deep learning in computer vision that is neural style transfer. The basic idea behind neural style transfer is this. We take one image say of a city skyline and then we apply a style of art to that image. Say the style of artwork starry night which by the way is also represented by an image so unlike the tasks we've seen in the past style transfer actually involves using two images as input rather than just one and the output is the same city skyline but as though it were painted by Van Gogh when he was painting starry night.

This is actually a really neat application. The astonishing thing is if you know any painters you know that it can take hours or even days or even longer to finish a painting. And yet here is a computer program that can paint a new image inspired by some style in a matter of seconds. It makes you wonder if computers rather than humans will be the artists of the future. It seems almost crazy that your favorite music images and maybe even books could be created by computers in the future.

So what are we going to do in this section. Well of course you're going to learn about how to write a neural style transfer program. We're going to do it in parts so that you can do each part one step at a time. First we're going to discuss the theory behind neural style transfer. The theory being an explanation of the code we'll be reading subsequently. So how does neural style transfer work and how exactly does our CNN come into play. We'll see that style transfer consists of two parts optimizing the content of an image and optimizing the style of an image.

So in our first coding lesson we'll be looking at the first part how to optimize the content of an image. You'll see that this simply means recreating the original image and In the next coding lesson we'll be looking at the second part how to copy the style of an image. You'll see that this is a little bit harder but it gives us a really interesting perspective on what style really means. It seems almost like a philosophical question but you'll be surprised to see that we can come up with a mathematical representation in the final coding lesson.

We'll put these together. How can we balance content and style to make an image that has the same content from one image. But the style from another.

2. Style Transfer Theory
========================

![362.png](./images/362.png)
![363.png](./images/363.png)
![364.png](./images/364.png)
![365.png](./images/365.png)
![366.png](./images/366.png)
![367.png](./images/367.png)
![368.png](./images/368.png)
![369.png](./images/369.png)
![370.png](./images/370.png)
![371.png](./images/371.png)
![372.png](./images/372.png)
![373.png](./images/373.png)
![374.png](./images/374.png)
![375.png](./images/375.png)
![376.png](./images/376.png)
![377.png](./images/377.png)
![378.png](./images/378.png)
![379.png](./images/379.png)
![380.png](./images/380.png)
![381.png](./images/381.png)
![382.png](./images/382.png)
![383.png](./images/383.png)
![384.png](./images/384.png)
![385.png](./images/385.png)

Hey everyone. Welcome back to this class advanced convolutional neural networks. In this lecture we are going to discuss the theory behind neural style transfer. As we discussed in the previous lecture this is going to center around trying to balance between content and style. So let's jump right into it with how to recreate content. You recall that in the past we looked at how to visualize what a neural network is learning. This is relatively simple when it comes to images because images themselves are visualizable,

In other words things we can see. So if we want to know what any particular hidden unit is learning to find we can simply find an image that maximizes the output at that hidden unit recall that this is an optimization problem. We can phrase it as the argmax over all images X of the hidden activation in question. This is an interesting departure from what we usually optimize in machine learning. Typically we want to optimize some cost function J like the squared error or cross entropy with respect to the model parameters say W or theta.

It's unusual that instead of trying to optimize with respect to the parameters we want to instead optimize with respect to the input. When we're talking about style transfer the parameters are already set. In particular they are the parameters of a pre-trained neural network like VGG. This is why the idea of transfer learning pre-training and making use of previous models has been a major theme of this course. So in style transfer W or theta if you want to call it it's not found it has already been found via some other task like doing classification on ImageNet.

So how does this relate to reproducing content. Well suppose we have some target image we passed that through the neural network and it activates some neurons at the final layer of the CNN. Well, suppose I could generate an image precisely like the original. Then logically it should activate the same exact neurons in the CNN with the exact same output. This is because a neural network is nothing but a bunch of multiplications, additions and ReLUs. If the two inputs are equal then their outputs should also be equal.

This is because multiplication, addition and ReLU are all deterministic. But remember that when we optimize something what we optimize has to be a scalar. And so if what we get at the output of a convolution is a three dimensional image. And I think this is very natural we first take the square difference between the activation from the original image and from our generated image and then we average all those square differences together. Pretty simple but this is not the whole story.

You may have noticed something suspicious. If all I wanted to do was recreate the original image then why did I have to pass it through a CNN in the first place. After all this problem is quite trivial. If I have an image X and I want to generate a new image x prime that is equal to x then all I need to do is take the squared error between x and x prime. The trivial solution to this is that x prime is just equal to x. So why do we pass x and x prime through the neural network.

The answer is that a neural network is able to capture the features of an image. A simple way to think about this is to think about pooling, where the pooling layer takes the max or the average over a piece of an image and then downsamples it all to one pixel. So whatever output you get after pooling could have come from multiple possible different places in the input image or in other words each successive layer of CNN forgets about the exact details of the original image and focuses more on features by doing this we allow for some room to balance out content and style.

So basically we say take the most important features of the content but only the most important features. Any other details can be filled with style. The result is this. If we take the VGG network and pick different outputs at which to calculate the squared error, we're going to get different results at the end of the neural network we'll always get a sort of blurry result. But that still captures the main strokes of the original image at the beginning of the neural network will always get a sharper image.

The extreme of that being using zero convolutions and just solving the trivial problem X prime equals x and so remember that this is art. So it's up to you to determine the amount of sharpness you want in the result based on your own preferences. Next we are going to discuss how to recreate style. Style is a much more abstract concept than content with content we can simply ask does this thing look like the other thing. And we know whether or not the contents match.

How exactly do we replicate style. This is very unintuitive so I'm going to tell you the answer first and then we'll talk about why it makes sense. So similar to recreating content we're going to have two images one image is the image whose style we're trying to copy the other image is our image that we want to optimize with respect to whatever loss we're going to come up with which we'll call the style loss. And just like before we're going to pass both images through our same pre-trained VGG CNN and look at the output at some convolution.

But this time we're going to transform the output before comparing the two images. What we want to create is called the Gram matrix. From this we can calculate the mean squared error as usual. So what is the Gram matrix? The Gram matrix is just the matrix product of it's input with its transpose divided by the number of elements. So at a high level all we have is just one extra step compared to the content loss. We take the output of the CNN, calculate its Gram matrix and then use that in the squared error calculation.

Pretty intuitive from a mechanical standpoint. It's just one extra step. You have to do. So why does this work well you'll notice that the Gram matrix definition looks suspiciously like the autocorrelation matrix. the exact calculations are not important although you could look them up if you want but the name is so the term autocorrelation is sometimes used interchangeably with other terms so you might come across similar looking things but they all generally have the same idea behind them.

So if we break down the term autocorrelation we know that we've seen these two terms before. Auto means self. So it's the correlation between a thing and itself, and correlation tells us how related one thing is with another. So in other words autocorrelation is how related our input X is with itself. Now why does this make sense. In order to make sense of this we have to look carefully at the shapes. Firstly the Gram matrix is a matrix which means it's two dimensional but we know that the output of a convolution is an image which is three dimensional height by width by feature maps, depending on what library you're using.

So the first thing we have to do with this to get the input to our Gram matrix is flatten it along the spatial dimension. The second step is to transpose it of course this is optional depending on which library you're using. So the final result is a matrix that is of size features by height times width. This is two dimensional, which means we can calculate its Gram matrix. The Gram matrix itself, If we do the calculation will be of size features by features.

It's really interesting that the spatial dimension disappears. The reason being when it comes to style we don't care where in the image something occurred. It's almost like looking at a textile. It has the same specific pattern everywhere no matter where you look. The same colors and the same design. The next detail we want to discuss regarding style loss is that unlike content loss we are going to take the output at multiple convolution outputs in the original paper.

They took the output at five different locations on the VGG network, which is the same thing we'll be doing. Just like we learned about in object detection, The image we get at different layers of a network represents the image at different scales. So by doing this it allows us to capture patterns of different sizes. In addition we're allowed to weight the squared loss from each of these outputs. Again this is art. So there's no right answer. You get to decide how much weight you want to put on each layer and judge the resulting image for yourself.

Finally the last step is to put these two losses together to do this. We again just weight each loss and add them up. Note that it is kind of superfluous to weight the content loss since all the weights are relative. So you can put a weight on it or not. So now just to summarize everything we talked about diagrammatically, we have three inputs: the content image, the style image, and our image, which is what we're going to optimize with respect to. The thing we're going to optimize is a weighted combination of the content loss and the style loss. To get the content loss,

We passed the content image through a pre-trained CNN like VGG. We then pass our image through the same CNN we take the mean squared error between these two outputs. To get the style loss, we pass the style image through the same CNN we grab the output at five different locations and calculate the Gram matrix. We do the same thing for our image. We then take the mean squared error between the Gram matrices of the style image and our image. We then take the weighted sum of these mean squared errors.

This gives us our style loss. Finally we add these two together to get the total loss. In the next lecture, we'll talk about how to optimize this loss function.

3. Optimizing the Loss
======================

![386.png](./images/386.png)
![387.png](./images/387.png)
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

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to talk about how to optimize the loss we derived in the previous lecture. To recap what's weird about this is that unlike a regular neural network doing supervised or unsupervised learning we are not optimizing the model parameters. Instead we are optimizing with respect to the input I've mentioned in the past why I really like Theano for learning purposes, and I think this is really relevant here.

So Keras is really nice in the sense that it wraps up a lot of the boilerplate stuff for you. But if we go way back to the more fundamental deep learning courses if we used Keras there basically wouldn't be any course in the first place, because you'd be writing maybe three lines of code. What was interesting in those courses was what goes inside Keras. In this course what we are studying is more like systems of neural networks. And so it makes sense to take the abstraction up a level.

Unfortunately this also has drawbacks. Keras makes it really easy to do things for common tasks but the tradeoff is that uncommon tasks become much more difficult. In particular it's not super straightforward to do gradient descent on the input. On the parameters you would just call the fit function. In fact in this lecture we won't use gradient descent at all. We're going to look at something much better. One useful tool in Keras is that we can actually get the gradient of our loss with respect to any other variable in the graph whether that be a model parameter or the input.

This should remind you of Theano. For those of you who know Theano, the syntax is exactly the same. In fact if you're using Theano as a backend for Keras, this is exactly what it's doing. So now that we have gradients we could theoretically do gradient descent, which we can set up exactly like we do in Theano. But like I mentioned earlier we're going to attempt something that can work much better. So one of the neat features of SciPy is that it has this very general function optimizer.

In fact as you may recall optimization is itself a course you can take. You'll learn techniques like linear programming Newton's method and more. In addition to plain vanilla gradient descent. It's like the machine learning course you take maybe 20 or 30 years ago. So anyway SciPy has a whole suite of these functions. Some of them are second order methods which means we have to take the gradient twice so we won't be using those. However there is a very popular method called L-BFGS, which only requires the gradient which is exactly what we have.

Let's look at the interface of the function we're interested in which is called fmin_l_bfgs_b. If you want to check out the documentation yourself I would recommend Googling it. since the URL is very long and the version could change in the future. But the important arguments are func and x0. func should be a function that returns the value we're trying to minimize. In this case the content loss, the style loss, or both of them added together x0 is the initial value of x.

Since this algorithm is iterative just like gradient descent it needs somewhere to start from. Now if you're curious let's also discuss some of the arguments that may seem interesting but that we're not going to use. So the first is fprime. This is the gradient of f with respect to x. All of these minimization methods are gradient-based methods, so you need to be able to calculate the gradient somehow. But if you read the documentation carefully you can see where this argument is optional under two special circumstances.

Number one you can just have the func argument return both the function value and the gradient simultaneously This is convenient for us because, you know, Keras and TensorFlow allow us to calculate multiple outputs given the same input all in one function call. So we can return the loss and the gradient at the same time. We'd rather not have to make two separate function calls. And number two the second special circumstance where you don't have to pass in the gradient is if you set the approx_grad argument to true.

This is not ideal for us because we already know how to calculate the gradient. There's no need to approximate the exact value is always going to be much better. Furthermore approximating the gradient is also going to be slow. So it's best not to do it the next possibly interesting argument is bounds. This allows us to specify a min and max value for x we want to bound X because we know that image pixel values have to be from 0 to 255. Since VGG inputs are scaled and centered around the mean.

That just means we want to be between minus 127.5 and plus 127.5. Unfortunately setting this argument also makes the algorithm run much slower. So we're just not going to use it instead we'll just truncate the value of x that we get each time the function is called. This is also related to the arguments maxfun and maxiter. Usually you could just leave these as is and call the fmin function just once and let it do its thing but recall that as per the previous slide in order to keep X bounded we want to clip it every few steps.

So what we're going to do instead is let fmin run a few times, clip x, and then let it run again in a loop. So we'll be alternating between optimizing using L-BFGS and clipping x. Now is one last step. Let's consider a problem that might not be obvious at first glance. The problem is this all of SciPy's optimize functions assume that x and hence the gradient fprime of x are vectors. The problem is our x is an image; it's going to be shaped one by height by width by three.

So let's suppose we write some Keras function to return a loss and the gradient given x; let's call it get_loss_and_grads. We would call this function like this: l comma g equals get_loss_and_grads, and we pass in the image and the shape of image would be one by height by width by three, l would be a scalar, and the shape of g would also be one by height by width by three. What we want however is the input and the gradient to both be vectors. So the solution is to write a wrapper function around this.

Now with this function we can see that it has the desired properties. It's input X can be a vector which we reshape into an image the gradient which it returns is originally the shape of an image. But we flatten it before returning it. So our wrapper function has the desired interface. One final note is that in the code we're going to see that we cast the return values to float 64. This is a weird bug in SciPy where it just doesn't work if you don't do this.

So we have to cast the output to float64 in order for everything to work properly.

4. Code pt 1
============

See the code [here](./machine_learning_examples/cnn_class2/style_transfer1.py)

Hey everyone, welcome back to this class advanced convolutional neural networks. In this lecture we're going to look at how to recreate content in code. Remember that this is the first half of style transfer. The basic outline is this. We're going to grab an image to use as our content. We're going to create a VGG network that stops at an intermediate convolution we're going to build up the loss function and the gradient. and then use SciPy's optimizer to solve for the ideal input image.

So at the very top we have a function called VGG16_AvgPool. The purpose of this function since it's not that obvious is to recreate the entire VGG network but with average pooling instead of max pooling. The reason why we do this is because it's been observed that average pooling yields better results than max pooling this maybe because average pooling keeps all of the data from the previous layer whereas Max pooling just throws data away. There is still the loss of information because you're merging all the pixels together but you still get more information than you would by just throwing away pixels.

So to do this basically we create a new sequential model and then we loop through every layer of the original VGG. At each iteration, we check the class type of the layer. If it's a max pool we add an average pool instead. Otherwise we just add the existing layer to our new model. The next function is VGG16_AvgPool_CutOff. We don't strictly need this but it follows the same pattern as the previous function. So there's just less new things going on. Basically what this does is create a partial model.

Recall that we want to compare the output of an intermediate convolution. So this function allows us to specify how many convolutions to include. VGG happens to have 13 convolutions which is why there's a check in this function to make sure the number of convolutions you're asking for is between 1 and 13. Remember that you can check the architecture of a model at any time by calling the summary function. Next we have the unpreprocess function. We need this because, as you recall, when you try to use Matplotlib to plot an image it expects RGB,

whereas VGG expects a different format. Basically this just does the reverse of the Keras function preprocess_input. Next we have the scale image function. The reason I wrote this was because I had some instances where Matplotlib was complaining that it couldn't plot the image because the values were between 0 and 1. So this outputs pixel intensities between 0 and 1. Next we have the main section in terms of getting that data. It's going to be much simpler than before.

We have no datasets to use here which is actually awesome. So you don't have to worry about generators, data augmentation and so on. I chose an elephant from the Caltech 101 dataset. Since that's what I happened to be working with at the time. But you are of course welcome to use whatever content you wish. Next we use the Keras function load_img to load an image. Note that this returns an actual image object and not a NumPy array. So the next thing we do is convert it to a NumPy array.

Now because neural networks expect to take in batches of images we have to add an extra dimension to the front of the image. So instead of just being height by width by color, it becomes one by height by width by color. Finally we preprocess_input, which needs to be called before the image is passed through VGG. Next we create a content model by calling the VGG16_AvgPool_CutOff function we made earlier just as a reminder. You're welcome and encouraged to test out the results at different layers.

Next we create the target which is the model output given x. Next we define our loss. This is just the mean squared error between the symbolic content model output and the target which is made. If you need help remembering how symbolic variables work. You want to revisit Modern Deep Learning in Python, where we discuss that in depth. Specifically, understanding Theano really helps with this. Next we get the gradients. Note that these are all symbolic as well. The gradient loss and the model inputs next next we create a callable function that can take in a NumPy array and return a NumPy array, using the symbolic variables we just built.

This works just like Theano's, so if you know Theano then you're probably very comfortable with this notation. Next we create a wrapper function just like we discussed in the slides. This is going to take in a one d vector reshape it into an image. Then call the loss_and_grads function we made earlier. After we get the loss and grads, we flatten the grads back into a 1-D vector and then cast both to float64 before returning. Finally we're ready to optimize our image.

So I've included some timing code here to keep track of how long everything takes to begin. We create an empty list to keep track of our losses and we initialize a 1 D vector x to be our initial guess into the minimizer. Next we enter the main training loop and we only need a few iterations here. So we call the fmin function, which returns a new vector for x. The loss itself. And another thing we don't care about. Notice how for func we pass in the wrapper, for the initial x we just pass in x, and for maxfun we pass in 20.

This is going to let the fmin function do a few steps on its own but remember that we want to alternate between minimizing and clipping. So next we clip x, print out the loss, save the loss and continue the loop. When we're done the loop we plot the losses, reshape the vector x back into an image and reverse the preprocessing so that we can display it. Finally we scale the image before plotting it. So let's run this and see what we get. So this is working as expected.

We generate an image that has captured the main features of the original. As a follow up exercise to this code example what I want you to do is this try other content to see how it looks. Also try using the output at different convolutions from VGG. You should be able to see a clear transition from very sharp to very blurry as you go from the beginning to the end of the network.

5. Code pt 2
============

See the code [here](./machine_learning_examples/cnn_class2/style_transfer2.py)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to look at how to recreate style in code. Remember that this is the second half of style transfer. The basic outline is similar to the previous code example. We're going to grab an image to use as a style. We're going to create a network that has multiple outputs at five different convolutions in the network. Once we have those outputs we need to create a function that can calculate the gram matrix.

And once we've done that we can build the mean squared error as usual and do the same optimization steps as the previous script. So at the top we get right into the Gram matrix calculation with the gram_matrix function. This takes in a 3-D image and returns the features by features Gram matrix. The first thing we need to do is make this a features by height times width 2D array. So to do that we first have to permute the dimensions. In Theano this would be dimshuffle; in TensorFlow

it would be transpose. Once we've permuted the dimensions we can flatten everything except the first dimension. In Theano and TensorFlow this would just be the flatten function. Next we calculate the matrix product between X and X transpose and divide by the total number of elements. Note that this division isn't really necessary since we'll be weighting the mean squared error anyway. Next we have a function to get the style loss. This takes in the target image and the generated image, calculates the Gram matrix for both and then does the mean squared error.

Next we have the minimize function. Note that this is basically the same loop that you saw in the first script. So I'm not going to bother describing the entire thing again but I've put it in a function to make it more reusable and you'll see that in the next script we won't have to rewrite it. Next we have the main section. So here you can see several style images that I have copied into the repo. You are of course free to try your own as well. These are just here to give you something to play with.

Next we do all the same steps we did previously on the content image loaded in convert it into a NumPy array, preprocess and get the shape. Next we make use of the function we wrote in the last lecture, VGG16_AvgPool. We don't need the cut off version because in this case we want the whole thing. This will not be our final model however since this only has one output. What we need to do is collect all the symbolic outputs at the layers we are interested in.

So one very convenient feature about Keras is that it gives each layer a name so you can loop through all the layers and check their names and these names are the same names that are printed out when you call the summary function. So to pick the same layers they use in the paper we want the output at any convolution that ends with conv one we just collect these in a list which I'm calling symbolic_conv_outputs. Note that I'm using layer dot get_output_at, which is a function call.

Normally you would just do layer.output. The reason this is required is sort of weird. So understanding this is optional. But when we made our VGG16 earlier recall that we replaced all the max pools with average pools. So we created a new model using layers of an existing model. So in memory Keras sees that there are actually two models that exist and they share some layers. So the layers have two outputs because there are two different models representing two different paths through the layers depending on whether you're using the max pool model or the average pool model. Since the max pool model was created first,

that gets index 0, and the average pool model gets index 1. Next, I have some commented out code that lets you select a subset of the outputs. You can try this to see what kind of effect it has. Remember that a CNN'S earlier layers find smaller localized features whereas the later layers find larger more global features. Next we create the model we're actually going to use. The reason we need to do this is so we can specify these symbolic outputs we just created as actual outputs of the model.

So that's why I call this the multi output model. Next we have the targets which I'm calling style_layers_outputs. to get these I'm passing in the actual style image and then calling the Predict function on the multi output model we just created because the model has multiple outputs. That means we can loop through each of them to get each of the actual arrays it's calculated. Next we calculate the style loss. This is just the sum of all the losses at every layer.

Note that I'm not weighting anything here, although you could if you wanted to. We will do it in the next lecture. So remember this is still all symbolic except for the targets. So what I'm doing is summing up the style loss between the symbolic output and the target output which we just calculated the next few steps are all things we saw in the last script. But it's nice to review. So first we calculate the gradient with respect to the input. Then we create a get_loss_and_grads function.

Since this accepts and returns an image shape we have our wrapper which accepts and returns vectors. Finally we call the minimize function which does the optimization and then we scale the image and plot it. So let's run this and see what we get. So this is very cool. This image precisely captures the style of starry night but without any global detail you can't see any of the major structures that appear in the original painting. But looking at this you can tell that the essence of the style of Starry Night is still there as a follow up exercise to this lecture.

What I want you to do is this. Try the same script on other images to extract their style and see what they look like. Also try weighting the different convolution outputs to see what kind of effect it has on the final result.

6. Code pt 3
============

See the code [here](./machine_learning_examples/cnn_class2/style_transfer3.py)

Hey everyone and welcome back to this class advanced convolutional neural networks. In this lecture we're going to combine the code from my two previous scripts to get the final style transfer output. Luckily we've already written a lot of the functionality we need. So this script is quite short. At the top you'll notice that we're importing some functions from both style_transfer1 and style_transfer2, basically stuff for loading and preprocessing images, calculating the loss and doing the optimization.

The first thing in this script is a function that wraps up loading an image in pre-processing it. I decided to make this a function because we'll need it twice in this case once for the content and once for the style. Next we load the content image again. I'm using the elephant but of course you are free to try something else. Notice how I need to grab the shape of the content image so that I can resize the style image to be the same size. This is because when we pass things through the CNN the image dimensions have to match up if we want to take the mean squared error but rather than resizing the content which might warp it we can resize the style since the exact dimensions don't matter that much.

Next we assign our shape variables to use later make our VGG, and then make our content model along with the content target. Notice how this is an alternative to what we did in style_transfer1 to get the cutoff model, just using the same approach we did in style_transfer2. Next We get the outputs for the style transfer model just like before. We want the symbolic conv outputs, grabbing all the layers whose names end with conv1. Then we create our style model style targets and the new thing here is the style weights. You are of course encouraged to experiment with these next.

We create the loss as we discussed in the lectures. This is just the sum of the content loss and the style loss. So first we make the loss equal to the content loss and then we just add each style loss one at a time. Notice the additional use of the weightings in this script. After this everything is the same as style_transfer2. We get the gradients, create our get_loss_and_grads function, create the wrapper and then call the minimize function which we wrote last time and then we plot the image.

So let's run this and see what we get. So this is very cool. We can see that our generated image has taken on the content of the elephant image but the style of starry night as an exercise. What I want you to do are these two things. First try using your own style images and your own content images and see what you can create. Second, try modifying the weights. The magnitudes of the weights you need will be relative to which output layer you choose. For both the content and the style there's no reason you need to use the same layers for style as they did in the paper.

So feel free to experiment.

7. Style Transfer Section Summary
=================================

![400.png](./images/400.png)
![401.png](./images/401.png)
![402.png](./images/402.png)

Hey everyone and welcome back to this class advanced convolutional neural networks. in this section of the course we looked at how to build one of the most popular applications of convolutional neural networks. Neural style transfer. To recap what we did in the section we first looked at the intuition and theory behind style transfer. Intuitively what we're doing is easy to describe in plain English. We're generating a new image that has the same global structure as the content image but has the same local structures that represent the style of the style image also pretty intuitively.

The loss function was therefore just the addition of the content loss and the style loss. One interesting new technique we learned in the section was the use of SciPy's optimization library to optimize a function for which we know the gradient. We could have used gradient descent for this but L-BFGS finds a solution more quickly. The non-intuitive part of this was how to construct the content loss and the style loss in the first place. the content loss was the mean squared error at some convolution output because it makes sense that we want to capture the features of an image rather than just trivially matching the original image pixel for pixel.

This allows us to have more room for style. The style loss was probably the most unintuitive part of this section because it involved taking the mean square error of the Gram matrices produced by the style image and the generated image Understanding the Gram matrix becomes simpler when you put it into the context of autocorrelation. We do a summation over the spatial dimensions which can tell us how much one feature map is like another. This allows us to create a mathematical representation of style.

So I hope this section gave you a solid understanding for both how style transfer works and how to implement it yourself and I hope you've kept the big picture in mind which is that it really is amazing that AI is now capable of producing artwork that is pleasing to humans.

## 7. Bonus Class Activation Maps

1. Class Activation Maps (Theory)
=================================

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
![417.png](./images/417.png)
![418.png](./images/418.png)
![419.png](./images/419.png)
![420.png](./images/420.png)

Hey everyone and welcome back to this class. Advanced computer vision in this new section of the course. We are going to talk about class activation maps. Now their name is probably meaningless to you. So let's discuss what we're actually trying to do in terms of things we already know about. I think the idea behind class activation maps is best summarized in the picture you see here which is exactly the kind of picture we're going to learn how to produce.

So what's going on here. Well we can see that we've overlaid a sort of heat map over the original image and we can see that the area around the main object that is being identified is hotter than the rest. So in some sense we've done object localization we've figured out where the object is in the image and not just what the object is which is what classification would tell us. And what I'm going to show you in this lecture is quite surprising because you'll see that in order to make a picture like this we don't have to do any task other than just plain classification.

So let's dig into the details. As I mentioned the only thing we have to do is classification so we can take any pre-trained image classification network such as ResNet, And we already have everything we need. The key point is thinking about what happens to an image as it travels through the neural network. We've discussed this many times before but it's worth going through one more time in this context. As an image passes to a CNN it shrinks or more accurately the image dimensions shrink but the number of features increases and we can also imagine that we're using a ReLU activation function.

So all the values are either positive or 0 after the final convolution block we can imagine what happens is a global max or average pooling so that you only have one value per feature and then we pass each feature through a logistic regression to predict the output label. So intuitively we can think of each feature as an actual thing in the image. For example if you were to recognize a face you might have a feature for eyes, a feature for a nose, feature for ears lips chin hair and so forth you might imagine that if you actually pass in a picture of a face these features will all end up with positive values but the feature for some other thing such as a wheel will be zero.

But what happens if I pass in a picture of a car. Well if I pass in a picture of a car then the wheel feature will be positive and the nose feature will be zero. So that's intuition number one. Think of each feature as an actual thing that can be found in an image intuition. Number two requires us to work backwards in a CNN. Suppose we did find some feature in an image and its feature value was positive since we did a global max pool. That feature must have been found somewhere in the image.

And before we did the max pool we would have known the location of that feature. So if we imagine what the picture looks like before doing Max we can imagine that it's just a bunch of zeros and some positive values indicating where in the image that feature was found. This picture is a key piece of the class activation map. Intuition number three comes from thinking about the logistic regression layer. Logistic Regression is a very simple very interpretable linear classifier.

Basically if a weight is positive that means that feature is positively correlated with this class. If a weight is zero that means that feature doesn't have any predictive ability for this class. And if a weight is negative that means seeing this feature makes it less likely that this picture belongs to this class and of course this all assumes that all the feature values are greater than zero Right. So to build a class activation map, we just have to combine these intuitions.

Suppose we're looking at ResNet, which gives us 2048 features after the final max pool. We therefore have 2048 weights for each of the 1000 output classes. Let's take a moment to look at the model summary of ResNet so we can be sure about this so we can see here the size of the data after the last few operations. First we can see that before the max pool we have a 7 by 7 by 2048 image that means we have a 7 by 7 image. Or you can think of that as 2048 separate seven by seven images.

Then this is squashed down by taking the average pool. So we get a vector of size 2048 then we multiply this by a matrix of size 2048 by 1000 which gives us an output prediction for each of the 1000 classes. Importantly we only consider one class at a time when we build a class activation map usually for the predicted class. So for example if we predict human face then we would grab the column of weights that correspond to the class human face. Just before we do the max pool we have a seven by seven image.

And there are 2048 individual images. So all we have to do is weight the importance of each image by multiplying them by the logistic regression weights. If you're very observant you will notice that this is just a dot product. In other words, a weighted sum of images. Now what we get out of this is a single seven by seven image. So what do we do with this 7 by 7 image. Well in order to overlay this image on the original they have to be the same size so we can use SciPy, for example, to upsample the image so that it's the same size as the original and then overlay the two images together and that's how you draw a class activation map.

So why is this important. Well we looked at the idea of object localization in this course where we try to draw a box around the object that the classifier has identified. But you can see with this technique we don't even need to draw such a box simply by training a classifier as you normally would. You will automatically know where the object is. Of course this may also depend on you correctly identifying the image.

2. Class Activation Maps (Code)
===============================

See the code [here](./machine_learning_examples/cnn_class2/class_activation_maps.py)

Hey everyone and welcome back to this class advanced computer vision in this lecture we're going to look at the code to draw a class activation map The relevant file for this example is class_activation_maps.py. So at the top we have all our imports. As discussed, we'll be using ResNet, and along with that we need its version of preprocess_input. We also have a useful function called decode_predictions, where we can pass in the models predictions and this will return a sorted list of class names along with associated scores.

This is useful since without this we wouldn't actually know what any of the classes are. So now we can check if the class prediction is correct as well. Next we're going to load in some image files for this example. I chose the Caltech 101 and 256 datasets, but of course we know that ResNet was trained on ImageNet. So you could theoretically grab images from there or many other places, since ImageNet is pretty diverse. Next something I always like to do is a basic sanity check just to plot one image from the dataset.

You don't need to do this but I like to next we're going to instantiate a ResNet model. In this course we've typically been working with headless ResNets, but for this example we already have a pre-built classifier So we're going to use the entire thing something else you can try is to use transfer learning to train your own model on your own classes and do the same exercise to see which parts of the image your model focuses on. Also if you notice we're going to make sure that the ResNet has constant size 224 by 224; this is required in order for this example to work.

After that we're going to print out a ResNet summary, which we've already looked at in the theory lecture so that you can see the size of each layer and what the layers are and what they are called. Next we're going to have the final activation layer, activation_49, which is the final layer where the image size is seven by seven. We're going to need these to build a new model objects so that we can get the outputs from this layer. Next we're also going to need the weights from the final dense layer.

So we're going to grab fc1000 and call the get_weights function. Next we're going to enter an infinite loop where we'll randomly pick an image and draw its class activation map. So the first thing we need to do here is pick a random image and then load it using Keras's load_img function. This is also going to let us specify size which as we discussed has to be 224 by 224. Next we need to call preprocess_input on this image so that it's the right format for ResNet.

Next we're going to grab the feature maps from our submodel which we've just called model so we call model.predict and grab the zeroth output. remember that we need to do this because the batch size is always the first dimension. So out of this we get back an array of size 7 by 7 by 2048. Next we'll need to grab the predicted class. So to do this we call resnet.predict. This is going to give us the class probabilities from this we can use our decode_predictions function to get the top class names and their scores.

Next I'm going to get the actual class name as a string. So that's the first element of class names which gives me a tuple and then the second element of that tuple. Next I want the index of the class label in order to grab the correct weights. So I want to call argmax on these probabilities. I assign that to a variable called pred. Next, in order to get the relevant weights. I'm going to index w by the column. This is going to give me back 2048 weights and then I'm going to dot this with the feature maps I found before which gives me my class activation map So currently the cam variable is a 7 by 7 image.

So next I'm going to call the SciPy zoom function in order to upsample the image. So seven times 32 is 224. So that's why I'm scaling the cam variable by a factor of 32. Now at this point the class activation map and the image are both the same size. So I can make my plot what I want to do is plot both the original image by itself and the original image overlaid by the class activation map. So that's why I have subplot 1, 2, 1 and subplot 1, 2, 2; this is going to make the images appear beside each other.

We also have to set the alpha value on the overlaid images so that there's some transparency and you'll be able to see both images. Finally note that at the bottom here I also have a function called slow version that does the calculation for the class activation map. So this function explicitly does the weighted sum of each feature map with its corresponding weight. So you can try this out and use this if you don't trust my dot product and you'll see that they both produce the same result.

Now let's run this and see what we get. All right. So here's just a random image. Hen. So this prediction is definitely not correct. Continue. I'm not sure what this is but it definitely finds the face of this animal. Maybe you can google this [unclear] and confirm that. That's correct. But it does. Looking at the rest of it, it's confirmed that it's some kind of animal. All right what is this? Porcupine. And it finds I guess the spikes of the Porcupine continue. That's interesting.

So this is a face but for the boat's class it manages to identify the boat. A table lamp. So it identifies the bottom of the lamp. I don't know what that is. Probably some kind of insect name interesting. So this is pier and it notices the water, although it does look at the bridge as well. And if you notice the other classes do recognize that there is a bridge. So if you plotted the class activation map for these other classes you might see the bridge highlighted more. Solar dish.

I'm not sure I can again I don't know what that is. Some of these are pretty exotic Interesting. Goose, that's pretty close. And it notices the beak, the face of the goose, which I would say is the most prominent part of this picture. All right so we can see some of the predictions are definitely wrong. This is to be expected since ResNet has to classify 1000 classes. But if we were to just do say 10 classes this would be a much easier problem. So this is another reason why it might be a good idea to test this out by training on your own smaller dataset.

## 8. Basics Review

1. (Review) Tensorflow Basics
=============================

See the code [here](./machine_learning_examples/ann_class2/tensorflow1.py)

Hey guys and welcome back to this class data science deep learning in Python part 2. So in this lecture we're going to look at TensorFlow and we're going to do TensorFlow basics which is going to be analogous to Theano basics. It's going to introduce basic variables and functions and expressions and shows you how you can optimize a simple function. I compare this to theano1.py multiple times, so you might want to check that out first if you haven't.

So let's just do our usual imports or so we had a little hiccup because NumPy was not at the latest version. So when I used pip the latest version was 1.8 RC, and when I used easy_install the latest version was 1.11. So you may want to update using easy_install if your NumPy is not currently at the latest version. So let's do our imports again. And so in TensorFlow a placeholder is like a Theano variable, so let's create a matrix. The first thing we pass in is the type.

And we have to pass this in. We can tell it the shape. We don't have to. And we can give it a name. You don't have to. So we can create a vector loops and not give it a shape or a name. And we can do a matrix multiplication similar to what we did in Theano. But I feel like matmul is a little more appropriate than dot. Now similar to Theano you need to feed the variables values. In TensorFlow you do the actual work in what is called a session.

So you can open a session like this and I'm going to run my matrix multiplication and so session.run takes in a feed_dict. And so that's how you tell it what A is and what v is, and so you can use NumPy just by sending these values in. So let's print out output and its type just to see what it gives us. OK so it gives us back a NumPy array. Notice that this isn't really like NumPy where you can omit this last dimension, so TensorFlow does real matrix multiplication. And so now we're going to have a variable that we're going to update using gradient descent.

So I'm going to show you one example First you can create a TensorFlow variable. You can pass in a TensorFlow random normal as its initial value, or you can also pass in an array. You can also make your variable a scalar. So TensorFlow variables you need to initialize. You can use the initialize_all_variables function to do that; it actually returns a thing that you have to call in the session later. So let's open a session. Let's run our init. Let's just print out.

So we get none. You can also print out the values of your TensorFlow variables using the eval function, but that's after you run it. So now let's try to find the minimum of a simple cost function like we did in Theano. So let's create a variable initialized to 20 just like we did in Theano. Create the same cost function. And so one difference between Theano and TensorFlow is that you don't write the updates yourself in TensorFlow. Instead what you do is you choose an optimizer. TensorFlow has a bunch of these that implements the algorithm that you want.

So for example gradient descent optimizer is just regular gradient descent. You pass in 0.3 is the learning rate. And if you want to know more about the params you can check their documentation. And then you tell it what expression you want to minimize. So we're going to again initialize our variables. And then open our session and so we have to write the loop ourselves. So we're going to run the train function and we're going to print the cost and the value of that parameter on each iteration.

So it gives us the expected answer.

2. (Review) Tensorflow Neural Network in Code
=============================================

See the code [here](./machine_learning_examples/ann_class2/tensorflow2.py)

Hey guys welcome back to this class data science deep learning in Python, part two. In this lecture we're going to take the basics of TensorFlow that we learned last time and we're going to apply them to build a neural network in TensorFlow. So if you don't want to write this code yourself and you just want to check it out, go to github dot com slash lazyprogrammer slash machine_learning_examples, and it's in the folder ann_class2. And the relevant file is tensorflow2.py.

So I'm going to first do our usual imports and we're going to use Matplotlib to plot the cost, and we're going to use the same error rate calculation from the Theano example. OK so get our data as usual. And we're going to copy all this stuff from the Theano example up to that. So now for this example we are going to add another hidden layer to our neural network. We're going to make the second layer size 100. So now this dimensionality changes to D, M1; this will be M1, M2, and then we're going to have another set of weights and biases, M2.

OK, this is M2 by K, W3 and b3, K. And so now, as an analogy to Theano, we're going to create our TensorFlow variables and expressions. So X is a placeholder, float32, and you can pass in None as a length for the shape. And I'm going to create TensorFlow variables for all my parameters. Now I'm going to use TensorFlow functions to define my model. So the first hidden layer output will be relu of matmul of X and W1 plus b1. The second layer output will be

relu of matmul of Z1, W2 plus b2. And I'm calling this Yish, because it's not really Y; it's just the matrix multiplication of Z2, W3 plus b3, without doing the softmax, because the softmax is included in the cost calculation for some reason. So you can write the cost as reduce_sum and then we're going to call this weird function called softmax_cross_entropy_with_logits, and we're going to pass in our Yish variable and the targets.

And so we need our train and prediction functions and we're going to predict to get the error rate. So train because. So for this example we're going to use the RMSprop optimizer since we already learned about it, and as it happens the RMSprop optimizer also includes momentum. So we're going to use both of these in the TensorFlow example. [unclear] the learning rate and the momentum, and we are minimizing the cost, and prediction is just argmax on axis one. OK, so this stuff is probably familiar to you.

Have our log likelihood array to plot our log likelihoods and we initialize all variables. As you've seen already we start our session we run the init function and then we have our usual for loop; I'm just going to grab that from the previous example. OK, so in Theano we just call the function; in TensorFlow we call session.run to run the function and we pass things in through the feed_dict. So we've hit our print period. You're going to calculate costs on the test data as we've been doing.

And we're going to run our prediction as well so we can get the error rate and we're going to print stuff out. This is going to be a test cost will be also test cost and after all that's done we're going to plot the log likelihood again and that's it. So let's run this. So notice that our error rate wasn't really improved by adding this extra layer but we still got a comparable answer. Also notice how the test error starts to increase after a while so this might mean we're overfitting.

3. (Review) Keras Discussion
============================

![421.png](./images/421.png)
![422.png](./images/422.png)
![423.png](./images/423.png)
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

Hey everyone and welcome back to this class Modern Deep Learning in Python, deep learning in Python part 4. In this lecture we're going to look at a very popular high level library for building deep neural networks called Keras. Although Keras is very easy, The reason we've delayed looking at it until now is because it's actually too easy in terms of relative complexity. You can think of Keras as being somewhere in between TensorFlow and scikit-learn. TensorFlow and Theano are pretty much on the same level of complexity, although Theano is a little bit lower level, since you can typically implement things directly from the math.

So what is Keras exactly? I've said that it's a high level library but it's not by itself a standalone library. It's actually built on top of Theano and TensorFlow, and also CNTK, which is Microsoft's Cognitive Toolkit. You may have noticed that a lot of the Theano and TensorFlow code we've written could probably be wrapped up in more high level functions and be reused in the future. And since we've now had some practice putting Theano and TensorFlow into a class-based format, you already have a pretty good idea of what Keras is probably doing under the hood.

What this also means is that if you're using Keras to run a neural network on your machine you need to have at least one of Theano, TensorFlow or CNTK installed on that same machine in order for Keras to work. Now let's return to our map of deep learning libraries. On the very high level side we have scikit-learn, where you can make a neural network by just telling the constructor what parameters you want then you call the fit function and the predict function just like any other scikit-learn model.

So with scikit-learn things are so high level that using a deep neural network looks exactly like using a decision tree or a random forest. All we're doing is using a standard supervised learning interface. So what does that mean if you can use a deep neural network with just this standard interface. Let's try to think about something we don't know yet. Let's pretend for example we don't know anything about how to train a decision tree. We can still make a decision tree.

We can still call its fit function and we can still call it predict function. So with scikit-learn you can use a decision tree without having really any idea about how it works. Well it's the same thing with neural networks in scikit-learn. You can use it but that doesn't mean you know how it works. So let's look at some Keras code to build a neural network as you can see it's very simple. There's a few more lines than just the typical fit and predict.

So what do we see here. Well we see that we're building a model and we're adding objects of type Dense and of type Activation to the model. And since we already know how neural network layers work, we can be pretty confident about what Dense does and what activation does. So the moral of the story is you only need to know very little about deep learning in order to understand how to build a deep neural network in Keras. Using Keras is mostly an exercise in reading documentation to figure out the Keras way of doing a specific thing that you already know about.

So for example if you wanted to figure out how to write this code without having watched this lecture all you'd really need to do is probably Google search Keras neural network and you'd figure out this exact code. There really isn't that much work so why are we finally looking at Keras now? Well when you're learning to use Keras you're not really doing deep learning. The guy who wrote Keras he is the guy doing the deep learning. You were just learning how to use his API.

So as an example of that let's say you want to build a convolutional neural network. Convolutional neural networks is deep learning part 3, which comes after this course, but with Keras you can see that it's simply a matter of adding this new kind of layer called conv 2d. Some people think it's bad that Keras makes things a little too easy for developers in the sense that you don't even need to know how convolution works in order to build a convolutional neural network.

There isn't really much work to do other than to go read the documentation and figure out what the name of the correct layer is. Personally I would just find it unsatisfying if I'm going to use a convolutional neural network. I want to know how it works down to the mathematical level. However you can see how Keras makes it really convenient to test out different architectures and ideas without having to write a lot of code. It gives you all the building blocks and all you have to do is put them together.

Another example of this is batch normalization and dropout, which we cover in this course. At this time I'm not planning to cover this code in Keras in this course because it's so trivial but this just goes back to how in Keras when you want to add a layer all you have to do is look up what it's called in the Keras documentation. In Keras this is very simple. You just add a layer just like you did with all the other kinds of layers. No real thinking is required.

At the same time because it's so high level if you want to do something really unique or obscure then it actually becomes harder. And at that point you probably want to go back to TensorFlow or Theano, where you can do stuff like array indexing. So when should you use Keras? Generally speaking, when you're not learning about deep learning. It's good to learn about how deep learning really works first and to make sure you really understand the concepts by implementing them and then in the future when you want to do some quick prototyping or build up a production model you can use Keras because now you have a solid understanding of what's happening under the hood.

In that case you don't really want to build things yourself because then it's too prone to making mistakes. We can trust that something like Keras has been well tested and will behave optimally. So with that said let's move on to the code the relevant file in the course repo. If you want to look at that simultaneously is keras_example.py.

4. (Review) Keras Neural Network in Code
========================================

See the code [here](./machine_learning_examples/ann_class2/keras_example.py)

All right. So now we are going to look at Keras in code. The relevant file is keras_example.py. So at the top we have some new imports. And by the way if you haven't yet installed Keras it's very easy to do using pip. It's just the standard command pip install keras. So just one line shouldn't be too hard. So from the Keras library we'll need the Sequential class, which is part of the models module, and we'll need the Dense and Activation classes, which are part of the layers module.

And of course as you might guess dense just does the standard linear transformation on its input and activation just applies the activation function. Sequential might seem odd at first but it just means that we'll be stacking each of the layers on top of one another in a sequential manner From util we want the function get_data, and to convert the labels into an indicator matrix we'll need y2indicator, although that's not strictly necessary since there is a function that works directly on the labels.

So we begin the script with some stuff you've seen before getting the data getting the shapes and turning y into an indicator matrix. Next we create a model which is of type sequential. Then we add all of the neural network layers using the add function. So this neural network is going to have the same architecture as before two hidden layers of size 500 and 300. Notice how only in the first Dense do we have to pass in the input dimensionality.

After that it can be calculated automatically since the input of one layer is the output of the previous layer. And as usual we have the ReLU in the hidden layers and softmax at the output. Next is something a little unusual, but I think it makes sense in the context of Theano. Once you've told Theano, or in this case Keras, how to map the inputs to the output which is basically just stating what the architecture of the neural net is. After that it's all boilerplate code which you've seen before we define a cost function and then we use the theano.function function to compile actual callable functions that we can pass NumPy arrays into and get a NumPy result.

So you can think of the Keras compile function as doing all of those theano.function creations. Notice how all of the information here is specified as a string. You might wonder well how do we come up with these strings and is there any documentation for other possible strings. And so I've linked the relevant documents right above this. For the loss, since we're doing classification, we know that we want the multiclass cross entropy loss. For regression you might want the squared loss or the Huber loss. For the optimizer,

All the common and popular techniques have been implemented. So you can use momentum, Adagrad, RMSprop, Adam and so on for the metrics argument we can specify metrics other than just the loss that we want to be returned when we call the train function. We'll see exactly how that works later and just on the topic of Theano, we'll see that on this machine Keras is going to automatically choose Theano as a backend. But there are several ways to configure it so you can choose TensorFlow or CNTK.

I've included a link here in case you want to check it out. Next now that we're done building and compiling our model we can call the fit function. Notice how we didn't bother to create a test or validation set. That's because the Keras fit function optionally takes a validation split argument where you can specify the proportion of data to use as your validation set. The fit function also allows us to specify the number of epochs and the batch size.

So let's run what we have so far and see what happens. So you can see Keras has some nicely formatted outputs that it prints out while it's training. All right so I purposely assign the return value of the fit function to a variable called r. Typically a fit function doesn't have to return anything, because all it's doing is updating its internal parameters. But as you know we like to have useful debugging information like the loss per iteration during training.

And luckily the return value from the fit function gives us exactly that. In particular it returns a Keras History object. Oddly the history object also has an attribute called history which is a dictionary. So we can look at the keys to see what's in it. So we see that we have the training loss, the validation loss, the training accuracy and the validation accuracy the accuracy is showing up here because we pass that into the metrics argument in the compile function earlier.

So let's try to print one of these. And so we see we get an array of the data. So the values in the history are just arrays of those metrics per iteration. So we can plot them as you might expect. So let's plot the losses. So here's the train loss and the validation loss. Let's do the same for the accuracy. So here are the accuracies.

5. (Review) Keras Functional API
================================

See the code [here](./machine_learning_examples/ann_class2/keras_functional.py)

Hey everyone and welcome back to this class in this lecture I'm going to show you an equivalent approach to building neural networks using Keras called the functional API. as you'll see it makes our code a little more compact and easier to write. Personally I found myself using Keras this way more and more. If you haven't watched my previous lecture about keras_example.py then you'll want to watch that first. Since I'm not going to explain the whole file again this lecture will focus only on the changes to go from that script to this current script.

So the relevant file for this lecture is keras_functional.py in the folder ann_class2. So what changes. Let's start with the imports first. You'll see that from the models module. I'm no longer importing a class called Sequential; instead I'm importing a class called Model. From the layers module, The only classes I'm importing are Dense and Input, of which the latter is new. Note that you can also add other kinds of layers like dropout and batch norm, but that's largely trivial so I won't discuss it in this lecture.

There are plenty of examples throughout the repository. In case you want to have a look. So now let's scroll down to the part of the scripts right after we load in the data. Right so this is the major change which is how we build the model. You'll see that I start by creating an input layer in the input layer. I have to pass in an argument called shape. The value I pass in must be a tuple so I can't just pass in a D by itself. It has to be a tuple with one element.

Also remember that the batch size is implied. So I don't need to specify the number of samples I only need to specify everything that comes after it. So I know that my data is actually going to be of shape N by D. I only have to specify the D. All right. And so I pass this into a variable called i. Next I'm going to define my first dense layer which is a fully connected neural network layer with 500 hidden units. Notice how I can specify the activation function just by using the activation argument so I don't need to use an actual activation layer.

If I don't want to do this is just a little shortcut for that. Now this here is what makes this the functional API. As you know dense is actually a constructor which returns an object of type Dense. Normally in Python, Objects are not callable but in Keras they are. It's an object but you can call it like a function. That's how we pass i into that layer and we call the output X. Also note how everything here after the i is just called x. Some programmers might say that's a bad idea, so why are we reusing the variable x

again and again? Well, in Keras this is actually the convention, as you can see we just keep repeating this pattern until we get to the last layer which is a dense with K output units and a softmax activation function. Next we actually need to turn this into a model object. So to do that we simply pass in the variable representing the input into the inputs argument, which is i, and then we pass in the variable representing the output into the outputs argument which is x.

This gives us the model objects and then we can call the compile and fit functions just like we did before. So everything after this is the same as before. Let's run this and see what we get. Just to make sure. All right so we get the same result as expected.

6. (Review) How to easily convert Keras into Tensorflow 2.0 code
================================================================

![434.png](./images/434.png)
![435.png](./images/435.png)
![436.png](./images/436.png)
![437.png](./images/437.png)
![438.png](./images/438.png)
![439.png](./images/439.png)
![440.png](./images/440.png)

In this lecture I'm going to describe how you can use any of the code from this course with the all-new TensorFlow 2.0. The only requirement is that the code you're starting with has to be written in Keras, which most of the code from this course should be. This may be surprising to you if you're coming from a background where you think of Keras as easy and lower-level libraries such as Theano, TensorFlow and PyTorch as hard. Indeed, that's the way it used to be.

But with TensorFlow 2.0 the new standard is to use the built-in Keras API; thus using TensorFlow 2.0 is now equivalent to using Keras, no harder or easier. So let me explain how to do it. You'll see that it's quite easy. Anywhere you see keras, just replace that with tensorflow.keras. Essentially this should not require modification of the logic of your code. It mostly has to do with the imports which makes things even easier. So here's an example of a script that I use for a text classification in a CNN you'll see that each line starts with from keras.

Now here's an example of how to change this to use TensorFlow 2.0. As you can see most of it hasn't changed; it's just that instead of from keras I'm doing from tensorflow.keras, and that's all there is to it. By using the Keras library you've already prepared yourself for using TensorFlow 2.0.

## 9. Appendix  FAQ

1. What is the Appendix
=======================

Hey everyone and welcome back to this class in this section I'm going to go over some common questions that students have and some general tips that have helped students in the past. Please keep in mind that this is not a core part of the course. These are just common general questions that students have had about machine learning or about my courses in general. I realize that it's not useful for everyone but please keep in mind that it's useful for someone.

There are a few people out there that tell me they think all the lectures should only answer their questions but not anyone else's questions. So just keep in mind that many of your fellow students have asked me these questions in the past and in order to answer those questions in a skillful way I've created this section. Please try not to hold it against me as this may not directly help you but it may help your fellow students. Please also keep in mind that the appendix section in no way takes away from the core content.

All the material provided for the topic matter is exactly what I wanted to provide. These appendix lectures are simply extra stuff so these appendix lectures do not displace any technical content. If the appendix section did not exist the technical part of this course would be exactly the same as it is now. So just remember this the appendix is in addition to the technical content. It does not displace any technical content. You get all the technical content that I intended.

Also keep in mind that you are always able to select the lecture you want using the user interface. That's this thing. If you don't know how to use the video player to select a lecture please ask me how on the Q&A or contact Udemy support. So you're encouraged to select the lectures you want to watch manually and skip lectures you don't want to watch. Also keep in mind however that a common mistake is in thinking that this material is not going to help you when in reality it will.

For example I come across students all the time who have no idea how to get started implementing machine learning algorithms in code or why we are doing so in the first place. Then I come to find that they have never watched how to code by yourself. So I think it goes without saying that if you don't know how to code by yourself you should probably watch the lecture how to code by yourself. Same thing goes for the other lectures in this section. All right let's get to the lectures.

2. Windows-Focused Environment Setup 2018
=========================================

Hey everyone and welcome back to this class in this lecture I'm going to go over a better way to install data science and machine learning libraries for Python for Windows users. Historically Windows users have had a lot of problems installing this stuff. Luckily these days there is an option that makes things very painless and just as easy as they are on Linux or Mac that is Anaconda. In fact even if you're not on Windows you can still use Anaconda. It's nice because it isolates your environment from the defaults provided on your system.

So for example you can have Python 3 in Anaconda but Python 2 as your system default. When I first started these courses I wasn't keen on Windows since there were a few essential libraries that couldn't be installed on Windows without a significant amount of effort. If at all in my view anything beyond a couple of lines in the console or clicking an install file is too much. And believe me some students even have trouble with that so it's good not to make things too complicated before you can even begin the course.

Nowadays that is changed. It's a lot easier to install things on Windows. In large part thanks to Anaconda. And so this lecture is all about how to install all the data science and machine learning libraries you'll need on Windows using Anaconda. So in this lecture I'm going to walk you through how to install Anaconda as well as some of the libraries you might need that don't already come with Anaconda. You'll find that most of the common libraries such as NumPy and SciPy are already included.

So if that's all you want to use then for you it's just a one click install on this slide. I'm going to give you a super short summarized version of this lecture so you don't have to walk through the installation with me if you don't want to. For some people that really helps since you can see it. But if you can do it on your own feel free so number one. Download and install Anaconda. This is just a one click install. It already includes NumPy, SciPy, Matplotlib and pandas.

That's all we need for the NumPy Stack in Python, Linear Regression and Logistic Regression and a few more courses. It also comes with NLTK, which is what we use for NLP, and scikit-learn, which has some pre-built machine learning models. Now even though this stuff comes by default you can still update them if you want so you can do conda update numpy, for example, and that will update NumPy. Number 2: install deep learning libraries. We've got pip install tensorflow; that's going to install TensorFlow. And if you want to install Keras you have to first do conda install pip, which is going to update pip, and then you can install Keras using pip install keras. If you don't update pip first

you might get an error. Next we have CNTK, which is Microsoft's deep learning library. So you do pip install and then the CNTK URL, which you can get from Microsoft's website. So I'm not posting any URL here because the version could likely change in the future. And so you can Google search how to install CNTK and you can get a URL just like this. Next we have PyTorch; that's conda install minus c peterjc123 pytorch. After that we have Theano, so that's conda install theano, or conda install theano pygpu

if you have an Nvidia GPU and you've installed the CUDA toolkit already. Number 3: install OpenAI Gym. That's just pip install gym. if you want to be able to play Atari games also then that's more involved so just skip to the end of this lecture where I walk through that if you want to play and save videos using open gym then you also have to install FFmpeg. So the first thing we're going to do is go over to the Anaconda Web site that's anaconda dot com slash download.

Scroll down to the Windows section and click on either Python 3.6 or Python 2.7. Or if you're watching this lecture in the future and there's a new version get that the code in my courses is compatible with both Python 2 and Python 3. So in that regard it doesn't really matter which one you get. In the lectures you might see Python 2 code. But the best way to make sure you're seeing the latest version is to git pull inside the course repo. So make sure you're always doing that because I'm constantly making new updates.

Now though Python 3 is newer There are still reasons to use Python 2. For example in your work you might use Python 2 or certain platforms like Google App Engine only support Python 2. So if you are running a web app there, that means you're stuck with Python 2. It does have great scalability features so there are many good reasons to use Google App Engine if you want to get more insight on whether to choose Python 2 or Python 3, Just check out the appendix lecture Python 2 vs Python 3.

So now that we've downloaded the install file all we need to do is click on it. That's what I mean by one click install you click on this here OK a few times and everything is done. Unfortunately I gave my username a space which kind of sucks but that's what happened. So I'm sure some of you have a space in your username too. So if I come across any issues at least you'll know what to do. All right so everything's installed. So essentially everything except the deep learning libraries has already been automatically installed, so you don't need to manually install NumPy, SciPy, Matplotlib,

IPython or scikit-learn. So if you're taking my NumPy course or any course that doesn't use modern deep learning libraries you already have everything you need. So let's go into Python and make sure that's the case. To start Python I go to the start menu type in Anaconda and then this anaconda prompt application should pop up. Actually it should pop up before you even finish typing Anaconda. So we go into there and this brings up a command line terminal.

Next. Just type in Python. After that we can import all the libraries I mentioned earlier. If we don't get an error that means they've been installed successfully. So let's try something simple like generating some random numbers and making a plot so that's a plot of random noise. Let's make a histogram to it so we see a normal curve just like we expect. Now you can see that TensorFlow is not installed, which is why we get this error. But we can install it very easily by exiting Python and then typing in pip install tensorflow. Next let's try to install Keras. So we get this error.

So I looked this up and determined that we need to update pip, so let's do that by typing in conda install pip. conda kind of works like pip in that way; they are all just tools for installing stuff. Now let's try pip install keras again. All right. So everything works. Next let's try to install NLTK. This is used in my NLP courses, so it looks like it's already installed so there's nothing more to do. Just keep in mind if we come across a library you don't care about.

Feel free to ignore it. I find it's useful just to install everything at the same time so that when you're deep in the code later you don't have to think about stuff like this. So the next thing we'll install is CNTK. This is Microsoft's deep learning library. Notice how it's not part of pip. So you need to grab the URL manually from Microsoft's website. Unfortunately it's a little hard to find because there are many pages that deal with how to install CNTK

on Microsoft's website. But what you're looking for is a page that has a link to a WHL file. So copy and paste that after pip install. This is a good example because it shows you another way you can use pip, by doing pip install and then a URL. Next let's install PyTorch. This requires us to use a custom source, so we have to specify the option minus c peterjc123. So that's conda install minus c peterjc123 pytorch. This is because a very nice guy called peterjc123 has provided us with a version of PyTorch that works on Windows.

And once that's all done we can verify that they've been installed correctly by going back to Python. All right. So TensorFlow works, Keras works, CNTK works, and torch works. Next, let's install Theano. Theano has historically been pretty difficult to install on Windows but nowadays that's not the case. So if you go to their Web site you'll see a bunch of instructions. If you don't want to use the GPU or you don't have a GPU, then the instructions will be very easy.

I don't have a GPU on this machine, so I'm going to do the easy version. Keep in mind that Theano is really great for learning purposes. So it's totally fine even if you have a GPU to just install the CPU version for now and then use the GPU version of TensorFlow. I ended up upgrading mkl-service and libpython, since that's what they told me to do on Theano's website. But it looks like these were already installed. In fact updating mkl-service gave me an issue later.

So we'll have to fix that. So if you want to install Theano for CPU only, that's conda install theano. If you want to install Theano for the GPU then do conda install theano pygpu. Now let me go into Python and check if Theano works. So we get an error because of this mkl-service thing that I mentioned earlier. So let's set this environment variable. It's telling me to set. By the way this is great to know if you don't yet know how to set environment variables on Windows.

We can also check that it works by using the echo command. So let's try that again. Let's do a simple example of adding two numbers in Theano, Just to make sure everything's working. If you want to do something even more complicated you can run this script from deep learning part 2, which doesn't require any external dataset. So just go over to the folder ann_class2, type in python grid_search.py. So that's going to look for hyperparameters using cross-validation.

Now in this last section of this lecture we're going to talk about reinforcement learning when we started studying reinforcement learning. There is yet another library will need to install called OpenAI Gym. If you don't plan on learning reinforcement learning you can skip this part of the lecture. This has also historically been very difficult but luckily the open source community has put in the work. So you don't have to. You're welcome to read through the GitHub issue on this if you want but I'm going to just do the simplest thing that works.

So let's first do pip install gym. Great, so that worked. Now the second command is a bit longer. So let's go to the actual GitHub issue and copy and paste the command the easiest way to get there is just to go to Google and type in install. Open gym windows anaconda or something along those lines. So paste that in, and notice how it fails since I haven't yet installed Git. So we can install it by doing conda install git. Now let's try it again. Unfortunately this fails again because we need gcc which is a C compiler.

Now one way to get gcc is to do conda install m2w64-toolchain. But unfortunately I tried this and it also doesn't work. In fact I think this toolchain was installed already. So I tried quite a few things that didn't work. So in order to save you some time I'm going to recommend you only try this stuff on this page. If everything else doesn't work for you. What worked for me was to just grab the pre-compiled binary directly. Now in order to do that you want to go to

[unclear]'s GitHub repo directly. So that's this URL here: github dot com slash [unclear] slash atari dash py slash releases. Next you want to download the WHL file that matches your environment. So I have Python 3.6 on a 64 bit installation of Windows. So this is a file I want. Luckily we already discussed earlier in this lecture how to install a WHL file. That's just pip install and then the path to the file. So let's do that. Now we can test our installation by running a script that requires an Atari game.

So let's cd over to rl2 and then atari. And now let's run dqn underscore tf.py. Cool, so everything's good. Now the final thing we want to do for open gym is if you want to play a video or save a video you want to install FFmpeg. So to do that you want to type in conda install minus c menpo ffmpeg. Once you've done that you can go to the cartpole folder and type in python save_a_video.py, and this will run a script that will play the CartPole game, show a plot and then save a video. And of course you can also play this video by just navigating to the file and clicking on it.

So for now that's everything. If I need to add new libraries or updates to this lecture they will be appended at the end.

3. How to install Numpy, Scipy, Matplotlib, Pandas, IPython, Theano, and TensorFlow
===================================================================================

Hey guys. In this lecture I'm going to show you how to set up your development environment so that you can follow along in these courses. First let's talk about operating systems. The three big ones are Windows Linux and Mac. Most but not all of my courses are part of the deep learning series. Eventually the deep learning models we're going to build will become so complex that we will need specialized libraries like Theano and TensorFlow to implement them.

Now as of today Theano and TensorFlow are not officially supported on Windows. So if you are interested in deep learning you will discover pretty soon that there is not much you can do without a ton of work. Even working with non-GPU-enabled libraries like NumPy and Matplotlib can be a challenge but these are at least possible on Windows. If you really must use Windows and have your Python environment inside windows and you don't want to try the virtual machine method which I'm going to discuss next.

Then one good library I know of is called Anaconda. You can get Anaconda at continuum.io slash downloads. I can't vouch for this 100 percent because I haven't used it myself but I've known others who have found it at least usable. Now I'm telling you this from experience. I've worked with a ton of clients one on one and Python development especially when it involves the PyData stack is not easy when it's on Windows. The method I'm going to describe using virtual machines will work on most modern computers and as of right now if you want to do any deep learning stuff whether that be with Theano or TensorFlow, you cannot do this on Windows.

With that out of the way I'm going to quickly go over which courses I've released so far. Or plan to release in the near future that do not require Theano or TensorFlow. So it's possible to do on Windows with these in mind you can decide if you want to install a virtual machine or not. But I would highly recommend it because it's free and everyone can follow the same instructions. So we've got linear regression in Python logistic regression in Python which are the prerequisites to deep learning part one. Then we have Deep Learning in Python part 1, which is mostly NumPy and a little bit of TensorFlow.

We've got Easy Natural Language Processing in Python, Data Analytics: SQL for Newbies, Beginners and Marketers, Cluster Analysis and Unsupervised Machine Learning in Python, and Unsupervised Machine Learning: Hidden Markov Models in Python. This course is going to have a little bit of Theano in it. Next here are some courses that depend heavily upon Theano or TensorFlow or both. We've got Practical Deep Learning in Theano and TensorFlow, convolutional neural networks in Python unsupervised deep learning in Python and recurrent neural networks in Python.

As you can see a lot of interesting and complex stuff can be done in Theano and TensorFlow. All right so hopefully I've convinced you that using a virtual machine is a good idea. Windows is a great operating system but it tends to not be as developer friendly since it tries to be more consumer friendly. Note that if you're on a Mac this probably isn't necessary. You can just install NumPy, SciPy, Pandas, Matplotlib, Theano and TensorFlow using easy_install or pip.

Sometimes this stuff can fail depending on the many combinations of versions of each thing that are possible but usually just googling your error message will lead you to the right solution. on Stack Overflow. If you're on a Mac you can just do sudo pip install numpy scipy ipython pandas matplotlib and theano. Alternatively you can use easy_install, which might have a more recent version. You may need to use easy_install to install pip itself, which is just sudo easy_install pip.

If you want to install TensorFlow, just copy the command at tensorflow.org. It's just a pip install command that points to their custom installation location. I won't put it here since it corresponds to a specific version and that version may become out of date by the time you watch this. That is good news because the people working on TensorFlow are updating it all the time. All right so if you've made it this far that means you want to install a virtual machine with Linux on Windows.

Or that you're already using Linux and you want to know what commands to use to install these libraries. We are going to need two things to start for this tutorial. Virtual Box and a lightweight version of Ubuntu. I would recommend Xubuntu or Lubuntu. I'm going to use the 64 bit version of Lubuntu for this tutorial so download these first and then return to the tutorial. All right so now that you've got virtual box installed we are going to create a new machine with 64 bit Ubuntu.

So you want to hit New Type in a name for your machine and this stuff is already correct. I'm going to choose 2 gigs of memory. You can choose more memory if your computer has more memory. I'm going to create a virtual hard disk now I'm going to choose dynamically allocated and 8 gigs is good enough for this example. Right so I'm going to go to settings. If we go to storage you can choose the iso file that you downloaded. So I'm going to load up the Ubuntu ISO that you downloaded from [unclear], so hit OK.

And it started so it's going to take you through the installation of Ubuntu. So you want to hit install. All right, so Lubuntu is going to take you through some prompts. So you want to erase disk and install Ubuntu, and I'm not going to check any of these continue. All right. So once that's done it's going to ask you to restart. So just to restart now. All right now that you're in the machine what I always like to do if you notice how this window is too big for my Mac window you can make the inner window resizable by installing Guest Additions.

And this also lets you do useful things like cut and paste between machines. So you want to open a terminal you go to System Tools select LXTerminal. Now cd into that folder. So the correct command was sudo ./VBoxLinuxAdditions.run. Notice how there was something that failed in there. So we need to install GCC. So you want to run sudo apt-get update and then run sudo apt-get upgrade, and the next thing is you want to sudo apt-get install build-essential. Right, once you've done that

we can try to run VBox additions again, so that's sudo ./VBoxLinuxAdditions.run. All right. So everything worked this time so we're going to restart this machine. All right. So now the window is only as big as I want to drag it OK. So now we can install the actual data science stuff. So you want to open again LXTerminal, do a sudo apt-get update again. Now you want to install a long list: python-NumPy, python-scipy, python-matplotlib, ipython, python-pip, python-dev and python-setuptools. Yes.

All right so now that that's installed you can test it out. Can type in Python. So Python is open. Import NumPy, and NumPy's working. Import scipy. Import pandas: right, we don't have that yet; we will install that next. Import matplotlib. So we have everything we've installed so far. Now we're going to install pandas and Theano. So that's pip install minus minus upgrade pandas theano. All right. So now we've got Theano. The last thing we need is TensorFlow. To get this you guys want to go to the TensorFlow website and just grab the latest command since they're updating the package all the time.

So let's open the browser let's search for install TensorFlow. You take this code, copy paste it in here. All right. Now you've got Theano and TensorFlow. You can test them out: github dot com slash lazyprogrammer slash machine_learning_examples. So you need Git if you want to check out this code with it. So let's install it. All right. So let's run our clone command again. Let's try the HTTPS version. OK so this one works. All right. So you cd into machine_learning_examples, go into ann_class2.

So this has some introductory TensorFlow and Theano code. So just run python theano1.py, Since this does not require any data cool so it seems everything is working. Now let's try the TensorFlow example. So it's tensorflow1. All right, so you want to make sure you install the correct TensorFlow; you want the CPU-only version. Hopefully it just overwrites the other version without any trouble. So let's try the example again. Super. So now everything is working.

Now if you want there is a text editor that I highly recommend. It's called Sublime Text So you download you go to Ubuntu 64 bit, you save this and it will automatically be installed. All right. So now you have the exact same text editor that I use in my lectures. So you open machine_learning_examples, and this is all of our code.

4. How to Succeed in this Course (Long Version)
===============================================

Hey everyone and welcome back to this class this is a short lecture I like to give in each of my courses on how to succeed in this course. This is very important to talk about because you're learning a difficult technical subject. It's easy to get stuck or even worse give up because you're just not getting things. Maybe there are too many gaps in your knowledge so you can't connect the dots. Maybe some assumption you've made is incorrect. And keep in mind there is a lot of material in this course.

It can be overwhelming if you're new to this field of study and you're not familiar with the conventions and the typical patterns we use. Now if you've already seen this lecture in the past you're more than welcome to skip it if you remember what's in it and you're already using these guidelines. The first guideline is this. Remember that I want you to succeed. In fact that's why I'm giving you these guidelines in the first place. So if at any point when you're watching these lectures and you become confused just ask on the Q&A,

Also known as the discussion forum Typically I respond within hours sometimes even within minutes if I happen to be on the site and I see a notification. I answer any and all questions. So even if you think it's stupid just ask. Anyway one example I get from time to time is where do I get the code for this course. And of course my answer is typically Well it's in the lecture called where to get the code for this course. At the end of the day no one cares if your question was trivial or silly.

If it's something keeping you from progressing in the course I want to answer it now very rarely. I get people saying well I was so confused that I couldn't even think of the right question to ask, and this is where you have to take some responsibility for your own learning. You have to ask yourself what did the instructor assume I know that I didn't actually know. Maybe I can look into those things and that will help me formulate a question. Maybe there's some background knowledge I'm missing a lot of people like to have exercises to practice when they're taking a course the act of thinking of the right question to ask is itself an exercise.

It might not be the type of exercise you thought you'd be doing but in many ways this is more profound. This is an exercise that requires you to think and to change how you think and ultimately that is the best value you can get out of a course. Speaking of background knowledge this is one of the most important guidelines in this lecture. You may have noticed that in the course description I've listed some prerequisites or in other words things you should know before starting this course.

Now you might wonder why do I ask you to know these things. Why don't I just teach them in the course and while we do review some topics in this course it's not the focus. There is such a wide variety of students in this Course students from almost every country in the world. Students of all ages students of all backgrounds. What does this mean. That means what's review for one person is going to be totally new for another. Some people are going to tell me they don't know calculus.

Some people are going to be very far behind with their Python programming skills. But if we start teaching Python programming skills other people are going to say hey why are we doing Python. Isn't the topic of this course deep learning. And I tend to agree that we should stay on topic. So how can we reconcile this well it doesn't make sense for me to give you an entire computer science education in this one course because a lot of that would be irrelevant for a lot of people.

The only logical thing to do is for all of us to meet at a common meeting point. How is that point defined. Well it's defined by the course prerequisites. In fact they are so important that in certain instances I've listed the course prerequisites twice just in case you missed it the first time. And I'm also reminding you now for good measure. Now one pitfall is that people sometimes assume they know things that they don't really know. So if you took calculus 20 years ago and you got a C and you skipped class and the times that you did go to class you were sleeping well probably you don't know that much calculus.

But remember I want you to succeed. I want you to be able to learn this material. I can point you to resources where you can pick up this missing background knowledge. But the key is you have to ask. In some cases there are certain places where I'm not allowed to post certain links so we have to be mindful of the rules of the platform we're using. Now occasionally people ask me Well why don't you just teach a course for pure beginners. Why don't you teach these courses in such a way that they don't require lots of math and lots of prerequisites While I don't want to turn this into an easy beginner's type of course because for one that's not what I'm interested in personally.

And number two don't forget that this is State of the art stuff. State of the art generally isn't easy and if it were easy that would mean everyone is doing it. And if a thousand other people can do the same thing as you well what's a potential employer going to think. What are your chances of getting that job when all 1000 of you have the exact same skills. So we don't want skills that are easy to get. We want skills that are hard to get skills that put you at the top of your game skills that not many people have.

If I'm hiring someone I want the guy who stands out not the guy who says the same thing as everyone else. Finally the final guideline for how to succeed in this course. I mentioned earlier that there's a lot of material so much that it can be hard to keep track of. In addition to taking your own notes and doing all the derivations yourself how can you be absolutely sure you're understanding this material. I would in fact consider this even more important than the derivations.

Not everyone is going to be a pro at math so it's understandable if you want to skip a few steps. Sometimes it's possible to compartmentalize some concepts or delegate learning them for some other time but still understanding the high level picture and how it fits in with everything else. What you cannot skip is the implementation. Implementing these algorithms in code is the real test for whether or not you understand the material. And this is not about reinventing the wheel or that you shouldn't roll your own whatever because someone else out there can do it better than you.

That is a software engineering principle not a principle of learning in production. You don't want to write your own hash map or your own string class. And yet what do we usually do as an exercise in a typical intro to computer science class where we do precisely that. We implemented hash maps and we implement strings. And why do we do this. Because we want to have a better understanding of how these things work. If you make an assumption that's incorrect while your code is probably just not going to work merely using a hash map and using a string only gives you a very superficial understanding that's beginner stuff that's stuff everyone knows that's not stuff that's going to help you stand out from the competition.

And it's true that you'll never use your own homemade hash map of your own homemade string in any code you write. Unless of course you are a professional that focuses on that sort of thing. They'll probably be inefficient and they'll probably have bugs but that's OK because you're not doing it to make it perfect. You're doing it to learn. You'll notice that the general pattern that this course follows is that we always discuss theory and then we implement that theory in code.

So we're always going from theory to code implementing everything that we learned. If you can try to implement something before watching the coding lecture in the appendix I have a lecture called how to code by yourself. There goes much more in-depth into this topic along with multiple strategies for how to approach implementation exercises. So to summarize these are the guidelines I think are going to help you succeed in this course. Number one make generous use of the Q&A, even when you can't think of the right question to ask.

Number two make sure you meet the prerequisites to this course. If you're not sure what they are or you're not sure how, see guideline number one. Number three try your best. Implement everything we learn. This is the true test for whether or not you understand something. Remember that it's perfectly normal to get stuck once in a while I get stuck all the time when I'm learning. That doesn't mean I'm not smart. Nor does it mean the book or video I'm learning from is bad.

It means that there is a disconnect between what the author believes I knew and what I actually know and as a learner I do my best to close that gap a good skill to have is learning how to compartmentalize concepts. So here are the things I understand. Here are the things I don't understand. But here are the things I understand about the things I don't understand. And these are the holes. So you know what you're missing and you know where they fit and you can work to fill in those gaps over time.

One thing I've been doing quite a bit recently is adding review lectures to my courses. These are not meant to teach you everything from scratch, since that's going to take you a long time but they are meant to help you recall certain things you may have forgotten. So if you have an idea for a review lecture that you'd like to see added to this course please feel free to make a suggestion using the Q&A.

5. How to Code by Yourself (part 1)
===================================

Hey everyone and welcome back to this class this lecture is about how to write code independently when you're doing machine learning. You always hear me say that the first thing you should try to do when you learn an algorithm is to go and write it up in code by yourself before looking at someone else's code. For some students who are new to machine learning it's not quite clear how to do that. So this lecture is going to explain the thought process you should go through in hopes that it encourages more people to try to code by themselves.

I like to encapsulate this in the phrase when it's time to code you must code. So remember this whenever you see some code that demonstrates the concepts we learn in this course even if you don't fully understand what's going on Coding and copying examples from others helps you build muscle memory. Sometimes people act like they are going to learn tennis by reading a book about tennis. This is of course obviously not possible. You need to learn some things about tennis which are pure fact and reside in your brain as conscious facts.

But then you have to go out and practice those concepts. On the tennis court once you've exhausted and mastered everything you know so far then you can learn new techniques. So you have this continuous cycle of learning new techniques and then practicing them. Why is this. Because learning the technique as pure fact doesn't mean you truly understand it. Practicing the technique helps you think about the technique from a different perspective. Practicing again and again leads to new understanding to learning in the subconscious which is muscle memory.

You must go through the cycle. But some students naively think they're going to read an entire book about tennis and then be a tennis master the first time they try playing. This is very common especially when all you really need to do is sit there and watch a video and no one can force you to type. A lot of people don't even think to try. So just remember this whenever you see code when it's time to code you must code. First we're going to talk a little bit about why you want to code by yourself.

A lot of the time what an algorithm does or how it works isn't quite clear the first time you learn about it. Every individual will have their own unique background so they might be familiar with the patterns and know exactly what to do. While some individuals might have questions that no one else has. Sometimes you gloss over details because you assume you know what's going on when really there are important things you're not considering. So this is how trying to code by yourself can help you coding by yourself forces you to think about each and every detail.

It forces you to think line by line. You have to be familiar with the data types and the shapes of all your variables and they all have to fit together properly. Kind of like Lego blocks as an example. You know that in order to do element wise matrix addition both matrices have to have the exact same shape. So if you find that they are not the same shape then one of your previous assumptions was incorrect. So you should go back and correct it Lego blocks have to follow a specific set of rules in order to fit together properly.

If you make incorrect assumptions about how Lego blocks fit together and you try to join them it's not going to work without trying to build things by yourself. You will never discover these details. Let's now talk about how to code by yourself. Consider the supervised machine learning scenario. We know that we're going to have some inputs and some targets and we want to try to make predictions from the inputs that are very close to the targets we typically call the inputs X and the targets y.

Sometimes we call the targets t. But for the purpose of this lecture we'll call the targets y. Now this next point is a key point. It doesn't actually matter what X is and what Y is. It doesn't matter if you're looking at an e-commerce dataset and the columns of X might be time on site time of day. How many pages the user looked at. And so on. You could just as well be looking at a dataset of X-ray images where each column is the pixel intensity of an image.

This is the key point. We say all data is the same. When we do linear regression we don't have different kinds of linear regression for e commerce and x ray images linear regression is the same algorithm no matter what your dataset is. So we say all data is the same. Theoretically I could give you a dataset of Xs and Ys and you could train a classification algorithm on it without me even telling you what the x's and y's mean. You should get very comfortable with this idea.

Sometimes people say well this isn't practical because I want to do concrete examples but that's because they're not thinking intelligently. In fact this is the most practical thing we can do because it means everything we learn we can apply it to any dataset that exists. It means that I can train a model on an e-commerce dataset but I can also train a model on an online advertising dataset without learning anything new at all. It's truly the greatest form of lazy programming.

Learn something once and apply it to every industry. One great consequence of all data is the same is that there is an unlimited amount of practice opportunity for you. You can download datasets from Kaggle from Google from Wikipedia from Amazon or from anywhere else and try the algorithms you learned what this means is let's say you have a dataset you care about more than something we do in class. In class we have to use datasets that everybody can understand.

For example text and images everybody should know what text and images are text and images are just fundamental data types. On the Web you probably don't even think about the fact that text and images are data. Because it's so trivial. In any case we work with text and images a lot. Because everybody understands them. But let's say you're a biologist and you know about DNA you find DNA and genomics really interesting. So you want to use the algorithms we learn on that.

Well that's great and you should totally do it. Remember all data is the same. So all you need to do is convert your data into the appropriate Xs and Ys to plug into our machine learning algorithms. The downside is we most likely won't talk about DNA in class unless it's a very simple example because most computer scientists are not biologists too. So they don't know what DNA is. They don't understand the specifics. So an example wouldn't make much sense to them.

This as opposed to text and images which make sense to everybody. Same goes with any other specialized field like finance computer networking cosmology and so on. So now we can start off from the right place to talk about supervised learning. We have our Xs and we have our Ys. What do we do with them in supervised learning? We know that there are two main things we want to do: we want to do training and we want to do prediction. In scikit-learn all the models have the same API.

It doesn't matter if you're doing a logistic regression or decision trees or random forests, all supervised models in scikit-learn have the same two functions fit and predict fitting a model is just a synonym for training a model. If you don't believe me you can go look at the scikit-learn documentation yourself when you're learning about supervised machine learning what you're really learning is what goes inside these two functions. What are the parameters and how are those parameters learned.

That's really what all supervised machine learning is filling in these two functions. taking this perspective is going to give your code structure and it's going to make things much easier to visualize in your head. Let's now do a simple example to solidify this idea and this example I'm going to give you an algorithm and you will implement it in code. There are two key points I want to make before I give you the algorithm. First, I'm not going to give you much intuition about how it works.

Second I'm not going to derive the theory behind why it works. The reason I want to mention these two key points is that you should realize you don't need these two pieces of information in order to translate pseudo code into code. A lot of time these three concepts intuition theory and implementation work to reinforce each other. The reason I'm focusing on implementation right now is because it's the one people most often miss, or think they don't need at all.

When really it's an extremely important part of the learning process. OK so the pseudo code is as follows. In my predict function as you already know I'm going to take in some input data X my predictions will be y hat equals x times w. You might already recognize this as linear regression. However forget what you know about linear regression and pretend that this is just some formula I gave you. What I can tell you is that we are creating some kind of regression model.

It should be clear from this equation that the parameters of the model are contained in this vector of weights W. I would probably also tell you that w is a vector. That's the same size as the number of features in x. Of course this must be true in order for the matrix multiply to be valid. This acts as kind of a sanity check so you can make sure everything is making sense. In my fit function I want to perform this loop some number of times since we know from the previous slide that the parameters of the model are contained in W.

then it should be clear that inside the fit function what we want to do is update w. Not surprisingly that's what's happening here. Another good sanity check now because you're already familiar with linear regression. You probably already recognize this as gradient descent. Again I want you to pretend that you don't know that but what do you know. You know that iterative algorithms are common in machine learning and that gradient descent is among the most common.

You could probably infer that this is some form of gradient descent but you don't need to know what it is in order to write it in code. What else do we know. You know what a for loop is. And you know how to write one in Python. You know that x is an N by D matrix containing the input data and that y is an N-size vector containing the targets. You know that y hat is an N-size vector containing the predictions. You know that w is a vector containing the model parameters and you know how to add subtract and multiply these objects so we can write this algorithm without even knowing how it works.

Of course a lot about how it works can just be inferred from this formula. Here is what you don't know. You don't know the number of times the loop is supposed to run. You don't know eta, the learning rate. This is completely fine. You can't let this lack of knowledge stop you in your tracks. The truth of the matter is there are going to be situations where you're not told the exact numbers to plug in. In many cases the answer is going to be it depends on the problem.

The important thing is you have to get used to the idea of trial and error and you have to make educated guesses based on what you already know. So what can you do when you know that the learning rate is supposed to be a small number. How small it depends on the problem. Typically it's a number less than one like 0.1. If that doesn't work you might try lowering it. Typically we lower it by factors of 10. So for example the next learning rate we would try is 10 to the minus 2, 10 to the minus 3 and so on.

Typically in machine learning whether you're looking at a supervised or unsupervised algorithm there is an associated costs or objective function that you're trying to minimize. Let's suppose I tell you it's squared error, which is typically what we would use for regression. Well now you have a way to choose the number of iterations of the loop and the learning rate. How do we do this. So inside your fit function you would plot the cost as a function of iteration.

I always recommend doing this no matter what algorithm you're looking at. In general you always want the costs to converge. The pattern you typically see is that there is a steep drop at the beginning and it slowly flattens out as the number of iterations increases to choose the number of iterations you want to stop when the curve is sufficiently flat. You might recognize this as a diminishing return scenario. The returns diminish because at the beginning we reduce the cost by a lot in just a few iterations.

At the end we can do a lot of iterations but we reduce the cost by almost nothing. An alternative is you could use a separate validation set and stop when the validation cost increases. But that is not the focus of this lecture. Unlike the training cost the validation cost is not guaranteed to decrease at every round because that is not what we are minimizing with respect to. You can also use the same plot to help improve your learning rate. If the cost explodes or becomes not a number your learning rate is probably too high if your costs converge too slowly.

You can try increasing your learning rate. So what does your final code look like. Well we know we want to create a class with at least the predict and fit functions. You don't have to use the class but I find that it encapsulates the code nicely and provides useful structure. Notice that once you have the algorithm in math there isn't much work to convert it into NumPy code. You know how to do matrix multiplication you know how to add you know how to subtract.

These are basic arithmetic operations that I'm sure you know already. If you don't know how to do these in NumPy then I have a completely free NumPy course, on the NumPy stack, that you can take. Here is the second part of the code where we actually create an instance of the class and then use it. I've also included the squared error cost function just for completion sake. What's cool about this template is that it doesn't really change from one algorithm to the next.

The structure is basically always going to be this way at least for supervised learning and unsupervised learning. So as we discussed before it doesn't matter what algorithm you're implementing whether it be linear regression logistic regression a neural network and so on. They always have the Predict function and the fit function and learning what goes inside these functions is equivalent to learning the algorithm. So in fact one way to begin coding is to start with just this boilerplate code and then fill in the blanks.

6. How to Code by Yourself (part 2)
===================================

This is what is known in software engineering as test driven development or TDD in test driven development. We start by running tests because number one your code should always have tests and number two writing the tests first forces you to think about how you expect your API to work. And it allows you to make sensible design decisions without being distracted by implementation details. So you see how this applies to every machine learning algorithm not just linear regression in a lot of my older coding videos.

I unfortunately decided to just write the code straight through. This helps some people but it's not ideal for others. In addition the coding videos will appear without warning. Generally the lectures appear in the same pattern. First we do theory and then we do the corresponding code. It pretty much always works this way. So after the theory lecture you can be pretty sure we are going to implement that theory in code soon unless it's so simple that it can be an exercise.

Now to avoid treating everyone like they're in kindergarten, I don't have videos telling you that it's time to code. You're proactive and independent adults. So when you learn some theory you already know that it's time to try to put that into code by yourself. Sometimes you might get stuck and have no idea what to write in code or what the dataset is. In that case it's fine to watch the next coding lecture but don't watch it all the way through. Watch just enough so that you know what the general idea is and what we're trying to accomplish and then try to finish the rest yourself.

Now let's say you've watched just enough so that you know what we're trying to do, you know the theory but you still can't complete the code. At this point you may want to revisit the theory lecture to make sure you really understood each part. Failing that you may want to try and get clarification on a discussion board. Failing that you may want to look at external resources as well. Sometimes you might be missing some important computer science background that I've assumed everyone already knows.

That's perfectly fine because everyone has a different background. It's highly encouraged to do your own research and this is also perfectly normal. It's not a bad thing it's a good thing Ask any good university student if this is what they do, and they'll tell you that they do it all the time. This builds a level of mental toughness and initiative taking. That's important. If you want to learn this stuff. There is a lot to learn and I myself am still learning new things every day.

So let's say you've re watched the theory lecture. You've looked at some external resources on the theory and you still don't understand how you would put it into code. Well at this point there are some great exercises you can do. Watch the coding lecture or look at the full code on GitHub. Go through it and make sure you understand each line. The next step is without looking at the code again. Try to implement it yourself. This by itself is a great learning tool.

Many of the algorithms I've learned. I didn't understand them the first time I learned them by looking at someone else's implementation and dissecting it. I looked at each part and I asked myself which parts did I get right and which parts did I get wrong. This helps you understand the mistakes you were making previously. The cool thing about implementation is it works backwards to go from theory to code but thinking in the reverse direction the code actually helps us understand the theory better.

Also I always say that if you can't implement the code then you don't understand the theory. So if you can learn the theory 50 percent of the way try to implement the code look at an existing implementation and then finally get it working. Then you can be guaranteed that you now know more than just 50 percent of the theory. The active coding helps you understand more of the theory than if you had just learned the theory by itself. So implementation helps you understand the theory but it also helps you understand the intuition as well.

Intuition is a tricky thing. In fact I would go so far as to say it's a trap in many or maybe even most cases. Intuition is built on experience. That means deriving the theory from first principles or in other words deriving the theory from facts you already know to be true and from implementation. Students often want to hear intuition from people with lots of experience. But the problem is that this intuition is built on hindsight. Intuition is often both the first thing and the last thing you want to focus on.

You want to have a little bit of intuition at the beginning so you have some general idea of what you want to accomplish. Then after you learn the theory and implementation you can reflect on the details and summarize them at a high level. This is real intuition built on hindsight and experience the big mistake beginners make is that they read some intuition written by someone else who actually has experience when they themselves do not. From an outsider's perspective it's hard to tell the difference.

Why is that. Well if the beginner can regurgitate the same high level ideas as the expert then it would sound like they are also an expert when in fact they are not. There are unfortunately too many courses out there that do this. They want you to feel good that you learn something and they want to avoid you having to do anything too difficult. And because you can repeat the same high level intuitions it actually sounds like you're an expert. So this is why I call it a trap knowing intuition not only makes you feel like you know something.

It also makes you really confident about this fact. And then because your ego wants to maintain this confidence you'll start making crazy statements like the theory and implementation are not important because you already understand the intuition. But as you know this is completely backwards. Let's summarize this lecture since that was a lot of information to take in. Remember this lecture is all about how and why you should code by yourself first we talked about why this is because it ensures you are thinking about the details and filling in the blanks using your own pattern recognition skills.

It ensures you don't just assume you know what's going on but that you actually know what's going on. There's a big difference especially if you're the type of person that likes to assume you know everything. Next we talked about how we talked about how all data is the same and it doesn't really matter what domain or industry your data is from the same algorithms all apply. Next we looked at the interfaces to the algorithms which are also conveniently all the same.

So we have a kind of mix and match type of scenario where we can input any kind of data into any kind of model. For example you can use linear regression with financial data or you can use a neural network on ecological data. All data is the same and all models have the same interface. Next we talked about a strategy for how to actually apply this. You've probably already seen that we always alternate between theory and code. First we discuss the theory and then we implement that in code.

Sometimes you might have to go back and revisit the theory or sometimes you might have to look things up on the Internet. That's perfectly normal. This is pretty much the day in the life of a university student. We're trying to build the same level of mental toughness and initiative taking in this course. So the strategy is stop after you learn the theory and try to code yourself. Sometimes you need a little more detail so you might want to watch a little bit of the coding lectures to see what's going on and then try to implement the rest yourself.

If you can't get it by yourself then maybe try watching the whole thing or looking at the expected result and then trying to implement it from memory. This by itself is a great learning tool because it allows you to ask yourself what did I get right and what did I get wrong. So you can understand the mistakes you were making. Finally it's important to understand the difference between intuition theory and implementation and how they reinforce each other.

It's important to not fall into the trap of only understanding intuition written by someone else and then assuming that this equates to actually understanding everything. In many cases it's not about waiting for someone to tell you some nice phrases that trick you into thinking you understand the intuition but rather you should seek intuition by working through the theory and the implementation. And lastly don't forget when it's time to code you must code.

8. Is this for Beginners or Experts Academic or Practical Fast or slow-paced
============================================================================

Hey everyone and welcome back to this class this lecture is designed to answer some common questions I get about how difficult this course is and where it fits in terms of academia the professional world and its practical applicability. So rather than answering this question individually over and over again it seems like a better idea to make a lecture about it and answer everybody at the same time. A lot of people become confused because this is their first machine learning course and they just don't know where it fits in the grand scheme of things.

So is this course academic or practical and is it for beginners or experts is it fast paced or slow paced. I'm going to answer the second question first. Is this course for beginners or experts. Interestingly the problem with this question is a problem for machine learning too. Let me explain why this question is itself problematic. One of the challenges in natural language processing is that of ambiguity when someone says some words. The problem is those words can mean multiple things and it just so happens that I have some courses on NLP.

So this is a problem. I think about often. So how does that apply here. Well when we use the words beginner and expert we have to ask a beginner from whose perspective and expert from whose perspective for some of you you might think that a beginner is a random person you take off a street who knows nothing but even that is ambiguous. There are people out there who do not even really know how to use a computer. Beyond turning it on and checking their e-mail and browsing the web there are people out there who are pros at Microsoft Office so they know how to use a computer and make a Microsoft Word document or a spreadsheet.

But they've never done any programming before. There are people out there who are very good developers and have lots of programming experience but they have no idea what machine learning is so all of these people are beginners in some way. But each of them would require a vastly different amount of work to prepare for this course. It's the same situation with experts. Most people consider anyone who knows more than them to be an expert. But of course how much you know and how much some other person knows is relative.

If you know how to plug and play into scikit-learn and nothing else you might seem like an expert to someone who only knows Excel but you'd seem like a beginner to someone who's read Bishop's pattern recognition and machine learning book. So just to finalize our answer to this question is this course for beginners or experts. This question is misinformed to begin with, because beginners and experts are not well-defined terms. Instead we have to go back to what is the specific skill set you need before starting this course.

And of course that's defined by the prerequisites which are listed in the course description. So precision is the key here. We want to know what is the precise list of skills that I need before taking this course. This is much better than ambiguous terms like beginner and expert Another matter is that people are going to measure their own skills differently. That's a much tougher issue to deal with. Sure I can say you need to know Python coding before starting this course but you can be sure that there's a big difference between someone who just learned hello world and for loops versus someone working at a big financial institution.

Now even in those big financial institutions there could be big gaps in performance even within your own team. There can be big gaps in performance. I've seen guys who have been working for 15 years do worse than guys who've been working less than one year. So even if I say you need to know Python coding there can be a lot of variation in skill among those who consider themselves good at it. A similar situation happens with deep learning. I can say you need to know how neural networks work but there's a big difference between someone who can code them from scratch and has experience using them versus someone who just watched some online animations for a few hours.

If you had to bet on who knows neural networks better, Who would you pick. So to really answer this question we have to turn to the Course itself. If I say you need to know Python coding and you claim that you do but you don't understand some Python code in this course then simply put your Python coding skills are not yet up to par. So you have to improve your Python coding skills by asking questions on the Q&A and taking the appropriate steps to cover your gaps.

Quite often I get people who are just too confident in their own abilities when unfortunately the reality is there is a huge discrepancy between what they think they know and what they actually know. What's funny is these people sometimes say this course requires Ph.D. math I assure you there's absolutely no math in any of my courses that requires a Ph.D. or that only a Ph.D. can understand my courses contain only undergraduate math at most. Sometimes people even claim to have a Ph.D.

and then claim that it's still too hard. Which is funny because that essentially invalidates your entire Ph.D. the entire point of a Ph.D. is to turn you into an independent researcher. And so if you're supposed to be at the level of doing independent research but you can't understand some undergraduate math Well that's not very good. Essentially what it boils down to is people are really trying to say everything. I don't understand it's not important. Everything I do understand is important and therefore everything you say that I don't understand.

I don't need to know. You can see why this thinking is dangerous. If you truly believe that everything you do not know is not important then you'll never learn anything new. Now this brings us to our third question is this course fast paced or slow paced. And I think you can see where I'm going with this. This is yet another example of ambiguity. Fast paced to whom whether it's fast paced or not depends on which person is taking the course. So if someone is well-prepared then things will be just right.

If someone already knows most of these topics then it will probably be too slow. If someone chose not to prepare for the course or they have an inadequate understanding of the prerequisites then it's going to be too fast. So I expected you to know something and you didn't. Then you have to look it up. Which is going to make the course feel like it's going too fast. So here is the real test. If I say something depends on calculus or probability, and you claim to know calculus and probability but you don't understand the thing that depends on calculus and probability.

You have to ask yourself honestly do I really understand calculus and probability. Or did the instructor invent his own kind of calculus and probability that I don't yet understand. Well of course that's not very likely. It's most likely that you thought you understood calculus or probability but you really don't. Now onto our initial question what kind of course is this. Is it academic. Is it for professionals. Is it practical? To understand this, You have to understand where machine learning is usually taught and how it is usually taught Firstly machine learning is usually taught in upper year computer science and engineering programs in university and college.

So these are students who already took Calculus 1 to 3 linear algebra differential equations probability and statistics discrete math programming and possibly more all in their first two or three years of college. So by the time they get to third and fourth year they know all this stuff and they're ready to apply it. So a typical academic course might cover a whole library of machine learning algorithms. So you might learn K nearest neighbor logistic regression K-means clustering, PCA and so on all in the same course typically you cover one algorithm per lecture which is about two hours.

Overall you might have something like 12 or maybe 20 of those lectures in a term and by cover I mean mostly via math geometry and derivations. These courses don't typically have you at your computer doing programming work if you do end up doing programming. It's usually part of a lab assignment which is actually just a very small part of the course compared to the rest. So it's mostly theoretical dealing with equations solving equations reasoning about equations.

Those equations typically involve probabilities and information theory. So you have two hours to go through the theory for one algorithm and then if there is coding involved which there usually isn't. You do it on your own time. The lectures themselves didn't involve any coding but there's an even bigger problem with these academic courses and what is that what happens is that the grades turn out to be very low out of 100 percent. The average might be around 25 percent or up to 40 percent and you might think wow so everyone fails and of course that's not the case since everyone gets shifted based on the average.

So what is the real problem here. A lot of people ask me Well why don't you cover every machine learning algorithm in one big massive course and just call it machine learning. Well the answer is that if you tried to do too much you only end up understanding 25 percent of the material which I think is clearly demonstrated here. And as they say the proof is in the pudding. If you look at these courses where students are trying to digest 10 different algorithms at the same time what is the result.

The result is they don't understand any of them. If you try to understand too many things you end up understanding nothing. I take the perspective that if you're going to take a course you should aim to understand 100 percent of the material each course is broken up into appropriate levels based on how difficult they are. And by topic. So for example you can typically take Calculus 1 which focuses on differential calculus calculus 2 which focuses on integral calculus in calculus 3 which focuses on multivariable calculus.

You will never learn all of these in just one huge course called math because that's just too much stuff to understand all at once. I want you to understand 100 percent of the material even 50 percent or 75 percent is not good enough in my opinion. If you only understand 75 percent of the material and the next course depends on the 25 percent that you didn't understand well then you're not going to make it to the next level. Now let's look at the opposite end of the spectrum.

What most people might consider to be a practical course I don't consider these to be practical courses. And I'll explain why later but I use the word practical here in quotes since that's what some of the more beginner students will refer to them as. So how does a practical course typically proceed. Well first you were never really taught how the algorithms work other than at a very high level you might learn how they work by way of analogies and metaphors.

So for example suppose you're learning about gradient descent. Well the instructor might relate this to a ball rolling down a hill. Now some beginner students they might conclude that I understand a ball rolling down a hill. Therefore I understand gradient descent but they neglect to understand how to take derivatives. They neglect to understand how to choose a good learning rate and most importantly they neglect how to implement gradient descent in code.

So it's totally wrong to assume that just because you can visualize a ball rolling down a hill that you understand gradient descent. Why? Well the problem is everybody can imagine a ball rolling down a hill. Your grandparents who can't even turn on a computer can understand a ball rolling down a hill. So don't equate understanding an analogy to understanding the real topic. So what's the next thing these practical courses do. The next thing they usually teach you is how to plug into an API or in other words make use of a library.

Someone else wrote. This is also not ideal. Typically this involves just two or three lines of code. You have to wonder if machine learning just boils down to two or three lines of code. Why is it such a big deal these days. Why did it take decades for people to realize its usefulness. And of course the answer is that there is much more to machine learning than just these two or three lines of code. When you use a deep learning library like Keras you're not doing deep learning.

You are using a deep learning interface. You're simply programming. It's more accurate to say I can program with deep learning libraries, rather than saying I actually know deep learning but some of you might say well that's all I really want to do. All I need is an API and for the API to give me an answer I don't care about how it works. But then here is where you run into trouble. Recall in addition to all data is the same,. We know that all machine learning interfaces are the same.

So the question becomes which API do you choose. If they're all the same how can you make an informed choice about which one to use. Well the reality is if you don't know how these things work then you can't answer this question. This is why some of these so-called practical courses can cover 20 algorithms in the same course because they never actually talk about how the algorithms work. Since the API is the same every time it's very easy to just do the same thing 20 times and then not bother with the details.

So this gives people a lot of confidence that they were able to do the same thing 20 times but it's dangerous thinking because you don't realize you really only learned one thing. You just repeated it 20 times. So how about when it comes to the professional world. Sometimes people tend to believe that in your profession you'll be leaning more toward the practical end of the spectrum where you don't really need to know how a machine learning model works.

You just have to know it's API but what it really comes down to is what your job actually is. If you are a regular everyday programmer and you just want to see how a machine learning model might perform on your data then you're going to use a pre-built library most likely. That's just the two or three lines of code I referenced earlier. However that does not mean you don't still have to conform to best practices. Make sure you're not mixing your test set with your trainset make sure you doing proper validation and so on.

And when it comes to tuning your model then you have to be able to dig down into the details and see which hyperparameters are possible to change and which are likely to have the most impact. So only knowing how to use an API is only going to get you past the first stage. You can plug in your data and at least your code is the right syntax and doesn't crash. But of course your code not crashing doesn't necessarily mean it's right back on the other end of the spectrum you have programmers and scientists whose sole job it is to do machine learning.

These guys are machine learning experts. They know the math inside and out and have a full computer science education and so to even be able to communicate your ideas effectively. You have to be comfortable with the theory and not just how to plug into an API with two lines of code. These scientists are building custom models really digging down into the math to not only use but invent new things and to be able to invent new things. You really need to know the math very well.

And so if you're on a team like this you can't just know how to write two lines of code. Your skill set has to be far beyond that. So your theoretical background has to be very solid. If you want to be able to communicate effectively with other scientists now a lot of people say well I don't ever want to be a scientist so I don't really care how these algorithms work. Unfortunately that's a very bad attitude to have in the workplace. Suppose for example I'm running a business now an employee of mine he wants to show off and say he's learning about machine learning.

He says oh I'm taking this machine learning course online therefore I'll become a machine learning master. But his approach to machine learning is to learn as little as possible. He says he doesn't care about the math. He only wants the practical stuff he only wants to know the bare minimum. He tells me he doesn't care how it works. He's just going to plug into some API because that's what his buddy told him he could do as a business owner. I really don't want this guy working for me.

I run a business that sells something and the life of the company itself and the livelihoods of the employees all depend on our products being the best they can possibly be. So if someone comes to me and says I don't care about being the best. I just care about doing the bare minimum. My response is I don't want that guy on my team. In fact he should be fired. So be careful if this is your approach to machine learning. No business owner wants to hear that your approach to the business is to do the bare minimum and to put off some math because you think it's too hard.

That's a scary prospect for a business owner. Now if we go back to our original question maybe you've realized we haven't answered it yet. What kind of course is this. Well you can think of it as a marriage between these approaches. We want to cover all the math and derivations because that's very important. If you want to be able to communicate effectively with other scientists to be able to debug your code effectively and to be able to invent new approaches this is also what we mean by machine learning we mean really knowing machine learning and not just programming with an API.

So the theoretical background is very important. At the same time we're not going to introduce 20 different algorithms in the same course because unlike a typical academic course where you can pass just by understanding 25 percent of the material in this course is structured in a way that if you have any missing gaps it's going to be impossible for you to move on to the next stage. But academic courses don't contain much coding if at all. So in this course every algorithm we learn about will be implemented in code.

My motto is If you can't implement it then you don't understand it. You can pretend to understand it and when you talk about it you might sound like you understand it but implementation is the true test. It's like a math exam rather than writing an essay. When you write an essay you might be able to fool the teacher into thinking you understand something but in a math exam either your answers are right or your answers are wrong. In this context either your code works or doesn't.

It's very clear cut when it comes to practicality. We cover that too. We demonstrate our algorithms both on real world data like text and images and we demonstrate our algorithms on two dimensional datasets so that you can visualize what an algorithm is doing. Both of these are important Text and images are quite possibly the most practical data. There are some billion dollar companies exist and thrive because of those capabilities 2-D datasets are critical as well because as humans that's the only thing we can see.

But at the same time we don't try to pull the wool over your eyes and pretend like you need 20 different datasets to practice on. Instead we learn something much more valuable how to use an algorithm on an infinite number of datasets because we are able to abstract the idea that all data is the same. Remember that all the computer sees is a list of numbers. It doesn't know that those numbers represent height measurements or an image pixel. And of course by experiencing both ends of the spectrum both the theory and the implementation and then finally plugging data into your model that's going to make you very well rounded professionally to conclude this lecture.

I want to pose a final question. How does all this knowledge help you. Why does understanding the approach of this course make you better at machine learning in general. Well my hope is that this gives you a very high level bird's eye view of the landscape. You can see the different approaches people from different backgrounds academic people typically don't see what other nonacademic people are doing and those people who hate math typically don't see what people who love math are doing so with this bird's eye view you can see everybody.

If you're learning machine learning, it helps you understand who am I competing with when I apply for a job and what kinds of jobs are out there and what would be adequate preparation. If you're hiring for a machine learning team it helps you understand the different backgrounds of individuals. You have to compare to one another to understand their strengths and weaknesses and what they bring to the table.

9. Where to get discount coupons and FREE deep learning material
================================================================

Hey everyone and welcome back to this class. So one question I get very often is when are you going to release your next course. And when are you going to do your next promotion. The best way to keep track of when I'm releasing courses is to sign up for my newsletter at lazyprogrammer.me. I'm always going to announce things here first. So if you want to be first. This is the place to be. I also give out a ton of free material on my newsletter. So you want to make sure you're signed up for it.

I also release coupons on social media. So you want to make sure you're following me on my Twitter. My username is at lazy_scientist. Another place I post things a lot is on my Facebook page. So if you want to follow me on there as well that's facebook dot com slash lazyprogrammer.me. I'm on various other sites as well including Pinterest, YouTube, Vimeo and so on. So if you're already on those sites just look for me and you'll probably find it so aside from coupons and announcements.

A very good reason for you to be following me on all these channels so that you can get your hands on an exclusive free material. A lot of people make requests like for example they want to learn about time series, or they want to use neural networks for regression. They want to see a TensorFlow implementation of some neural network architecture. If you're waiting for me to add lectures on these topics it might take a very long time depending on when I can get around to it.

But it's a lot easier for me to write some code and write up a short tutorial. If I do that there is a good chance I'll release it as free exclusive material. But these are time sensitive which means I'll offer it for a short period of time and then it will be taken away forever. It's a thank you for being signed up. So if you're not signed up you won't know and you won't be able to access the material. Finally a lot of people are interested in coupons.

If you want coupons just email me at info at lazyprogrammer.me and I'll send them to you for whatever course you ask. You don't need to wait for a specific promotion or anything. Just email me personally and I will send you coupons.

10. Python 2 vs Python 3
========================

Hey everyone and welcome back to this class this is a short lecture to explain that you are free to use whichever version of Python you want in this course. Just one side note before we begin. While I've updated all the code in the repository to work with Python 3 you still need to git pull to ensure that you have the latest version. I know that some people fork the repo on GitHub, but I strongly recommend not doing this as you won't get the latest updates as easily if you do have a fork.

Consider just getting rid of it or at least make sure you pull the latest changes often. A lot of people consider Python 3 to be the new version of python and therefore it's the one everyone should use. But that is a very limited perspective. First Python 3 is actually not that new. In fact at the time this lecture was made, 2018, Python 3 is almost 10 years old. In fact Python 2.6 was released at the same time as Python 3. So Python 2.6 and Python 3.0 are actually the same age.

Some people think that because 3 is a bigger number than 2 that means we should use three. Of course you can see why this is a somewhat superficial way of reasoning. The bigger issue is this. If you join a large company using Python today and they built their technology stack many years ago they are probably using Python 2. And if you're in a large company it's not easy to just recreate your entire codebase. That might take months or years of effort.

No reasonable company that makes millions of dollars per day is going to halt their operations just so they can switch Python versions consider your choices. If you were a manager or a business owner you have a list of things to get done. Your clients want these things done and they're going to pay you lots of money to get them done. So if you have a choice between your engineers working on something that will make money versus working on something where you not only get paid no money but that actually costs you money because you have to pay the engineers to do the work which are you going to choose.

Most people I know would choose the option to continue making money and so for better or worse a lot of folks are still using Python 2. That means if you join such a company you'll be forced to learn Python 2 syntax. There will simply be no way around you having to learn Python 2. At the same time, The differences between Python 2 and Python 3 are usually trivial. For example instead of print with a space after it print works like a function so it has to have parentheses.

Another example is that we use range instead of x range which both return generators rather than lists. In Python 2 range returns a list which can be inefficient. So we try not to use that when we're using Python 2. In Python 2, division using a slash can do different things depending on what its arguments are. So for example if both the numerator and denominator are integers then the result will be an integer. But if at least one argument is a float then the result will be a float.

This is the same way division works in C-style languages so it's pretty typical behavior. In Python 3, a slash always does float division. So even if your numerator and denominator are both integers the result will be a float. If you want to do integer division you have to use a double slash other examples are given on this page on my website. lazyprogrammer.me slash python 2 to 3 tips. Of course, Aside from these things there are a lot more less frequent discrepancies you may come across.

So if you come across something that doesn't work you're encouraged to use the Q&A, since that is the best place for you to get help. However you most likely won't need help since the changes are trivial. 99 percent of the time. So there's no need to give up. If you see that the code you're working with is for Python 2 and not Python 3. Most likely just a few lines need to be changed as per the error messages you get and you'll be up and running in no time.

11. What order should I take your courses in (part 1)
=====================================================

Hey everyone and welcome back to this class in this lecture I'm going to answer a question that I get pretty much multiple times per day and that is what order should I take your courses in. This is a great question and it's something that even I have to think about sometimes. What is the best way to learn all this stuff. So I think that what you'll find is this ordering makes a lot of sense in that we're always building on skills we learned before. So it's just like learning calculus first you learn Calculus 1 then you learn calculus 2 which is kind of the opposite of Calculus 1.

Then you learn calculus 3 which expands on the ideas from both Calculus 1 and 2 and then from there you can go on to even more advanced topics like probability. So this is a process based on skill building. Now it's important to keep in mind that this lecture is not just about my courses and how to navigate them, although that is the question I'm answering since that's a question I get multiple times per day but this is also a lecture on how different machine learning topics are related and what depends on what else.

So even if you end up not taking any of my courses it doesn't change the fact that these topics are still related to each other in these ways. So in some sense this lecture isn't really about my courses at all. It's a general lecture about how different types of machine learning models are related and in what order you might want to learn them from a skill building perspective. Now I want to show you this stuff in a visual way. I've actually set up a web page where you can go to and look at the chart I made for yourself.

So what I want you to do is go to this website, deeplearningcourses.com. Now I want you to click on the catalog link and from there you want to click on the click here link. So this brings us to the course order web page. So at the top you have sort of this linear chart right it's just one course after the other after the other but this is not really what I want to look at in this lecture. This linear chart gives you a basic overview but it's not ideal.

The reason is the relationships between courses are way more complex than this. Sometimes one course gives you the skills you need for two other courses. Sometimes there will be a course that's so complex that it depends on multiple different courses. So this is the perfect opportunity to use a graph. So if you scroll up at the top you can use this link to just jump down to the bottom and we have this graph where you can see the dependencies between each course.

So what I'm going to do is I'm going to go through each link in this graph and explain to you why it exists and why it's important. So let's look at the SQL course first since that has no links. So it might show up in the middle so you can just drag it out to the side. That's the coolest thing about this graph because you can just pick stuff up and drag it around. It's very interactive. So SQL has no links; this isn't a prerequisite to any other course nor is any other course a prerequisite to it.

It is standalone. You can take it at anytime. Next you'll notice that there are courses that have no links going into them. So for example the NumPy course. this is because none of my other courses are prerequisite to this course. This course was just designed to give you a basic understanding of the syntax and tools we use in data science and machine learning. The goal is actually to not do any machine learning in this course. Believe me it was actually quite difficult to accomplish that because it's so easy to use something in machine learning as an example.

It was very hard to avoid talking about it. You'll also notice that there are some courses with no outgoing edges. You can think of these as the most advanced courses. They are at the top of the ladder. So for example this one right here. Of course that could change in the future as I create more courses in which case I will update this lecture. So let's start with what's coming out of NumPy. You'll see that there are two links. One goes to linear regression and one goes to Bayesian Machine Learning: A/B Testing.

And by the way you can zoom into this graph so that's what I'm going to do right now. So here's linear regression here's Bayesian machine learning. So while it goes to both of these courses. I actually strongly recommend linear regression as the next step. Bayesian machine learning doesn't depend on any other courses per se but it's still more advanced. It requires a more advanced understanding of probability and of real world engineering problems like optimizing the click-through rate of a link on your Web site.

So linear regression would be my number one recommendation for your foray into machine learning. Now after linear regression we have logistic regression. So why do we go from linear regression to logistic regression. Well the basic idea is both of these are linear models. In other words the model is of the form y equals mx plus b, which is a line. The difference is that linear regression does regression while logistic regression does classification. We want to learn classification because that's one of the central tasks of a neural network which is what comes after.

And you might notice that linear regression also has two outgoing links so there's one to logistic regression and one to reinforcement learning. This is because my reinforcement learning class makes use of linear regression So naturally if you don't understand linear regression you won't understand that part. But again this is a much weaker link in going from linear regression to logistic regression This is because reinforcement learning is actually conceptually more difficult.

It doesn't depend on the content of any other courses directly other than what we've shown but the ideas behind it more advanced. You really want to have some experience with both supervised and unsupervised learning before jumping into reinforcement learning. It helps to build the proper perspective on the subject. We will get back to reinforcement learning later but for now let's go along the deep learning path. So in the deep learning path we last discussed logistic regression.

This is also known as a neuron. This is very important because in order to build a neural network we must first know how to build a neuron. A neural network is just a bunch of neurons stuck together. So this leads us to Deep Learning in Python part one, which is the bright green logo. This course teaches you how neural networks work and basic fundamental operations like back propagation once you know the basics of deep learning you can move on to deep learning part two, or Modern Deep Learning in Python.

This is the same image but in a darker color to signify that it's a continuation of the previous course as the title suggests this course is all about modern developments in deep learning. So we go over ways we've improved basic back propagation like momentum and adaptive learning techniques like RMSprop and Adam. We talk about modern regularization techniques like dropout and batch normalization, and most importantly we look at modern deep learning libraries like Theano and TensorFlow.

We also take a look at Keras, PyTorch, MXNet and CNTK. you'll see that once you know the fundamentals things don't change that much from one library to the next it's all the same concept. Now learning about these modern library sets the stage for the next level which is applying deep learning to certain special data formats. The two fundamental types of data are text and images. These are special because they have unique structural properties and we can make use of our knowledge of those properties in order to build better neural networks.

For example we know that text is made up of sentences and sentences are sequences of words. So sequential modeling is important. We know that images are two dimensional objects but importantly each pixel is very likely to be the same as nearby pixels. For example if you pick a random pixel on an image of a red car if that pixel is red then most likely the pixels around it are also going to be red. There is also no question about the practical applicability of text and images.

The Internet is made up of text. So by doing machine learning on text you're learning techniques that essentially allow you to write models of the entire world's knowledge. Images are also everywhere. Snapchat Instagram Facebook self-driving cars home security systems knowing how to deal with images is super important, and billion dollar companies exist because they are good at it. So that brings us to the next course in the deep learning series, convolutional neural networks or deep learning in Python part 3.

This is all about how to incorporate convolution into neural networks and what convolution is in the first place and how that helps us make use of the structure of images. Let's scroll up a bit. So after convolutional neural networks we take a detour into unsupervised learning unsupervised deep learning isn't very popular with beginners but it should be. If you look at the experts of deep learning like Yann LeCun, Yoshua Bengio and Geoffrey Hinton, they all talk about how important unsupervised deep learning is.

This course introduces us to several new ideas. First the idea of latent variables or latent causes. These are factors that you don't directly observe in your data but that you can learn about by studying the structure of your data. Second modern techniques for data visualization like t-SNE. This will be very important since as I discussed earlier along with images text is a really important data format in order to visualize text in later courses. we will be making use of t-SNE.

So it's good to know what it is and why it's useful. Third unsupervised pre-training unsupervised pre-training is the foundation of modern ideas like transfer learning and we make use of it both in NLP and with convolutional neural networks. Fourth, The vanishing gradient problem we demonstrate the vanishing gradient problem directly so you understand where it comes from vanishing gradients are especially important in the context of recurrent neural networks and it just so happens that recurrent neural networks is the next course in the deep learning series, deep learning in Python part 5.

So recall there are two fundamentally interesting data types are text and images. We've looked at images in this course we start to look at text. Why might that be? Well, recurrent neural networks specialize in modeling sequences and text is just a sequence of words. So it's the best type of data to use to demonstrate the principles of RNNs.

12. What order should I take your courses in (part 2)
=====================================================

Once we've studied RNNs we can go even deeper into how deep learning can be used on text. That's the next course. Natural Language Processing with deep learning in Python or deep learning in Python Part 6 in this course we look at a very important concept called word embeddings. These allow us to turn words which are categorical variables into vectors which are numbers that a neural network can read. This is why it's very important to have studied unsupervised learning before this because finding word embeddings is actually an unsupervised task Word embeddings also allow us to make use of pre-training which was discussed in Deep Learning in Python part 4. In this course we also look at a very advanced model for doing sentiment analysis called a recursive neural network or a tree neural network.

This is an example of a dynamic neural network because it changes its structure based on what input you give it. Most deep learning libraries are not equipped to handle dynamic neural networks. And I demonstrate what happens if you try to build one the naive way you basically end up building a separate neural network for each of your training samples and it's going to eat up all your RAM and make your computer slow down to a crawl. So you get a first hand perspective of why working with dynamic neural networks is not easy.

But luckily we are able to make use of our knowledge of recurrent neural networks and remember that's the prerequisite to this course in order to convert a tree into a sequence which an RNN is capable of handling. So that's why RNNs is a prerequisite to this course. Now you notice that this course, deep NLP, has no outgoing edges. This is because it's the most advanced course that I have on this path for now. I certainly plan on expanding in this direction in the future.

However this is not the last deep learning course in the series. After this we have deep reinforcement learning which is deep learning in Python Part 7. With that said I think now is a good time to go back and start exploring the reinforcement learning path. So you'll notice that I have Bayesian machine learning feeding into reinforcement learning on the surface these two courses might seem unrelated but there is a very important concept you'll learn that applies to both called the explore-exploit dilemma. In Bayesian machine learning,

You learn this idea in the context of trying to optimize a click through rate or a conversion rate or in other words the number of times people buy things from your website versus the number of times people visit your website. Very practical concept I think if you do anything related to e-commerce now in reinforcement learning we look at the Explore exploit dilemma again. But in the context of playing games reinforcement learning is like a third branch of machine learning.

as the other two are supervised and unsupervised learning. The main difference is that supervised and unsupervised learning look at static data. In reinforcement learning, the idea is more like you have a robot living in the real world. It can take the experiences it had today and based on them behave more intelligently tomorrow. So the learning paradigm in reinforcement learning is sequential. This is opposed to supervised and unsupervised learning where your dataset usually resides in some file on your hard drive.

So in reinforcement learning part one we get all the basics as you might expect. This is a prerequisite to deep reinforcement learning since deep reinforcement learning applies those concepts to more difficult games. But you'll notice that this is not the only prerequisite to deep reinforcement learning. As the title suggests this is also dependent on knowledge of deep learning, in particular convolutional neural networks. But as we know in order to build a CNN we have to know how to build a regular neural network which means we have to know what a neural network is and why it's useful and so on.

So in deep reinforcement learning these two paths converge you combine your knowledge of both reinforcement learning and deep learning in this course. Now the reason it depends on CNNs and not, say, RNNs, which is over here, is because we'll be learning to play visual games. So for example we can learn how to play a video game like Pong or breakout which are classic Atari games from the old days. And so those are images because they're basically screenshots from the screen.

In the future we might end up applying RNNs, in which case RNNs will become a prerequisite to that course so that's the end of the reinforcement learning path for now I'm very excited to bring you more updates in this area in the future. Let's now jump back to logistic regression, where we can see another outgoing edge to supervised machine learning. So why is this edge here. Well you may recall that linear regression and logistic regression are both linear models that do regression and classification respectively.

These are both supervised learning tasks and so it makes sense that now that you know one model for regression and one model for classification it's time to dig deeper into supervised learning. The thing with linear regression and logistic regression is that they aren't really different models. They're both just a line because they do different tasks. The techniques and interpretations are slightly different though. And there are of course different models that are not linear models that can do these tasks.

And that's what this course is all about in this course. We look at classic supervised machine learning techniques like K-nearest neighbor, decision trees, the perceptron and the Bayes classifier. much like how logistic regression was the basic building block of the neural network. Classic models like decision trees are the basic building block of ensemble methods. So that's why this course is a prerequisite to ensemble machine learning. Again we use the same logo with a different color to signify that these two courses are very closely related in ensemble machine learning.

We learn how to combine multiple decision trees in different ways in order to make some very powerful classifiers. What's really remarkable about these methods is that they are very easy to plug and play on data. So if you're looking for a plug and play solution without having to learn a lot of theory then deep learning is most likely not for you but ensemble methods are a great fit. Deep learning is very dependent on hyperparameters, and if you choose incorrectly your model will perform very poorly.

Sometimes it requires immense computing power to find good hyperparameters. This is an active area of research that has not yet been solved. This is why you can't implement what you see in a deep learning paper. But suppose the author left out some seemingly insignificant detail. So you end up having to make an assumption and then your results end up totally different. So deep learning is fragile but luckily ensemble methods are not. We focus on two very famous ensemble methods random forest and AdaBoost.

So that's everything on the supervised machine learning track for now. Next we see an edge going from supervised machine learning to unsupervised machine learning. In particular a cluster analysis. The reason we study supervised learning before and unsupervised learning is because unsupervised learning is a little more abstract. It takes more effort on the student's part to realize why it's practical and what it can be used for. Cluster Analysis shows us how to model data that does not come with targets.

As you might guess we do this in the form of clustering. The idea behind clustering is very simple. We want to know how many naturally occurring groups of data there are. And what are the relationships between the data in these clusters. So for example if you were clustering books you might find a book about Steve Jobs and a book about Elon Musk in the same cluster. This cluster is probably about tech companies in Silicon Valley but you don't need a label in your data to tell you then you can discover it yourself by looking at how the data naturally groups together.

Now as I mentioned earlier I think once you learn about both supervised and unsupervised learning you'll be ready to jump into reinforcement learning. I haven't made cluster analysis a prerequisite to reinforcement learning since none of the material depends on this course but it's good to know about these techniques so that you have a more mature and experienced view on machine learning. What is sort of a sequel to cluster analysis is hidden Markov models.

The reason might not be clearer. First let me give you two reasons. Number one they are both unsupervised machine learning models just that HMMs are harder. So it's natural to learn about clustering first. Clustering is also about static data, whereas HMMs are about sequences. So it's similar to the process we did in deep learning. We looked at static data like images then sequential data like text reason number two in cluster analysis. We learn about a technique called the Gaussian mixture model, which we make use of in the course.

One key point is they both learn by using the expectation maximisation algorithm. So it's good to first see the EM algorithm on a simple model, and then when you see it again on a more complicated model like the HMM it won't be as intimidating. One key concept you learn in HMMs is the Markov assumption. that just means the current state depends only on the previous state but not any states before. This is a simplifying assumption that usually makes the math easier to work with.

You will also notice that we encounter the Markov assumption in reinforcement learning. However it's not too hard to learn it from scratch. And so for that reason I do not consider HMMs to be a prerequisite to reinforcement learning. The Markov assumption is really the only thing they have in common. There is also a slight connection between cluster analysis and unsupervised learning. So I'm not going to draw the link right now but I sometimes consider this to be unsupervised machine learning part 1 and this to be unsupervised machine learning part 2. We also see that HMMs feeds into the RNN course, which is about deep learning.

So why might that be. This is of course because both these models are models that can learn about sequences in particular in both these courses. We model text sequences. But whereas the HMM makes use of the Markov assumption, the RNN does not; hence the RNN is a more powerful model. And so this just goes along with the main theme that we always go from simple basic models to more complex models. This is also something you should do in your work as well.

If you start with a simple model you often find that it is faster and more robust. Complex models sometimes break down but they are also more difficult to implement and might not even be fast enough. Of course that's just a generalization. So you always want to analyze engineering tradeoffs individually for every problem you have. There is one last link in this part of the graph here that I want to explain and that's the first course you can see that it depends on supervised machine learning and feeds into deep NLP.

The main purpose of this basic course is to apply basic machine learning models to text. So that's why supervised machine learning comes before it is because this course was all about basic machine learning models. The important skill for NLP was not the implementation of those models but rather a bigger picture perspective on how machine learning is used what is the interface between the data and the model. What does the model do what is its input and output How is the output interpreted.

And so we take those principles and we apply them to tasks in this way we can see that text can be treated in such a way that you dont have to think about it any differently than any other data this reinforces the principle that all data is the same. The machine learning model doesnt care what your data is all it sees is a table of numbers. It doesn't care if its text or images or radar signals from space. The model just does what it was designed to do on the numbers that you give it.

So this course gives you a high level systems perspective on working with machine learning models and text This easy NLP course also feeds into deep NLP, which is of course not so easy because it depends on a lot of background and deep learning. One of the main questions I get in the NLP course is how do I improve the results of these basic models. And a lot of the time the answer to that is well you have to use a more complex model but of course that necessitates learning how that complex model works.

And deep NLP is an example of that because we learn a state of the art method for sentiment analysis, whereas in easy NLP we use only a linear model. So its important to understand that while yes its possible to improve the predictive ability on simple basic models as you can see it's not always an easy path to get there. So you have to make sure you're prepared. Case in point. Just look at all the time spent just to get to deep NLP. It's not an easy task.

Let's now scroll over to GANs and variational autoencoders. Just like how deep reinforcement learning is not related to deep NLP, this isn't really related to deep reinforcement learning either. This is deep learning part 8 by order of creation. Only it is the spiritual sequel to unsupervised deep learning, which was Deep Learning in Python part 4. So just to reiterate this is part 6 part 7 and part 8 by order only but they are not related to each other conceptually although it's always nice to know all these things because more context makes future things easier to learn.

So the reason this is linked to this is because GANs and variational autoencoders are also unsupervised deep learning models, but whereas unsupervised deep learning was all about how to improve supervised learning, GANs and variational autoencoders don't have any direct benefit to supervised learning at all although we do make use of supervised learning within the course in this course. The focus is on generating images. We've seen that GANs can create photo realistic images based on a neural network system.

That's pretty cool because before GANs we didn't have any kind of machine learning model that could generate real looking images. Nowadays GANs are able to generate high resolution high quality images of people that you can't even tell are not real people. It certainly makes the idea of the matrix seem very possible. All right. So I hope you found this lecture helpful. We saw that these courses are related to each other in some pretty complicated ways learning machine learning is not exactly linear.

Sometimes you have to take one course before you can take the next. Sometimes one course might just be related to another course by some key concept but maybe in one context it's a lot easier to understand. So remember to keep in mind that these arrows do not all indicate strong prerequisites but rather there's just a relationship between the two courses. I hope that this lecture explained any nuances between what is a prerequisite and what is not. And I hope I did a good job of answering which order should you take these courses in and why.
