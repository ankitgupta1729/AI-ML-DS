## 01 - Introduction

001 Welcome to the Course!_en
=============================

Hey, guys, welcome to the course on computer vision. We're releasing this course early. On behalf of Hadelin, myself and the team behind this, I wanted to say thank you so much for supporting our efforts. Now, this course is going to grow a lot. Right now, there's only the first part of the course which is related to OpenCV, and yet that is already a huge part. You will learn all about the Viola-Jones functions and all about the intuition behind it.

And then you'll get the practical application in face detection. And then we're going to add another section on how to use deep learning in computer vision, and that's coming in the next week or so. And then after that, we're going to add another section on GANs, and that's going to be the next couple of weeks as well. And so this, of course, is going to grow. But already you have a lot of things to practice, and that's exactly why we're releasing it early so that you can work through the course and you can start getting your hands onto the tools as they are released inside this course.

So scroll down and check out the lectures. Have fun and we'll be updating you as we add more materials. And I can't wait to see you inside the class and until then, enjoy computer vision.

## 02 - Module 1 - Face Detection Intuition

001 Plan of attack_en
=====================

![1.png](./images/1.png)
![2.png](./images/2.png)

Hello and welcome back to the course on Computer Vision. Today, we're going to talk about the plan of attack for the facial recognition section. So in this section, we will learn about the Viola-Jones algorithm. You will find out about what this algorithm is and who it was created by, and how it is still to this day such a powerful algorithm, even though it was created more than 10 years ago. Then we'll talk about Haar-like features, which are the foundation of the Viola-Jones algorithm, which is actually used in OpenCV.

We'll talk about the integral image, which is a hack used in the Viola-Jones algorithm. And part of the success of the algorithm can be attributed to this integral image. Then we'll talk about training classifiers, how the training process actually happens. We talk about adaptive boosting, AdaBoost, which is another hack which helps the Viola-Jones algorithm in its success. And then we'll talk about Cascading, which is yet another hack which really speeds up the Viola-Jones algorithm.

And that's why we have things like OpenCV facial recognition, which is so powerful. And so, yeah, we've got an exciting section ahead with lots of interesting tutorials. Can't wait to see you in the first one. And until then, enjoy computer vision.

002 Updates on Udemy Reviews_en
===============================


Welcome back to the course, I hope you're enjoying the tutorials so far in this quick video, I wanted to give you a heads up about the Udemy review system. Now, I know we haven't done much of the course. It's really hard to judge the quality and the content of the course. However, the Udemy review system is simply such that they will ask you for a review very shortly. And what I would like to ask you to do is please have a look through the remaining tutorials in the course, look at the sections, look at the topics that will cover, look through the different datasets that we'll be working with.

And if you think that this is a five star course, then please rate it appropriately. On the other hand, if you find that you have any concerns or issues with the course, then please let us know beforehand before leaving a review so we can address your concerns and maybe even update the course and change things so that you are totally satisfied with the content and the quality of the course. Reviews are very important because they help other students understand what to look out for inside the course and what quality and content awaits them.

On that note, I can't wait to see you there. Enough of the details, and let's get straight back into it.

003 Viola-Jones Algorithm_en
============================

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

Hello and welcome to the course on Computer Vision today we're talking about the Viola-Jones algorithm. This is the algorithm that lies at the foundation of the OpenCV library, and this is one of the most powerful to date algorithms for computer vision. Let's have a look. So this algorithm was developed by two people, Paul Viola and Michael Jones, and it was developed in 2001. How crazy is that? It's been like over 16 years since then. And it's still one of the most powerful algorithms in the world.

It's slowly being surpassed by deep learning, but nevertheless, in its simplicity, it's so powerful that it is still being used for computer vision. And this is not just detecting faces on images. This is actually for real time computer vision, detecting faces on videos as well. That's how powerful it is. The Viola-Jones algorithm consists of two stages, and the first stage is the training. The second stage is the detection. So training of the algorithm and then detection of the actual faces in application.

And we're going to start off by talking about detection. This might be a bit counterintuitive because you think you want to start with training, but it'll be much clearer if we start with the detection and we understand how it works once it's already trained up, once everything is in place, we will see how it works in action. And that way, when we're talking about training, everything will make much more sense. Why exactly? Certain things are structured in certain ways.

So here we go. Let's get started. We've got a photo here and we're just going to call this person JD to keep them anonymous. But they're totally comfortable with us using this photo. And it's actually one of my friends. And yeah. So JD is is a great example of a photo here because. You can see the face, it's a frontal face, and that's exactly what the Viola-Jones algorithm looks for. It's it's designed to look for frontal faces, not somebody looking to the side or up or down.

It's like most of the time it's performs the best with frontal face. That's what it's designed for. And the first thing we first step in the Viola-Jones algorithm is that the image is turned into grayscale. So for simplicity's sake, it's just easier to work with grayscale images. Results are still astonishing and there's just less data to process. That's why I turned to greyscale. Then once a face is detected, the Viola-Jones algorithm finds the actual location of face on the color image.

So you won't even notice that it's working with Greyscale. But in reality, in the background, the Viola-Jones algorithm is working with a grayscale version of your image. And so what the Viola-Jones algorithm does is it starts looking for the face. It outlines like a little box starts from the top right corner, a top left corner, and moves to the right step by step. And it's looking for the face and how is it looking for the face? And this is what we'll discuss in the further tutorials.

But for now, we're just going to say it's looking for certain features of the face and by features for now we're just going to mean that it's looking for eyebrows, eyes, the nose, the lips, the chin, the forehead, the cheeks and so on. So how exactly it can find them? We'll find out further down the track. But for now let's just agree that it's looking for those features. So in this box, it can see an eyebrow. So it's like looking through the pixels in this box, it's going like, OK, looking, looking, looking, looking for any of those features and it can detect an eyebrow and then it thinks, OK, this might be a face, but then it realizes that for it to be a face has to be an eye.

There has to be two eyes. There has to be a nose. And so it looks for those other features. And then as soon as it doesn't detect an eye. Like, it looks at this whole box,. It doesn't detect any eyes at all. It understands for itself this is not a face. OK, so let's move on. So it moves on. There you go. Now it's moved a bit to the right. It again looks through it. It detects an eyebrow again. So it does the same thing, doesn't detect any eyes. So then it's not a face.

It keeps moving and keeps moving. Aha. Now it can detect two eyebrows. But again, the problem is there's no eyes. So it's not a face. It's moving, it's moving. One eyebrow. Nothing, nothing, nothing. Then skips down. OK, so now it goes to the image. It can see an eyebrow. Yes. OK, that's the eyebrow. Then it looks for an eye. It can see the eye. That's great. Then next it might look for the nose and it's looking. So it looks. It finds the eyebrow. Yes. Then it looks again.

Finds the eye. Yes. And then looks for the nose. There's no nose. So it's probably not a face because a face has to have a nose, keeps going again and keeps going. And then at this point it might say, OK, I see something. It might think that this is a nose because it's a very remember, it's a very, very kind of basic algorithm. And from the features that we'll discuss you might see that it might actually think that this part is a nose in its own right.

And so even if it thinks that this is a nose, it realizes that there's no there's no other eye or there's no other eyebrow. So it keeps looking, keeps looking. Then here it might already think that this is eye, eyebrow, eyebrow, eye, nose. But then it'll see that there's no ear, there's no mouth, there's no cheeks. There's none of these features that over here at the bottom there's no chin. If it's that if that's what it's looking for again. And all these things depend on the training of the algorithm, which we'll discuss further down so it'll understand this is not a face.

OK, keeps going. Keeps going. And so here you can see now, this time it's definitely got an eye, an eyebrow, a nose, but no mouth, no other eye or second eyebrow. So it keeps going. And then here, this is almost a face, but there's no mouth. So it again, discards this and keeps going. Keeps going, keep going, keeps going. And then finally, when it gets somewhere here, it can see that it's got both eyebrows, both eyes and nose and a mouth.

So then it highlights this as a very, very high potential to be a face. So it, for instance, makes a mark there, then keeps going again. And now in this box, you can see another face. It can see two eyebrows, two eyes and a mouth. So it highlights it again and keeps going on. So after this box or after it goes over here, it can no longer see the full eyebrow or the full eye. So this is no longer a face. So it keeps going. It's going away from the face. And then finally here, no eyes or no face.

So there we go. That's how it scans this whole image. And the size of this box varies because faces can be small or large. So you've got an image. You might have a face over there, which is a small face. So this box, this all happened many times. There will be a box. This box will be a bigger box, will be small box, lots of different boxes. And also, if you notice, like, we had very large steps. So here you can see the step is quite large and also the vertical step is quite large.

In reality, the steps are smaller, the boxes are more frequent. This is just a visualization for us to get the intuition. And so in reality, you might see this face might have not been detected just twice and might have been detected because the box went through many times. The steps of the box were much smaller. This face, it might have been detected many more times, something like that. You know, each box is that there's a high likelihood of a face being there.

And when a lot of boxes overlap, that means that that is most likely a face and then it will detect the face there. And that's how you see that green square in your Facebook or in any other kind of face detection application that you might have on your phone and things like that. Again, they might be using other algorithms, but the ones that are using the computer vision algorithm, which Viola-Jones created, that's exactly how they work.

And then it will just find the same box, the position, the same box on the color image, too. And that's exactly what you will see. You won't see the grayscale, you see the image. And so there you go. We found JD found his face. So that's in a nutshell how the Viola-Jones algorithm works. I know it's very basic, very straightforward, but it was important for us to understand how this box travels through the image. What exactly happens? Because now we're going to start building on top of that and we're going to talk about the training. Well, not about the training for now;

we'll talk about the features. Then we'll talk about, you know, some hacks on how this process can be expedited and how this happens much faster and more efficient. Now, if you would like to do some additional reading, then the best place to start is the original paper by Paul Viola and Michael Jones. It's called Rapid Object Detection using a boosted cascade of simple features. It's actually a very simple paper, even though the name might be complex.

The the language is very friendly. It's very easy to read. I highly recommend checking it out. Maybe not at this stage. Maybe, you know, maybe you want to go through the tutorials first and then read it after you've finished the section. But it will be very helpful. They talk in very human language, very easy to understand. And yeah. And so here you can actually see an example of some of the features which are used in the Viola-Jones algorithm, and we'll be talking about these in the next tutorial.

And I look forward to seeing you next time. Until then, enjoy computer vision.

004 Haar-like Features_en
=========================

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

Hello and welcome back to the course on Computer Vision. Today, we're talking about the Haar-like features. The name Haar comes from Alfréd Haar, who was a Hungarian mathematician in the 19th century, and he developed a mathematical concept called the Haar wavelet, which is a basis of wave functions which act similar to the Fourier transformation. But we're not going to get into detail on that right now because we don't really need that. We just need the Haar-like features which have since been derived from the Haar wavelet, and that's why

they're called Haar-like features. They're just kind of like the descendants of the Haar wavelets. And yeah. So we're going to look at the Haar-like features straight away. So what are these features? Let's first look at them. They are the edge features, the line features and the four rectangle features. These are the Haar-like features that Viola and Jones identified in their research and their paper. And so what are they what what does it mean to be a feature?

Basically, what we have is pixels. So on an image you might have somewhere, for example, an edge, right? So an edge feature, like for instance, an image of an image, for example, just imagine like a photo of a table or something, then part of the table where you can see the tabletop might be light and or lighter. Then the part where the table ends might be darker because it's further away. It's the floor or the carpet might be a different color or something.

And so you can identify that that's the end of the table because, you know, there's a line of. Pixels, which are a brighter line of pixels, which are darker in terms of that's the edge in terms of lighting features, you might you might identify some object and it doesn't have to be just like one line of pixel. This could be like three columns of pixels and then 15 rows of pixels or something. These are scalable. They can be longer, they can be wider and so on.

So let's have a look at how all of these work out in the in terms of a face. Right. So here we've got our friend J.D. and let's see if we can identify some Haar-like features here. And that will help us understand better why exactly they were picked, what what role, what purpose are they serving. So have a look here. So if you look at his mouth, you can see here there is a tiny, tiny, tiny black line. And then so that line, that part is darker than the lips.

So that's a Haar-like feature. You can see that that's a [unclear] feature. That's a line feature because that part is darker than that. Those two parts bottom and top. And this is all very rough. Very, very, very kind of. A rough approach to this image, but nevertheless it works and we'll see why it works further down as we talk about things like the integral image and so on. But for now, let's just let's just stick to this part. So we're kind of like breaking out these features.

We're trying to see them in this image. So what else can we see here? Can you see any other of the features that we discussed? So if you if we go back, we've got the edge features. So we just identified this one. We just identified the line feature. Can we find maybe an edge feature? Let's have a look. So there's a line feature now look at the eyebrow, you can see that the eyebrow is darker than the forehead. So let's put an edge feature there so you can see that that signifies the edge of the forehead, that line, that eyebrow.

And so therefore the Haar feature of an edge can serve to show where this break, this division happens. And that's normally going to be the case for in most photos that you process, most of the time the eyebrow is going to be darker than the forehead, except for, you know, some some rare instances or some not infrequent instances. Most cases case going to be like this. And we'll again, we'll talk about how all of these features work together.

So it doesn't have to be like every single time it's like this. But they're going to have it kind of like a voting system that the more features, the more likely it is a face. And let's have a look at some more. What can we see on, for example, on the nose? Can we see that part of the nose is brighter than the other part? So you can see here, you see on the left here, the nose is brighter. The bridge of the nose is brighter than this part. And that's normally going to be the case.

So if you look at pretty much any photo in greyscale, you will often find that the bridge of the nose is brighter than either just one side or even both sides. It depends on the lighting. Sometimes you might find here like a line type of feature. So this part is white and then you got dark and dark. That's just how the human face reflects, like in this case, the lights coming from the left. And that's why the left part is a bit brighter over all the right parts.

But nevertheless, you can see this edge. So here you normally have a line or an edge feature. That's exactly what we're drawing here. There's our edge feature. And then let's have a look at another one. You can see the eye, for instance, because though the outside, outside of the outer part of the eye is white and the inner part is not white, it means it's darker. So it doesn't have to be like black and white. It's black and white would be ideal. So, for instance, the eyebrow and the forehead in this case are very, very close to black and white; in the case of the eye,

It's less close, but nevertheless, it still works. You can see that you can identify that feature inside the eye as you could keep going, keep going like that. You could find another one for the other eye, an eyebrow. You could just keep finding these features. And some of them would be dependent on the lighting. Some of them would be dependent on the person and so on. But overall, you would have kind of like a set of features that are predominantly present on most human faces or like you have like a set of features, most of which are present on any face, meaning that if you you have to have like at least 80 or 90 percent of features, like speaking roughly, of course, we'll get into more detail about this further down.

But you'd have to speak roughly. You'd have to have like 80 or 90 percent of those features that you've identified for something to be a face. It would be very rare that you would have a face that would have only half of those features. So now let's see how exactly this works in terms of the pixels. So let's talk about the nose bridge feature that we identified, this edge feature over here. So if we zoom in a little bit, you can see there's a feature.

Now I'm going to draw I'm going to show the nose without the feature overlaid, but instead we're going to have the pixels. So, of course, this is a very simplified representation because there are many more pixels in this in the space, but just for argument's sake, let's say that there's four pixels by eight pixels, 32 pixels in total in this nose, and now we get to understand how the algorithm works. So let's write out these pixels. And here I've given them values between zero and 10, zero means very white,

so 100 percent white, and one means one hundred percent black. And anywhere in between is greyscale. And of course, greyscale is from zero to two hundred and fifty five because it's like 256 values and and so on. But we're not going to bother with writing them out; we're just going to normalize them to from zero to one and just keep it that way. So it'll be easy just for us to discuss. And so here you can look at this image and you can see that this is not 100 percent white.

This would be 100 percent white, but this is close to white. So in an image like for argument's sake, again, this could be like a zero point one. This pixel could have like a zero point one intensity, given that zero is one hundred percent white and one is a hundred percent black, this pixel is a bit darker. So zero point two. This pixel is about the same brightness. Zero point one zero point one zero point one zero point two is a bit darker over here. Zero point three.

It's even darker if you compare it to that one. This one is zero point one, this one zero point and so on and so on. So you can see that these are they're not all zeros, but they're close. They're on this side. You can see that this one is about a zero point four somewhere on their zero point five. This one gets darker, zero point eight, zero point six. This one is a bit brighter, zero point four, similar to that, closer to that than to that. And then to that, for instance, zero point five or so, you can see kind of the values here.

Now, what will the algorithm do? What the Viola-Jones algorithm will do is now that we've identified all of this. So this is this is if we see the feature, we can see that kind of looks like white and black. But this is what is happening in reality. It's not actually 100 percent black and white. It's somewhere greyscale. So what the Viola-Jones algorithm will do is it will compare. How close is this real world scenario that's happening in the real world to the ideal Haar-like feature that it's looking for to the white and black?

How close is it? So how would it do that? Well, it will take the average of these values. First of all, it will calculate the sum. That's the first thing it does. It calculates the sum of all of these pixels and then it divides by the number of pixels. So it takes the average intensity of the white pixels, zero point one six six. It takes the same thing for the black pixels, takes the sum of all of these values and now takes the average, so it's divided by 16. It adds them up, divides by 16, gets the average.

And this is the average intensity of all of these pixels, zero point five six eight. And now it simply subtracts one from the other. So subtract this from that. So the black minus the white is zero point four zero two. So these pixels minus these pixels, the average minus average is zero point four zero two now. So the question is, what would this difference be in the ideal scenario, kind of the ideal scenario that where you would find exactly this feature, where this would be all black and this will be all white?

Well, exactly right. If this is all black, this is all once. If it was all white, this is all zeros. So it'd be one minus zero. The average would be one, the average would be zero; one minus zero would be one. So basically. In this in the in this approach, the closer it is to one, the closer the real world scenario. This one is to what is being looked for. Now, of course, we understand that we're humans, we're not robots. We don't have black and white delimited parts like that.

So when we're and, you know, it depends on the lighting, depends on on all these different things. So, of course, you're never going to have an exact one here or an exact zero. This there's always going to be some sort of gradients, some sort of difference in colors, shades and so on. That's why Viola-Jones has certain thresholds. And through the training, which we'll discuss further down through the training, these thresholds are identified. And for instance, for this specific feature in this position, it's identified that the minimum threshold might be zero point three.

And so whenever you get a result, a calculated value here, that is greater than zero point three, that means that indeed this is somewhat similar to this Haar-like feature which we're looking for. And we're going to say that, yes, this Haar-like feature is present in the image where in that position where we were looking for it. If, on the other hand, you get like a zero point one or basically a value that's less than your threshold, then that means the difference between the two colourings?

For instance, here, for instance, if you just basically, it would look for this Haar feature, because the algorithm doesn't know to look for it here. It'll just look for it everywhere. It'll look for it here, it'll look for it here. It's looking for the nose, And at the end, all it knows about the nose is that the nose looks like this, like this, like this feature. So it's going to look for it everywhere. And so if if, for instance, the algorithm were to apply this exact Haar-like feature somewhere here in the top left corner, then the difference between the real-world white and the real-world black would be nothing,

Right, because it would be zero in this case, because it's exactly the same. It's just looking at the wall in the white and the wall in the black. So it would look for the nose in many different places and then it might find a nose somewhere else. But then through other features, it will understand that that's not the face. But for now, what will it find here? Once it gets to the actual nose, it will see that, yes, in this case, it surpasses the 0.3 threshold.

It exceeds the threshold. So this we're going to say that there is there's potentially a nose over here. There might be a potential nose over there. There might be a potential nose over here. But it's definitely going to say that there's no nose in many other places. And then through the other features and we'll learn more about this throughout the section, it'll be able to identify where exactly the nose is, where exactly the faces. But that's that's the starting point.

And so that's where the threshold comes in. The threshold is very useful to understand if this feature is actually present or if this is or it should move on. And there's this feature is not present in that location where it's looking. So that's how the Haar-like features work. Very importantly, they lie in the foundation of this algorithm. They're kind of like once those features that were identified in the face, the eyebrows and so on, once you once the algorithm, you don't have to do this manually,

Once the algorithm identifies through training the certain number of features, quite a large number of features, then that is kind of like forms the basis for to understand what elements are roughly a face is constructed from, and then it will be able to use those to detect the face. But in the in a nutshell, this is how it works through the pixels, through the white and black regions, which it calculates averages for, and then subtract one from the other.

So there we go. Hope you enjoyed today's tutorial and I look forward to seeing the next one. And until then, enjoy computer vision.

005 Integral Image_en
=====================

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

Hello and welcome back to the course on Computer Vision. In today's tutorial, we're talking about the integral image. So what is this image that is so important in computer vision in the Viola-Jones algorithm? Well, previously we stopped off here where we introduced the Haar-like features and we found out how they're calculated. So briefly to recap, we have a certain feature that is commonly found in certain parts of the face. For instance, here we can see and this line where part of it is like more white with more black, is representative sometimes on some certain photos and some sort of a certain lighting.

It can be present in the nose here. And then we calculated that through the actual pixel values in the image and we talked about the threshold. So basically we found out that in order to calculate this value for the feature, to find out if it's present in the image or not. So the the criterion for the to evaluate the criterion for a certain feature, we need to perform calculations and we need to calculate the sum of all of these values in this rectangle and the sum of all of the values in this rectangle and subtract one from the other.

And as you can imagine, this can be quite a costly exercise in terms of computations. It can take quite some time to add all these numbers up, especially if you have lots of these features that you're evaluating and especially if these features are quite large. So there's a hack to doing this very quickly, and this is where the integral image comes in. So let's just imagine that we have an image with a certain number of pixels as shown here. And for simplicity's sake, we're not going to look at the intensity of the grayscale from zero to one; we're just going to do it from zero to 10.

So we'll just multiply by 10 just so it's easier for us to look at this example. We don't have to deal with the decimal point. So let's randomly fill in this image. It doesn't really matter what kind of image we're talking about. Any image can be represented in this type of form where we have a value for every single pixel. And so let's say we're calculating a Haar-like feature and we need to in order to calculate, evaluate that feature on this image, we need to calculate the sum of all of the intensities in this specific box that we've outlined.

So what we normally do is we would just take ten plus four plus nine plus eight plus zero plus four plus one plus nine plus nine plus zero plus two; we would add them up and we would get our sum. As we discussed, this can be computationally expensive. If you're looking at large features like this one is a three by four. That's 12 values that you have to add. If you if they grow, if they're larger in size, then it's going to be even more values that you need to add.

So basically, the larger the feature, the larger the image, the more you have to do perform calculations, the more expensive that calculation is in terms of time. And as we know in computer vision, if we especially if you want to do real time computer vision, then time is very valuable. We kind of we want to minimize the amount of time we spent calculating. And plus, you need to not only evaluate one feature, there can be lots and lots of features that you want to evaluate in one image.

So, again, another reason to minimize the time spent on this. So what are we going to do now is we're going to put this image to the side here. Are we going to forget about the box for now? We'll get back to it. And now we're going to move to constructing the integral image. So here we've got the image on the left and on the right. We're going to create the integral image. Integral image is exactly the same size as the original image. And all you need to do to calculate the integral image is a very interesting operation.

So for any given square in the integral image, let's take this square, for example, the value that will reside in that square is the sum of the values on the original image above and to the left. So the square is here. That means we take all of the values that are sitting here and the original image and we add their put their sum into the integral image. So in this case, it's one plus nine is 10, plus seven, plus eight is twenty five, plus zero is twenty five. That's why we're going to put twenty five in here.

Now let's do another one just to solidify this process. Let's just pick another random square here. So in order to calculate the square, we're going to have to calculate all of the values like take its analog over here, which is this square, and then go up and left and everything in this rectangle. We need to add them up and put them put them into that square. So if you add them up, you'll get one hundred and thirty four. And that's the value that goes into this square in the integral image.

Now what we're going to do is we're just going to fill in the whole integral image exactly that way. So you can just if you would like to, you can pause this video and you just take in your own values. So, for instance, two hundred one here would be the sum of all of the values in this rectangle. And so that is how you calculate the integral image, and so why do why do we use the integral image? Because it's a very efficient hack to the exact problem that we have or the exact challenge we have of calculating those Haar-like features.

And the reason for that is because Haar-like features are actually rectangles. So let's have a look at an example here. So back to our square that we originally or rectangle that we originally identified. So we wanted we said that hypothetically, we want to calculate the sum of all of the values inside this rectangle in order to evaluate a certain Haar-like feature. And so what we would do here is we would use the integral image to help us. Remember, we said that in this original image, if we took our original approach of just adding stuff up, we would have to do four times three.

We would have to add up 12 values. Now, let's see what an integral image can help us do so in an integral image. What we'll do is we'll take the value that represents this bottom right corner, but we'll take an integral image. So there it is. And so this value is actually what does it represent? It represents the sum of all of the values in here. So let's outline them. There they are. So that's the sum of all those values is 235. So we'll write that down at the bottom two hundred thirty five.

Now we're going to take the value in the top right corner, just above the top right corner of our rectangle. And that value, that 83 is the sum of everything above our rectangle above in this area in these first two lines. So if we subtract this new value from our existing value from 235, then we will remove all of these values. So we'll take it out. So so you can see like two thirty five, we've got this big red box that's shaded. If we subtract 83, we will get just this box.

So let's write that down. Now we're going to take the value in the top left, just above the top left corner of our rectangle. So this value over here corresponds to this space in the image over here. And that means if we add it, we will add back this rectangle. So it might be a bit counterintuitive, but we're going to add it back because that's going to help us in the next step. So we added back and now finally, we're going to take the value in the bottom left corner over here and we'll subtract that as well, because that represents the values on all of this rectangle.

So if we subtract that and write that down, as you can see, what we're left with is exactly that rectangle that we were after in the first place. So we took that value. Subtracting that value also took that value, subtract that value, took the green bottom right value over here, 235, subtracted 83, added 47, subtracted 134. And the result is sixty five. And that is exactly what we were after. So as you can see, we only needed to perform four operations in order to calculate this rectangle, the sum of the values inside this rectangle as opposed to.

So we only need to to add or subtract four values as opposed to twelve values. If we were doing it by hand, if we had to calculate every single, you know, add them all up here. And the beauty of this is you will always only need to look at four values regardless of the size of the rectangle. So even if your rectangle is a thousand by a thousand, you will still only need to look at four values in the integral image. Whereas in the original image you would have to deal with one thousand times one thousand.

You have to deal with a million values. So as you can see, the integral image doesn't scale it. The time it takes you to process the integral image doesn't change proportionately and doesn't change at all, regardless of the size of the feature that you're dealing with. And therefore it makes it very easy. And once again, it is only possible to use the integral image, because, as you remember, all of the Haar-like features are actually rectangles, they actually are comprised of rectangles, black or white rectangle.

So you always will need to look at rectangles If there was like a circle in there,. If there was some odd looking shape, then it wouldn't be possible to help to use the integral image. And so that's why the Haar features are so powerful, because even though they might not be ideal, they might not ideally find the right, the exact features on an image. They might be a bit rigid, some in some places, because they're just rectangles at the same time. They make up for that with their computational efficiency because we're using the integral image.

And that's one of the major advantages of Haar-like features, because you might find better feature like circles or some other features that might be better classifiers overall. But because Haar-like features are much easier to calculate through the integral image, therefore, you can use a lot of them, you can use you can evaluate them much, much quicker, and that's why they make up. So there we go. That's how the integral image works. And that's why it's such a huge advantage for the Viola-Jones algorithm.

That's why it applies it. And yeah, I hope you enjoyed today's tutorial. And I look forward to seeing you next time. And until then, enjoy computer vision.

006 Training Classifiers_en
===========================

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

Hello and welcome back to the course on Computer Vision. And today we're talking about training classifiers. So previously we discussed that the Viola-Jones algorithm has two stages training and detection. We've already spoken about detection and today is going to be a quick tutorial to get us started into the world of training. So what exactly do we mean when we say training? Well, we're training these features. As you remember, we've got five basic features.

But the trick is that they're scalable. They can be shorter, longer, wider or narrower. And we need to identify which ones of them are actually descriptive of a face, or are common features of a face. So here we've got a face, and remember, we talked about that here. The bridge of the nose is lighter and this is darker. Well, we know that from our experience with faces, but an algorithm, because this is probably the first face that it's seen, won't necessarily know that that is a common feature for faces.

For instance, from this photo, it might think that, OK, so when this part is lighter and this part is darker, that's also a common feature for faces. But that's not necessarily true because not everybody has a beard. On the other hand, it might also look at the background, might think that, you know, this white and this black, this this contrast is also common for faces, which is also not the case. So we need to help the algorithm understand which features are important to identify a face which features are not important.

So that's number one. And number two is remember, when we're talking about features, we spoke about the threshold that you will never get like. Exactly very bright white hair and very dark black hair. It all will be a form of gray greyscale. So a bit maybe some contrast, like not exactly 100 percent dark, but close to dark and close to bright. So there is some difference in between in the contrast. And that difference is has to be it has to exceed the threshold for us to consider this feature to be present.

While the training will also help the algorithm understand those thresholds, should they be set at zero point three, should they be set at zero point seven, as it should they be set at zero point fifty seven or fifty six or something like it needs to understand where to set those thresholds for the different features, and that's part of the training. So first of all, identify the features and second, to set the thresholds. And that's that's in a very brief overview of what the training is about.

We'll talk more about it in the coming tutorials. But basically, that's kind of the goal to understand what is what features identify a face and how to know when they're present. So basically the thresholds piece. So what the algorithm does is it shrinks the image to twenty four by twenty four pixels. And then it looks for these different features on the image, it tries to understand which features are common for faces. So the first question is, why does it shrink it to twenty four

by twenty four? Well, because as we discuss, these features are scalable. So when you have a very large image of, for instance, thousand by a thousand or even five hundred by 500 pixels, then there's lots of different variations of these features. So it can be like one pixel by one pixel. It can be two by two. It can be. So like two by three, it can be four pixels and four pixels and maybe 10 and 10 could be one hundred and a hundred. So there's just lots and lots of different combinations of these features or a combination of different lengths and widths and heights of these features.

And it would just take forever to look through them and understand which ones are telling of a face. So it's easier to scale down the image and then apply a very limited and we'll talk about this for down as well and apply the features that fit in a 24 by 24 pixel window. So it's much less combinations. And then once we found them, once we found, OK, so that you will still find here that the nose is like brighter and darker and you'll still find the same features.

But then when you're actually applying it to an image to detect a face, what happens then is we apply. We keep the image the same size. We don't scale it down to 24 by 24, but then we scale the features up. So that's a trick. So when you're training, you scale the image down all of the and we'll talk about many training images just now. But all of the training images are scaled down to 24 by 24 pixels and the features are detected there and the training happens there.

So we know which features are important and what what thresholds they should have. And then in the real life, when you're actually detecting, you don't scale the image. You keep the image at its original size, wherever it is, you scale the features up. So those features that are important, you scale them up and then you look for them on the image. So that's an important thing to remember. That's the important trick there. And there you go. So what's what's missing here?

We already know kind of the concept. Yeah. We need to look for these features on a 24 by 24 image. Then we'll understand the weights. What is missing is the data. One image is not enough. As we said, it might pick up the wrong things from this one image. That's why. You need to supply lots of images, lots of faces of people, frontal faces of people to the algorithms so that it can understand which of those features that it's looking for are actually common.

So when it has lots of faces, it'll be able to tell. Oh, OK. So, you know, this feature that I saw on one face is repeating. It's happening on many, many, many, many different faces. And so I can, if I look for that feature, then I'm going to have a good chance of finding a face. Whereas this other feature, which I saw on one image, is actually not present on most of the other images. So it's not important to me. And here we've only got a couple of faces.

But in the real algorithm, in the actual original paper, Viola and Jones supplied their algorithm four thousand nine hundred and sixteen manually labeled faces. You can imagine how much work that was to go through four thousand nine hundred and sixteen photos and manually label that each one is a face, it's a face, it's a face, you know, cut those faces out, make them 24 by 24, make sure that there are faces in there and so on. And and then they applied a quick trick.

So if you're going to be training your own algorithm. So this is a very interesting trick. You just take, for all the faces you've found, Take a mirror image of the face. So left-to-right mirror image. So for instance, here we've got a face where the person is more on the left in their mirror image. You'd be a bit more to the right. So it would be just like his left eye would look like his right eye. His right eye would look like his left eye. So it would be just a mirror image of this image.

And to us it would look pretty much the same. We would see that it's a mirror image, but for a computer, it's a brand new image. It's technically a brand new image. And therefore, they instantly by doing that, they double the number of images to nine thousand eight hundred thirty two. So that's good. So from here, we can find more from these 9000, almost 10000 images we can find, which features are common for faces. Good. And we just can keep those.

But then we also need to make sure that those features are common just for faces, that they're not common for something else. And that's why you need to supply. also non-face images. You need to supply a whole set of non-face images, just random photos, objects, everything. But you need to make sure that none of those images have faces in them. And Viola and Jones supplied their algorithm nine thousand five hundred forty four of these images. And but the interesting thing here is that these ones don't have to be twenty four by twenty four pixels; they can be any size.

And of course, there's a limit, a couple of hundred pixels. But basically then even if it's a big image, you can just take some windows from this image and treat each one is a separate image for the training purposes. And that increases even further the amount of data that you have for non-face images. And in the Viola-Jones algorithm, it was about three hundred fifty million sub windows that they had for training. So there you go. As you can imagine together, this will do the trick.

When you have the face images, they will help the algorithm understand which features are important for faces and we'll just keep those. And then the non-face images will help it reconcile which of those features that it found that are good for faces are also leading to a higher rate of false positives. So, for instance, it found a certain feature. It helps it pick up a face, but it also helps it always pick up, I don't know, a dog and it just keeps picking up these dogs.

But because these images are labeled as non-faces, it will be able to learn that that feature, although is good for faces, it's bad in this sense that it's picking up a lot of dogs. So I'm not going to keep that feature and that's how it works. So it will use the face images to pick up, out of all of these features that potentially fit into this window. It all out of them will pick out the ones that are good for faces.

And then using the non-face images, it will drop the ones that are giving it a high rate of false positives so that you can you can pick out faces and only the faces and nothing else. So that's in a nutshell, how the training works and that helps pick out the features. And it also helps understand the thresholds that those features should help. If you'd like to do some additional reading on this topic, then a potentially good paper is a general framework for object detection by Konstantin Papageorgiou.

And it was written in 1998, before the paper by Viola and Jones. And that's where the Haar-like features were introduced in the first place. So you might want to check that out. But other other than that, of course, the original Viola-Jones paper has everything you need. It has all the details about the Haar-like features and how everything works. So like I'll admit, I haven't read in detail this paper, this new paper. But like I looked at the abstract, it looks interesting.

But personally, I prefer the original paper; I think that's a full enough resource. So if you haven't read that one yet, I highly recommend checking that one out. And on that note, I look forward to next time and until then, enjoy computer vision.

007 Adaptive Boosting (Adaboost)_en
===================================

![99.png](./images/99.png)
![100.png](./images/100.png)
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
![116.png](./images/116.png)
![117.png](./images/117.png)
![118.png](./images/118.png)
![119.png](./images/119.png)
![120.png](./images/120.png)
![121.png](./images/121.png)
![122.png](./images/122.png)

Hello and welcome back to the course on Computer Vision. In today's tutorial, we're going to talk about adaptive boosting, or AdaBoost. So previously we left off when we discussed how the algorithm uses input data or images to find which features are important to for recognizing faces. So it uses the face images to understand which features are common among faces. And it keeps those. And then it uses the non-face images to understand out of the ones that are out of the features that it's kept, which features give it high rates of false positives and then discard those features and makes them less important and focuses on the features that are present in faces and in faces only that do not come up very commonly in other types of objects or other pictures.

And so that's basically how the algorithm is trained. And in the end, we have these different features and their thresholds at which they are considered to be present in an image. And so that sounds like the end of the story. Sounds like, OK, cool. We've identified the features, we've identified thresholds. Now we have to do when it's a new image, which is going to which is going to look at the features that we've identified. Check if they're present, check the thresholds are met and we're going to know if it's a face.

Well, everything is not that simple. The reason for this hurdle is that even in a 24 by 24 pixel image. The number of features is huge, the number of features is actually over one hundred and eighty thousand possible features that can fit into this image sounds sounds unbelievable because the image is so small, it's only 24 pixels, but it is true. So the and the reason for that is that these features, as we discussed, they are scalable. So not only are we looking at these features and all their different positions in this image, we're actually looking at all of the variations of each one of these features.

For instance, this feature, it looks like, for example, it looks like there's one two pixels here and one two pixels here. So you need to look through this image and try all all possible positions on this feature already like like that. And then all possible positions here, here, all different positions here. And that's that's a start. But now you need to also extend it has to be like one to three pixels, three pixels here and three pixels here. And again, you have to try out all possible positions for that feature.

Next, you might make it like four pixels high again. You have to try it out all the positions. And next, you might make it four pixels high and then two pixels wide. So we want one, two, three, four, one, two, three, four here. And one, two, three, four. One, two, three, four here. And you need to try that out as well. And then once and then you keep doing that to keep expanding, making it wider and so on, and all the possible widths and heights of this feature.

And then once you've run out of options for that, you need to move on to the next one and the next and next and the next one. And so in a 24 by 24 pixel image, these base features, they all possible variations of them and their different positions. They add up to over one hundred and eighty thousand possible options that we would have to explore. And that is a huge number. So and it poses two to concerns. First of all, during the training, that would be very hard because, you know, not only have to show 180000 features for one image, you need to check one hundred eighty thousand year features for all of the images in the training data, which is nine thousand eight hundred thirty two faces in the original Viola-Jones paper, plus the huge number, thousands and tens of thousands, of images of non-faces.

So you would have to check that across all those images. So training becomes quite long, becomes like a nightmare. And the second thing is that even during your application, so when you're detecting, even if you've somehow managed to train all those features, now when you're detecting the faces, you have to check one hundred eighty thousand every single time. And that is practically impossible to do in real time. It would take a lot of. Computation to do that for every single frame or every single image.

So this is where adaptive boosting comes in to help solve this problem. So we've got we're going to take our features and we're going to put them together into a classifier which will look like this. So here on the left, we've got the classifier F, F of X, and then here F one of two. and f3 are the features, and alpha one, two and three are the weight of the feature. So let's just add some features. Here, for instance, is a feature. So that feature could be that's one that's commonly talked about the bridge of the nose.

So the nose is usually lighter than on the left. On the right. So it's it's a feature that can help detect faces. And this is the feature that. The eyes are commonly darker than the area under the eyes, and so just even these two features. OK, we'll get to this and say it. So that's those two features and then maybe there's another feature and so on. So we've got our features lined up, and it keeps going like that. And each one of these features is called a weak classifier on its own.

It doesn't get a very high rate of success. So as long as it gets over 50 percent, that's really good. So, for instance, maybe this bridge of the nose, if you just use that feature on its own, maybe it gets a 60 percent success rate or a hundred or sixty five percent success rate out of the images. And then this image that or this classifier or this part on the left, the capital F of X, that's called a strong classifier,. And the way it works is that when you have one weak classifier by itself, it's not as good.

It maybe has a 60 percent success rate when you have two weak classifiers together, even though this one might also be only like 60 or something percent or 55 percent. But together, all of a sudden, they're much stronger. And then as you keep adding, they get stronger and stronger and stronger. So you don't actually need you don't need all hundred and eighty thousand of them. You might just need a couple of thousand to get a really, really good result, a very strong classifier.

And this is called an ensemble method. This is called ensemble, because you are leveraging the power of the crowd, as they call it. So it's like the power of one is not as strong, but when you put lots of weak classifiers together, they become a strong classifier. And this is what I was going to say, that even just these two features, the bridge of the nose and the eyes and the area under the eyes, I don't remember the exact numbers in the Viola-Jones paper, but I think they said something like it gave them an 80 percent accuracy.

Just those two features together already made it so much more powerful. Not it wasn't close to 90 or 100, but it was already much better than each one of those on their own. And so, as you can imagine, by adding more and more and more, you can get better and better, better results. So the question is now, how do we find these right features? How do we add the right ones? So the most important ones you want to have, like the most important ones at the front.

And then so then because out of the hundred and eighty thousand, then the ones at the end, you won't even need to worry about them after a certain point. So how do we find the best ones? And this is where adaptive boosting comes into play. We won't go into the mathematics behind the algorithm will just go into the intuition. So let's say you have 10 pictures, you have five faces and five non-faces. And during the training process, you apply you you want to identify the like the best features.

So you identify you want to identify how to build that strong classifier. So you identify a feature that is important. And for instance, this Bridge of the nose feature and there you you apply it to your images. And so you get a result for for instance, it says it's identified that these three are indeed faces. That's great. And then it's identified out of the ones on the right. It's identified that these three are not it hasn't found that feature in those images.

So for the for the algorithm, those are not faces. That's also good. But then it does have some error. So it's got some these are false negatives. Right. So it's it's a negative saying it's a negative, but it's actually false. So it's not it's not correct. It is. It's got two false negatives. It says these are not faces when they are actually faces. So it didn't find the feature on these on these two pictures. But these are actually faces. And then it's got two false positives.

It's identified these as faces, even though they're not faces. So what adaptive boosting does is it says, OK, cool, so we we like this feature because and the way we found it, it was perhaps that it is present on a huge number of images. It's it's the one that comes up most commonly and through our empirical. Training, we've identified that, yes, this is a good feature, but now what adaptive boosting will do is, OK, I need to complement. Like, I might have a lot of very good features I might have.

This feature is good. And then another feature is good and so on. So but our ideal is go back here. So the point of adaptive boosting is that we don't want to just combine the strongest features or because they might they might actually be leveraging off very similar things. Or that might not be the best approach, the best approach that we want to take. This is the important part is we want to take a strong feature, but then we want to complement it with something that will help, you know, help fix where where this feature is strong.

That's good. But where it's weak, where it's making mistakes, this will help complement that area and will help improve the performance in those areas which are falling behind in this feature by itself. And then this feature will be used to complement these two and where they're falling behind. And so each next one, we're not just taking the strongest features we can find. We're taking a strong feature or the strongest, and then we're taking the one that best complements this one.

And then we're taking the next one, which best complements these two and the next one and so on. So basically, instead of just taking the strongest all the time, we're constructing the strongest resulting classifier that we can rather than. And so basically by leveraging the strengths of this one and then fixing up its weaknesses with this one and then fixing up their weaknesses with this and so on. So we cover that's very kind of like a strategic approach.

And so here again, we've got these are this is all good. But then we've got these two false, negative false negatives and two false positives. And so what adaptive boosting algorithm will do is in the next round, it will now look for something that complements this feature that we found. And how we'll do it will say is it will give more weight to where the errors were made. It will say, OK, so now I'm going to let's go let's go back. I'll explain this first.

So it's decreased the sizes. This is just to just to symbolize what's going on. So we've decreased the size of these images, increase the sizes of these ones highlighted in blue and decrease the size of these will increase the size of these ones. So you can see again if I go back. So there you go. So it's increased the sizes of these ones, saying that it's not actually increasing the size of the image which is doing it here on the PowerPoint just so that it's it's clearer.

It's like it's easier to follow along. But what it's doing is just increasing the weight, the importance of these images for the next for the next like feature. When is it going to be looking at this whole system is going to it now is going to know that the importance of these images is higher and is going to find a feature that treats them the best. That helps I classify them properly. And that's what that's how it accounts for. Well, that's how it implements that notion where we want to fix the problems of the first classifier, the first feature that we had.

So so now if we add a new one, it finds the next one that best works with these images that predominantly classify these images properly and find this one. And so, as you can see this now, it applies it is classified. These five images correctly, unfortunately, classify that incorrectly. So that's a false negative and then is classified these images correctly, and that is classified, this one still incorrectly. It's a false positive. So maybe it was not possible to find a classifier that would classify these two very well.

So what the algorithm did is it found one that classifies these four, including this one very well. And now we're going to have to find a new classifier that fixes these errors and that's what will happen next. Next, we would focus on these two so everything would become smaller and would focus on these two as predominantly the ones that we need to fix in order to create that very strong overall classifier. And and this would keep going. And in the end, the goal is to create a classifier that classifies all of these correctly and classify all of these correctly as well.

These are faces. These are non-faces. So, of course, it's not never going to be ideal. But the point is to keep building this strong classifier through these weak classifiers. Just keep building it. And minimizing the error rate until you get to a satisfactory level, until you get to a very high. Percentage of correct classifications like ninety nine point something percent, and at that point you you don't need the one hundred and eighty thousand, you just need that first couple of thousand that or hundreds, however many you can get to you.

I mean, you'll need to get to that good satisfactory conversion rate and then that's it. And that's all you need. And then your classifier is ready. And that's the first step to reducing the number of the computational expense of a finding of classifying these images. That's the first step is the AdaBoost algorithm, what we discussed today. And then the next step is going to be the cascading. And once you combine them together, you'll see that it actually improves the efficiency substantial.

So there you go. That's how the AdaBoost adaptive boosting algorithm works. If you'd like to read a bit more about it, there's a paper by Kinh Tieu and Paul Viola. It's called Boosting Image Retrieval. And this paper inspired some of the work in the Viola-Jones paper, which we were talking about at the start. So hope you enjoyed this tutorial. I look forward to next time. And until then, enjoy computer vision.

008 Cascading_en
================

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

Hello and welcome back to the course on Computer Vision. And today we're going to talk about cascading. So previously we discussed about the strong classifiers and how they're constructed from weak classifiers if you put them together. And now we're going to talk about another hack that the Viola-Jones algorithm applies in order to speed up the process. And the hack is called cascading. Schematically, it looks like this. We take a sub window that we're evaluating on our image.

So that's a window that is sliding across our image. And we look for the first feature in our list of features. So for the most important feature and then we see if it's present on the image or in that sub window, if it's present in that sub window or not. If it's not present in the sub window, then we reject that window completely and we don't even evaluate the remaining features. So if, for instance, this is the most important feature and we find out that it's not present in our sub window, then we're not even going to look at these then if you think the way to think about it is like if if there is no nose in the image, then it's just not going to be a face like a frontal face has to have a nose.

And therefore, what's the point of looking for eyes and cheeks and eyebrows and so on? If we're, you know that there's no nose, then if this feature is indeed present, so there is a nose, then it is time to look for the second feature. And now we're going to evaluate if the second feature is in that sub window. If it's not, then we reject the window. For instance, if there's a nose, but then whatever this is, there's something, an eyebrow, but it's upside down.

So maybe there's there's no bottom lip or whatever this feature represents. Whatever the algorithm is looking for there, it's not present. Then we're going to now reject reject the image because it has a nose but doesn't have the lips of a face. So then if then we evaluate the third feature, if it is present, if that feature also is, then we evaluate the third feature and so on. So if is not present, then we reject and we move on. So that's the simplistic, diagrammatic kind of explanation.

In reality, it's a bit more complex. In reality, of course, it's very risky to rely on just one feature because maybe it might not be. Maybe the shade is in such a way or the lighting is different, or maybe just so for some reason wasn't detected. There can be lots of different circumstances. So what it actually does is in this first step, it doesn't look at the one feature. It looks like the top five features or the top 12 features. Let's say let's say for argument's sake, it looks at top five features and then it decides based on them.

So if if they're not presented, for instance, none of them are present, then or some portion of them are not present. The like the details, the details are not important right now. What is important is the whole concept that if if it identifies based on the first five features as F one of two or three or four or five identifies based on them, that this window, this sub window is pointless to keep looking at. It's not a face. It won't continue. Then here it will.

Look at the next 12 here. Look at the next twenty five or something. So every time, because the features are becoming less and less important, less and less prominent is taking more and more of these features. But nevertheless, it's basing its decision on whether or not to continue going forward with this on the at the at that point in time, on the features it's looking at. And if it is not happy with what it's seeing, if things that by now like if it decides that over here right now, there should be the these features, this many of these features are not there.

This is not a face. I'm not even going to evaluate the rest. And that is called cascading. It helps really speed up the process. So in visual terms, let's say that these are features that we identified. Again, we'll go back to the simple example of just validating them one by one rather than in batches. And so what we're going to look at is we're going to look at the going over here. And so let's say we look at this feature and we can see that it is present.

That's the eyebrow over here, dark and bright. So this will pass so that that passes. So it goes from here to here. Good second feature looks for this. You can see that in the eye passes, then goes to this. And maybe in this case, it actually can see that. So this is technically this feature is reserved or was originally planned for the lips. So light, black light, so light, dark or light. And it would that would have identified. But this we've got an interesting scenario that actually for the eyebrow, you can see the same thing.

You can see light, dark and light. So it can be mistaken and actually accept that this feature is here, and would say, oh, this picture is here. So we do have the lips. In reality, we don't. But OK, so if even if that passes, it gets to this feature and it cannot identify this feature because this feature, for instance, like nowhere on this image, you can see like light and dark, dark, and you can see the light, dark and light, but not another way round the white and black like that.

So it was actually for this part of the nose, as far as I remember. So at this point, it would at this point it would reject I would say this feature is not present. So feature number four is not present; it would reject the window completely and it wouldn't even evaluate this feature. And as you can imagine, it could be like another hundred features or however many features after that, it would just not evaluate them, any of them. And even though evaluation takes like split seconds for each one.

But when you add them up, because there's so many of them, it takes time. And plus you have to go through this image lots of time with the windows. And so it saves not just time to value this one, but lots of features, all the features that would come afterwards. And it just rejects this whole sub window and moves on. And that really speeds up the process. And that's called cascading. So in that note, we're going to wrap up today's tutorial. I hope you enjoyed it.

And I look forward to you next time. And until then, enjoy computer vision.

## 03 - Module 1 - Face Detection with OpenCV

001 Welcome to the Practical Applications_en
============================================

[text](https://www.superdatascience.com/computer-vision)

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.


Hi, guys, this is Hadelin, your second instructor here. Now it is my turn to welcome you into the Computer Vision A-Z course. And we're going to start with this page that we made for you, which contains all the resources of the course. So it not only contains the code templates, but also, as you will see, some additional reading to accompany your understanding of the theory explains in the course. So this page, you can find it at www dot superdatascience dot com slash computer hyphen vision.

And now in this quick tutorial, I'm going to walk you through this page and show you how you can get all these resources. So as you can see, it follows the exact same structure as in the course with our three modules. And it starts with the section welcome to the course that contains the Computer Vision A-Z, that template folder which contains the whole folder structure with the three modules. But don't be surprised if the folders inside are empty. That is just for you to have the main folder of the course that I will use in the different tutorials.

And then later on, when you start the modules, you will add the different codes and the different resources you want. So that's just for you to start with the right structure. And then you have this second link here, which is the link to download the virtual platform. The virtual platform is a special new tool in this course. It contains all the preinstalled packages that you will need to execute the different models we will implement. And so basically, once you install the virtual platform, you will never have any installation to worry about.

All right. And then you have the different modules of the course, module one face detection with OpenCV, module two, object detection with SSD, and module three, image creation with GANs. And for each of the three modules you will find the same structure. First, we start with some additional reading so that after you watched intuition lectures by Kirill, who at the end will recommend some papers to read. Well, these are these papers here that are in the additional reading section, so I recommend to read them.

That will give you an even deeper understanding of the theory. And then, of course, you have the code templates. So that's where you download the codes and the datasets for you to execute the models. So in the code you will see each time one commented version of the code where each line of code is commented and one non-commented version of the code, and that will be the code we'll implement. So these are just the same codes, but you can choose to see the comments or not.

And after we implement the codes together, we will tackle the homework challenge of the section. And as you can see for Module one face detection with OpenCV, the challenge will be to build a happiness detector. And for this homework and the others, you will find the homework challenge instructions and the homework challenge solution containing the code of the solution. And then, of course, in Udemy you will find a video lecture that explains the solution.

All right. And then that's the same for the other modules. In Module two, object detection with SSD will find again some additional reading the code templates. So here, make sure to download the right code template for your system, because as you can see, the code is different whether you have a Mac and Linux or Windows. So make sure to download the right one. But then in this module you will find a special element. It's this one here training the SSD. We want it to separate this element in the structure because training the SSD is really overwhelming with a huge code.

So we wanted to put it separately. And therefore, by clicking on this link, you will get the codes that you can use to train the SSD model. And the other code, the code here is just for the detection. So only for this module. We separated the detection and the training. And then again, you will find the homework challenge of module two, which is, by the way, really exciting. You will see the video. It is about detecting some epic horses galloping in Monument Valley.

So it's actually my favorite homework challenge in the course. And you'll see we're going to have a lot of fun on this. And so you will find, again, the homework challenge instructions and the homework challenge solution. And then eventually in Module three image creation with GANs, you will find the additional reading and then you will find the code templates, which contains not only the code to create some images with generative adversarial networks, but also the code of the training.

And this time we do everything at the same time. All right. And no homework for this section, because you will see that this is a pretty big section and that's because we implement the whole training from scratch. But a great and actually the most relevant homework would be to reproduce yourself the training that is required from scratch, the implementation of the GANs, including the training. You're going to see that this will already be huge and excellent practice.

All right. So that's this page. Make sure to always have it open with you. It contains some really valuable resources that I highly recommend to check out regularly. And now we will install the virtual platform in the next tutorial. Also make sure before to click on this link here to download it and then once it's downloaded, we will install it in the next tutorial. Until then, enjoy computer vision.

002 Installations Instructions (once and for all!)_en
=====================================================

Hello and welcome to the practical applications of this course, I'm super excited to start with you, and I'm going to start with some good news right now in this tutorial. We are going to install everything so that at no time you have any installation issue, we will install all the packages, all the libraries, anything that we will use to execute the code and execute the models. So basically, this is just the installation tutorial and then it will only be about coding and executing.

So this is a new feature. We're very excited and proud to give to you. I'm talking about the virtual platform. This virtual platform is the combination of a platform that will be hosted on the website. It is right now in development and a virtual environment that will contain all these packages. You will need to execute the codes in the models. So right now in this tutorial, what we're going to do is we are going to install Anaconda because we will connect this virtual platform environment to Anaconda and then in a flash, we will be ready to start and execute the models.

So let's do this. Let's start by downloading Anaconda and then we will install the virtual platform and then we'll be good to go. So right now I'm on Google and the first thing I want to do is to go to the Anaconda website. There we go. Anaconda, I just typed Anaconda in Google. You go to the first link, anaconda.com, and then you go to download Anaconda right here. There we go. And then you choose your system. So Windows, Mac OS or Linux. I'm on macOS so I'm going to download Python three point six version.

You must absolutely download Python three point six because it will not work on Python two point seven. So that's important. And then once you're ready, you click on this download button and the download will just start. Right now it's just starting and one minute left. Perfect. We will have the Anaconda platform in one minute. [unclear] We won't be needing this. So so far, what can I tell you?

Well, Anaconda is a platform that contains several IDEs. We will be using one of these IDEs, which will be Spyder, because it's like RStudio. You have a variable window where you get to see all the variables you create. You have file explorer. It contains some interactive and dynamic python console. So very efficient to execute the code. This is definitely the one we want. Everything will work like a wonder. So here we go to download is done. So what I'm going to do now, I'm going to go to my download folder where I can find the Anaconda package folder that I just downloaded.

So let's double click on it. Then we will get the installation steps so you can continue, continue, continue. Agree. Install for me only. That's fine. Continue and install. All right. And right now it's installing it will just take a couple of seconds and it should be ready very soon. All right, almost done running package scripts. Perfect. It's just installing Anaconda with all the packages are included, but we will be installing more packages thanks to the virtual platform.

Here we go. That's done. Now we're going to click on Close and you can choose to keep it. That's fine. Just to keep the download file. OK, so now Anaconda is installed, but we're not going to open it yet because we'll be installing the virtual platform. So now stay with me and let's do this. It's going to be very efficient. We will just execute one line of code in the terminal or for those of you who own windows in the Anaconda prompt. So first of all, let's go to the computer vision.

Is that folder that you downloaded in the previous tutorial. And let's go inside and let's go inside the installation's subfolder. This installation subfolder contains three YAML files, one for Linux, one for Mac and one for Windows. You don't have to do anything with those YAML files. You can open them if you want, but please don't modify anything. These are just YAML files that contain all the dependencies, packages, libraries that are going to be needed for the models that will be executed in the course, but you don't have to open them.

What we're going to do now is open a terminal or the Anaconda prompt. So for those of you who are on Mac or Linux, you just need to open a terminal. I am on Mac, so I just typed command space and then terminal here. Enter. That's the terminal. I suppose you know how to open a terminal on Linux. You can find it very easily at the left of your screen. And now for those of you who are on windows, what you need to do is to go to the lower left corner of your screen, click on the Windows button, then find in the list of programs Anaconda three.

You go inside and then you will find Anaconda prompt. You open the prompt and then you will get a black rectangle like this, a black screen. And now we are on the same page. We just need to type something that will install everything and then we'll be good to go. OK, so now you guys on Mac and Linux have your terminal opened and you guys on Windows have your Anaconda prompt open, and then we're going to type a command line to install everything.

But first, we need to be in the folder that contains the YAML file. So you have two choices. Now, either you find this folder, which is the installation's folder through the terminal, you know, by typing cd desktop, because the Computer Vision A-Z folder is on my desktop, and then cd Computer Vision A-Z, then cd installations. There we go and then you press enter, but maybe that's not the best way if your Computer Vision A-Z folder is somewhere hidden in your system.

So in that case, what you can do also is just take the YAML file that corresponds to your system. So, for example, mine is Mac, so I'm copying this. I'm putting it in my main folder, which is hadelin here. I can paste that here. All right. And now, since my terminal is in the right folder [unclear], which contains my YAML. Well, I'm ready to type the command to execute the code. So as you want, it's whether you are comfortable not with navigating inside your system.

That's the two possibilities. The only thing that matters right now is that you're terminal or Anaconda prompt is connected to a folder and the YAML file corresponding to your system must be in that folder. So if that's the case, what you only need to do is type conda env create minus f, then virtual_platform, and then if you are on Mac, you type mac, if you are on windows, you type windows and if you are on Linux, you type Linux. I am on Mac Mac.

And then don't forget the dot yml, and well, that's all; you press enter and this will install everything. And at no time will you ever have to install anything else. So let's press enter and let's see the magic. There we go: using Anaconda API, fetching package metadata, and it's going to install everything now and this shouldn't take a while. This should take like one minute or two, let's see, solving package specifications and there we go. Isn't it beautiful?

Everything is being installed and we won't have to bother about this after that. So that's pretty exciting. That's a new feature. That's the virtual platform behind the scene. You know, we installing a virtual environment. But of course, then you will have the virtual platform, the graphic virtual platform on the SDS website, which is still in development. So beautiful. It's going to take maybe one more minute. So let's see. So as you can see, it's installing some packages like FFmpeg because we will be working on some videos.

It's installing Python three point five and not Python three point six because Python three point six have some issues with PyTorch. It's installing PyTorch, which of course, because PyTorch is the most powerful to implement neural networks. It's installing OpenCV, it's installing SciPy, it's installing, well, everything we need and even some more stuff that's like, uh, you know, very useful bits that we won't be using it. But it's because of the dependencies.

You know, when you install one package, you have to install some dependent packages. So but anything you'll have everything you need. OK, so I think that was the last one to install. And now you just need to wait a few more seconds and we will be ready to start very soon. I'm so excited. I'm so excited because then I will show you right now the folder that contains all the models and we will test the virtual platform to make sure that it works. We will test it with the first model.

So let's see let's see what's going to happen. All right. Yeah, that looks like it's the end. It's going to be the end in a matter of seconds. And there we go. Yes, perfect. So no error. Everything's fine. It tells you some stuff like to activate this environment, use source, activate virtual platform. Don't worry about that. You won't have anything to do about that. I will show you what to do right now. It's so easy. So let's do this. You can close your terminal or Anaconda prompt now and now what we're going to do is open Anaconda.

So for those of you who are on windows, you can find it by clicking on the windows button at the lower left corner and then find Anaconda 3, but you have to find Anaconda Navigator. And here on Mac I'm going to type Anaconda navigator like this. It's in my apps and there we go. And Anaconda is about to open, initializing. And here is Anaconda, and now the only thing that we have to do to connect to the virtual platform, there is nothing more easy.

You go to Applications on, then you click on this little arrow and here we go. Here is the virtual platform. You click on the virtual platform. It's loading. And now we are connected to the virtual platform inside Anaconda. That's beautiful. So now the only thing that you have to do left is just click on launch. You know, that's the IDE we're using, Spyder. You click on launch and you'll be inside of a beautiful studio which will use to execute the models that we go.

So I'm going to quickly present Spyder. This is the editor where you have your code. This is the IPython console. Make sure that you have the IPython console and not the Python console. Here you have three windows: File Explorer, where you have all your files, your folders. So we will find the Computer Vision A-Z folder; Variable Explorer, where you have all the variables you create and help if you need some help. Sometimes we will get to the help to get some informations of the objects classes we're going to use.

But the first thing we're going to do is we're going to go to file Explorer and find the Computer Vision A-Z folder. So as you saw, it is in my desktop. There it is, Computer Vision A-Z. And now we're going to test the virtual platform to make sure that it works. So I'm going to click on Computer Vision A-Z, and let's test, for example, module one, face recognition. So in each of the folder modules, you will have two codes, the commented version of the code and the code without comments.

So the commented version of the code is the name of the module, face_recognition, underscore commented, and the non-commented version of the code is face_recognition underscore no comment. You can find the same for the other module. two, object detection: object_detection_commented, object_detection_no_comment. And for GANs: dcgan_commented, dcgan_no_comment. DCGAN means deep convolutional GAN. And then you have some other files, which are some other Python files or XML files or some folders that contain some tools that are required for the models.

So, for example, here for face recognition, the tools are two cascades, one cascade for the eye and one cascade for the face. These are XML files and that's just to be able to detect the eyes and the face with OpenCV. But the code, the heart of the code is one of these files. So you have the commented version of the code and we together are going to retype the code line by line so that you can understand what's going on. But for example, I'm double clicking on face_recognition_commented, and we're going to test it out right now.

So as you can see, each line of code is commented. That's the same for the other code. And to test it, we simply need to select the whole code by pressing command and control a and then to execute we simply press command or control enter and there we go. Is it working? Yes, it is. I'm going to show that to you right now. Here it is. That's the result of module one, so hi, guys. Welcome. Welcome to my place. This is actually where I'm recording all the tutorials.

So this is face recognition. As you can see, we detect very well my face in blue and my eyes in green. So that's one of the models we implement. And of course, that's a very classic example. But don't worry, the more you will progress and of course, the more you will get to some very, very powerful models, especially the one for object detection and the one for module three. Um, and also this virtual platform, will being updated through time, will add some new stuff, some new models.

So make sure to keep in touch with it. All right. So I'm going to press Q to exit this. There we go. So that works very well. We don't have to test it for the others. I actually tested it 10 times to make sure that it works. I tested it on Linux, Windows and Mac. So you should not have any problem. All right. So I hope it's clear. I hope you manage to get to where I am right now, executing this code. If it's not the case, you can ask some questions in the Q&A.

We will assist you. There is a great support team that will be very happy to help you. All right. So I can't wait to start coding on this. And until then, enjoy computer vision.

004 Face Detection - Step 1_en
==============================

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.

`uv run python 1.face_recognition_nocomment.py`

Hello and welcome back to Module one, face recognition, you had your intuition lectures with Kirill to understand how Cascade's work. So now we're going to put them into action and we're going to put them into action to do some face recognition. And we're going to do it through the webcam. That is, that I'm going to put on my webcam and we're going to try to detect my face and my eyes and some extra stuff that will be for the homework. But that's what we'll be doing.

We will be working with the cascades, that is with OpenCV, to do this face recognition. So as you can see, I launched my Spyder in my virtual platform environment, which is a virtual environment. And now the first thing that we have to do when launching Spyder is to find the right folder, because this folder is going to contain the Cascades XML. And so we need to be in this folder because we will be calling the Cascades to execute our code. So let's do that right now.

We're going to go to file Explorer. Then we're going to go to our Computer Vision A-Z folder, which is right now on my desktop. So you go into this folder and you go to module one, face recognition, the first module of this course. So I'm very excited to start this. And actually, right now, I want to tell you that the more we evolve in the course, the more the models will be working with will be powerful. And that means that actually OpenCV is great, but it's definitely not the most powerful models of this course and of the virtual platform, some of you might have noticed that it is no longer under development.

We have some much better models today. We will see that with object detection for object detection, we will be using something much more powerful than OpenCV. I will let you find out about the surprise. But still, OpenCV is going to do some great stuff here for face recognition. But keep in mind that you should really follow the course until the end because we will be working with some much more powerful models. But let's start with OpenCV. So this is the right folder.

Make sure that you're in the right folder. And now I'm quickly going to describe the folder. So we have four files. The first file is the code that we're about to implement right now, but the commented version of the code. So if you open this file, you will have each line of the code commented. So that's in case you don't have time to watch the video. But really, I strongly recommend to watch the video because I will be saying much more than the comments.

And this is actually this face_recognition.py file, and this is actually where we're going to implement the code. Then we have the cascade for the eye. That's the cascade that we'll use to detect the eyes on the webcam. That is my eyes. But you will use the code to detect your eyes, too, and the cascade to detect the face. So these are XML files that are very important, but this is what we'll use from OpenCV to do these face detections. So there we go.

That's the folder. Make sure that you have all these files and now we're going to start. So as you can see, there is this first code section here, importing the libraries. And of course, the only library that we need here is OpenCV, and that is cv2. Make sure you import cv2. I'm going to execute the whole code in the end, but make sure that you import cv2; that's entirely compulsory, and the reason why we don't import much more is that actually we're not doing some deep learning here.

If you noticed and intuition lectures, the Cascades are actually not some neural networks. There is a deep series of filters, but this is not a series of layers. So OpenCV cascades are not based on any neural networks. And that's why for OpenCV, we don't need to import any neural network libraries like the torch libraries or TensorFlow or anything. We just need OpenCV, and what we need from OpenCV is mainly the Cascades, and that is exactly what we're going to do now.

We're going to be loading the Cascades, one cascade for the face and one cascade for the eyes. And to do this, we're going to create two objects because these are going to be some objects of some class that it's called Cascade Classifier. And this class will take as argument exactly the XML file that contains the cascade. So the first object will take as argument while the frontal face cascade and the second object will take as argument the eye cascade. So let's do this.

We're going to create the first object here for the face and we're going to call it face_cascade. All right, so that's the object. And now since it's an object of some class, we need to call the class. Now, this class is actually a class of the cv2 module from the OpenCV library. So dot, and here we type the name of the class, which is CascadeClassifier. All right. And as I just said in argument here, we just need one argument, which is the name of the XML cascade, and since we're starting with a face, well, we need to input exactly haar

cascade underscore frontalface underscore default dot xml, but we need to put that in quotes. There we go. Let's do that. haarcascade underscore frontalface underscore default, and there we go, dot xml, and that will import the cascade for the face. So as a reminder, the cascade is a series of filters that we will apply one after the other to detect a face. All right. So now we're going to do exactly the same for the eye. So I'm copying this line to be efficient and paste it here.

And I'm just going to replace face_cascade by eye_cascade. All right. And of course, here I need to replace haarcascade_frontalface_default.xml by haarcascade_eye. So I'm just selecting this and replacing it by eye. There we go. So now we have our two cascades, the cascades of the face and the cascades of the eye. So perfect. We're ready to move on to the next code section, which will be about implementing a function that will do the detection itself, that will use those cascades to detect the face and the eye.

But you're going to see that there is a little trick, which is about computations, efficiency, and that is we're going to do the face detection on the global referential, the main referential, but we're going to do the eye detection in the referential of the face, and that will save us some computation time. All right. So let's do that in the next tutorial. And until then, enjoy computer vision.

005 Face Detection - Step 2_en
==============================

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.

`uv run python 1.face_recognition_nocomment.py` 

Hello and welcome to this new tutorial in the previous tutorial, we loaded the Cascades, and now that we did that, we are ready to define a function that will do the detections. So we will make that function in two or three tutorials. We will start by defining it and getting the coordinates of the rectangle that will detect the face and then the eyes. Then we will have a for loop that will iterate through the different faces that are detected in the video.

And so for each of these faces, we will draw a rectangle indicating that face, and also inside each of these faces, we will detect some eyes. So that's what this function is about. And let's implement it right now to define a function in Python, we have to start with def and then we need to give a name to this function. We were going to call it detect. There we go, detect, and now we need to input some arguments. So since this function is going to be applied on single images and that is going to return for each of these images, the same image with the rectangle that is detecting the faces and the eyes, well, it's going to take as input an image.

It's going to be the different images of the video coming from the webcam. But this function works on single images one by one. So that's why we can't input the video directly. We have to apply it on images. But as you saw in the intuition lectures, a cascade works on black and white image. So what we need to do is first get the black and white version of the image, but also the original image, because at the end this function will return the original image with the rectangles.

It will not return the image in black and white. So that's why right now what we need to take as arguments is grey, which is the black and white image. That is the image in black and white, and also the original frame, the original image, which we will call frame. And that's our two arguments. Perfect. We need to add a colon now and then enter to go inside the function and define what we want it to do. All right. So as I said at the beginning of this tutorial, the first thing we need to do is get the coordinates of the rectangle that will detect the face.

And so we're going to get some tuples of four elements X, Y, W, H, X and Y are the coordinates of the upper left corner. W will be the width of the rectangle and H will be the height of the rectangle. But since we're going to get several tuples of these four elements, well, we're going to put all these tuples in a variable that we're going to call faces and we're going to get these tuples thanks to a method of the Cascade classifier class, which is the detectMultiScale method.

All right. And in order to get this method, we need to take the object of the Cascade classifier class. And since right now we're working with the faces, we're trying to get the coordinates of the rectangles, detecting the faces, well, we're going to get this method from Face Cascade. That's our object for the face to face Cascade and then Dot. And then that's where we can use the detectMultiScale method that will get us the coordinates of the upper left corner and the width and the height of the rectangles detecting the faces.

So now this detectMultiScale method takes several arguments. The first one is, of course, the image in black and white, because, as we said, Cascade's work on black and white images. So grey, that's the first argument. And then it's going to take two other arguments which are going to be, first, the scale factor, which tells by how much the size of the image is going to be reduced or equivalently by how much the size of the filter is. That is, the kernels will be increased.

So that's the same. And we're going to take a scaling factor of one point three, which means that the size of the image will be reduced one point three times. And then the last argument, which is the minimum number of neighbors. So if you remember the intuition lectures, you saw that in order for a zone of pixels to be accepted, well, you need to have at least a certain number of neighbor zones that are also accepted. And that certain number is exactly the minimum number that we're going to input right now, and that is going to be five.

So that means that in order for a zone of pixels to be accepted, well, at least five neighbor zones must also be accepted. So that's what this is about. And so now I suspect some of you will ask why one point three and five? Well, the reason is that we get some really good results with these numbers, and that's why we're getting them. But of course, that's due to experience. We experiment them and it turns out that's one point three and five is a good combo to detect some faces with the webcam.

All right. So there we go. We have our faces. So as a reminder, faces are tuples of four elements, X and Y, which are the. Coordinates of the upper left corner of the rectangle that will detect the face and W and H, which are respectively the width and height of these rectangles, perfect. So now we're going to start the for loop, and actually we're going to iterate through the different faces, because we have several tuples. And for each of these faces, we will draw the rectangle and inside these rectangles will detect some eyes, but we'll do that in the next tutorial.

So until then, enjoy computer vision.

006 Face Detection - Step 3_en
==============================

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.

`uv run python 1.face_recognition_nocomment.py`

Hello and welcome to this new tutorial. So in the previous tutorial, we started to define our detect function, which takes as input the gray, that is the black and white image and that same original image, which is frame. And we started to get the faces tuples, which are not only the coordinates of the upper left corner of the rectangle that will detect the face, but also the width and the height of these rectangles. So we got this thanks to the detectMultiScale method.

And now we're going to start a for loop that will iterate through these faces. And for each of these faces, we're going to draw a rectangle and we will detect some eyes. So let's start this for loop, for, and we're going to iterate through the faces. And as we said, the faces are tuples of four elements, X and Y, which are the coordinates of the upper left corner of the rectangle detecting the face W, which will be the width of the rectangle and H, which will be the height of this rectangle.

So for x, y, w and h in, then obviously faces, because faces contains exactly these tuples of x, y, w and h. So that's it, that's the beginning of the for loop. And now we are ready to enter inside the loop to say what we want to do at each step that is for each faces. So the first thing we want to do very simply is to draw the rectangle. And actually this is very simple. That's why we're using OpenCV. We have a function for this, which is the rectangle function very simply.

So what we need to do, what we simply need to do is take cv2, our OpenCV module, then dot and then this rectangle function, and this rectangle function takes several arguments. The first one is frame. Of course, you know, we want to specify on which image. We want to draw the rectangle. All right. So Frame is our first argument and then we need to input several more arguments. A second one is the coordinates of the upper left corner of the rectangle.

And that we have it because that's exactly X and Y. So that second argument is exactly the couple of these coordinates, X and Y. So that's the second argument. Then the third argument is going to be the couple of coordinates of the lower right corner of the rectangle and that we can get it by taking X plus W. and y plus h, because W is the width and H is the height. So that gives us exactly the coordinates of the lower right corner of the rectangle. Then we need to pick a color for the rectangle, so that's going to be exactly our next argument.

And, you know, to specify a color, we need to use the RGB code 255, 0, 0, and then for the eyes will pick a different color, will pick, for example, green. So we will put zero here, 255 here and zero. But anyway, that's the fourth argument for the color. And then we need to put one last argument, which is not very important, but that's just going to be the thickness of the edges of the rectangles. So we're going to pick two is just in order to have some nice rectangles.

And that's not very important. That's just for the form. But two is a good choice. You will get some nice rectangles for the faces. All right. So congratulations. We actually detecting the faces, draw the rectangles. Now we're going to do the same for the eyes. But as we said in the previous tutorials, well, we're going to do that in the referential of the face to save some computation time. So we will take care of these eyes in the next tutorials.

And until then, enjoy computer vision.

007 Face Detection - Step 4_en
==============================

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.

`uv run python 1.face_recognition_nocomment.py`

Right, in the previous tutorial, we detected the faces using the detectMultiScale method from our face_cascade object, and we gather the coordinates and the width and the height of the detected rectangle.s in faces. We iterated through the faces to draw the rectangles around them. And now now that we have those rectangles, we can detect the eyes because we are actually going to detect the eyes in the referential of the faces. That is in the referential of these rectangles.

So the first thing we're going to do to detect the eyes is is to get two regions of interest inside the rectangles. And why two regions of interest? Because we need one region of interest for the black and white image in which the cascade is going to be applied to detect the eyes. And, of course, one of the region of interest for the original colored image, because we will draw the rectangles in the original color image. So let's get these two regions of interest.

So the first one for the black and white image, I'm going to call it roi underscore gray. And I'm going to take my gray image, that is the black and white image, and I'm going to take the zone of the rectangles, which corresponds to the first range, y colon y plus h. H is the height and then same for X, which is the X coordinate of the upper left corner of the rectangle. And we're taking the range from X to X plus the width which is W. All right.

So now we have our zone of interest which corresponds exactly to the zone inside the detected rectangle. But remember, we need to do that. We need to get a region of interest for both the gray images and the original color image. So I'm introducing a new variable here, which is going to be roi_color this time, for the original color image. And therefore, I need to take here not gray, but frame, which is my original color image and the same zones of coordinates.

All right. So now we have two regions of interest inside the rectangle, detecting the faces both in the black and white image and the colored image. And now now that we have this, we can detect the eyes and we're going to detect them in the region of interest of, of course, the gray image, because the Cascades are applied in black and white images. And so how are we going to detect the eyes? Well, we're going to do exactly the same as what we did for the faces.

We're going to introduce a new variable, which we're going to call eyes. Then we're going to take our eye_cascade object from the Cascade classifier class. And we're going to apply the detectMultiScale method to detect the eyes, that is, to get the coordinates of the upper left corner of the rectangle, detecting the eyes and the width and the height of these rectangles. So basically, what we simply need to do is take this and paste it here, replace here faces by eyes. That's a new variable to get these tuples of coordinates, width and height for the eyes, the rectangle, detecting the eyes.

And here we, of course, need to take not our face_cascade object, but our eye_cascade object. And then same detectMultiScale method; detectMultiScale is a method of the CascadeClassifier class. So we can use it for as many objects of the Cascade classifier class as we want. And then do we need to replace here gray by something?. Yes, of course. Because we're detecting the eyes in the referential of the face that is the zone inside the rectangle, detecting the face that's just in order to save some computation time.

So of course, we need to replace Gray here by the region of interest in black and white. And that is roi underscore gray. Perfect. And then are we going to change these numbers here? I remind that this first one here corresponds to the scale factor by which we reduce the size of the images or equivalently, by which we increase the size of the filters. That is the kernels. And yes, we're going to replace it by one point one. Again, this is by experimenting.

We get some good results with that, some fast results. So one point one. And then are we going to keep the same number of minimum neighbors? I remind this is the minimum number of zones around the accepted zone to be accepted. And yes, we are going to replace it by three. That will give us some good results. All right. So we now have our eyes. That is a couple of the coordinates of the upper left corner, the width and the height of the rectangle surrounding the eyes.

And so now we are ready to start a new for loop in which, well, again, we will draw the rectangles around the eyes. So we'll do that in the next tutorial. And until then, enjoy computer vision.

008 Face Detection - Step 5_en
==============================

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.

`uv run python 1.face_recognition_nocomment.py`

Hello and welcome to this new tutorial. All right, so we just detected our eyes thanks to the detectMultiScale method that we applied from our eye_cascade object, we gathered the coordinates of the upper left corner, the width and the height of the rectangles, detecting the eyes, in eyes. And now what we only need to do is to draw these rectangles. And we're going to do it exactly the same way as how we did it for the faces. We're going to start a new for loop here inside the first for loop because we are drawing these rectangles in the referential of the face.

So what we're simply going to do is take this for loop copy pasted here. There we go. And now we just need to replace some things. So. So first we're going to introduce some new variable names for, well, the coordinates of the upper left corner of the rectangle, detecting the eyes. So we're going to call them ex, ey, and then the width of these rectangles, so ew, and the height of these rectangles, eh. And that's not in faces; that's going to be in eyes. There we go.

So for my two eyes, they're going to be two rectangles and we're getting the coordinates of these rectangles, the width and the height then which we want to do is draw these rectangles around my eyes, your eyes when you execute your code. So same we're taking the cv2 module from the OpenCV library,. The rectangle function here. It's the image on which we want to draw these rectangles. So that's not frame but roi underscore color. We want to print these rectangles in the colored frame and then here we need to input the coordinates of the upper left corner of the rectangle, detecting the eyes that's ex and ey, as we said here, and here, that's going to be the lower right corner of these rectangles and that's therefore ex plus ew, ew is the width, and ey plus eh, eh the height.

So that just basically gives us the coordinates of the lower right corner of the rectangles. Then we're going to pick another color because we want to differentiate the rectangles for the face and the rectangles for the eyes. So now we're going to choose greens and putting a zero here and two five five here. That's the RGB code. You can check it on line. And here. What was that about? Well, remember, there was just the thickness of the edge of the rectangle.

We're going to choose two as well. That's not very important. We will get some perfectly visible rectangles. All right. So I think we have everything now. We have all rectangles for the eyes. So this second for loop is actually over, so we can go back in the first loop. And the good news is that the first for loop is also over because we just wanted to detect the faces and the eyes and draw the rectangles. So that's over. We can go back here in the main section of the function and actually we only have one line left to type, which is of course, to return what we want.

And what do we want to return? Well, we want to return the original frame with the rectangles, detecting the face and the eyes. So why do we need to return? Well, we simply need to return frame because on this frame we printed here with this line of code, the rectangle surrounding the face and also with this line of code here, the rectangles surrounding the eyes, because roi_color is a sub zone of the frame. That's what we specified here. roi_color is a sub zone of frame here.

And so by printing this rectangle in roi_color, we're printing the rectangles in the frame. So frame now is the original image with the rectangles detecting the faces and the eyes. So our function is over. Congratulations. We are ready to move on to the next step. Now, this will just be about, you know, turning on the webcam, applying the detect function on the streaming images coming from the webcam. So remember, this detect function is going to be applied on each image one by one, but at a very high rate and therefore, even in real time, will be able to see in the video coming from the webcam some rectangles surrounding my face and my eyes.

And if you're executing at the same time, your face and your eyes. So we are actually getting close to the final results. I can't wait to show you this, but first, let's write the code to apply the detect function, and we'll do that in the next tutorial. Until then, enjoy computer vision.

009 Face Detection - Step 6_en
==============================

See the code [here](./1.face_recognition_nocomment.py) and run the below command from terminal.

`uv run python 1.face_recognition_nocomment.py`

Hello and welcome to this new tutorial. Today we're going to do the face recognition with the webcam by applying the detect function that we made in the previous tutorials on each of the images coming from the webcam. All right. So let's do this. And if that doesn't take a while we might actually see the results at the end of this tutorial. So the first thing we need is the last frame coming from the webcam because that's on this last frame that we will apply the detect function and so to get this last frame we're going to create an object of another class which is video capture.

So that's a class working on the web cam and basically this object will contain several entities several informations and one of them will be the frame. The last image last frame coming from the webcam. So this object is going to be called Video underscore capture because this is actually an object from the video capture class which is a class of the cv2 module. So let's not forget cv2 here, video capture class and that class takes one argument actually which is 0 or 1: 0

if it's the webcam of the computer and one if it's a webcam coming from an external device that is if you have an external webcam that you plugged into your computer. I'm going to use the webcam of my computer the internal webcam so that's going to be zero. But if you have an external webcam you will have to put one here. All right. So that's basically all we need to do to get this video capture object that contains the last frame coming from the webcam.

And now we are ready to start the loop to apply the detect function on all the images coming from the webcam that we get thanks to this video capture object and on all these images. we will apply the detect function to detect the face and the eyes. So that's why we're going to start a loop now which is not going to be a for loop because it's going to be an infinite loop and we will break it by using the break trick. And by then you know you can end the loop by just typing break and actually break will be applied.

if we type Q on the keyboard to turn off the webcam. So this while loop. The trick is to do while here and then True, which means we repeat infinitely until the break. All right. So what is the first step in it to do. Well the first step is to get the last frame coming from the webcam and to get it. We're going to use a method from our video_capture object, which is the read method and this read method returns two elements and the second element is the last frame coming from the webcam.

And since we're only interested in that we're going to use this trick here underscore frame because the read method returns two elements and we are only interested in this one. And the fact that we're putting an underscore here means that we won't get the first element returned by this read method. All right and so now we need to call this read method to get the last frame of the webcam and to do this since this method is a method of the video capture class.

Well we need to take our video_capture object, then dot and then read with some parenthesis. Perfect. That gets us the last frame of the webcam and now we are almost ready to apply the detect method. Remember the detect method not only takes the frame as input but also the gray that is the black and white version of the frame and therefore we need to do something here to get this black and white version of this frame that we just got thanks to the read method of our video capture object.

And to do this we're going to use the cvtColor function. cvtColor is a function of our cv2 module that allows to do some transformations on some frames. So there will be some transformations on our original colored frame and this transformation will be of course to convert this color image into black and white so that we can get the second argument here Grey which will be the black and white version of this frame. So let's call it actually gray black and white version of the frame.

And now we're going to take our cv2 module, because we want to take the cvtColor function, which takes two arguments the first one is of course frame because that's the image we want to convert into black and white. And the second one will be cv2 dot, all in capital letters, COLOR underscore BGR2GRAY. So what is this? This argument cv2.COLOR_BGR2GRAY does, in fact, an average on blue green and red and that's to take a scale of gray because you know cause the Cascades are applied on the gray images.

But in order to get the right contrast of black and white well we need to do some average on the blue red and green to get this contrast. You know if we have some parts of the images that are with dark colors and some dark red blue green Well we will get some dark gray in the great image. So that's just a trick to obtain the right shades of gray. All right Then I think you guess what we have. We have frame, the original color image and gray which is the black and white version of the image.

So we are ready to apply the detect function. We have the two arguments, gray and frame. So basically we're ready to get the original image with the detected rectangles detecting the face and the eyes. So we're going to introduce a new variable here that we're going to call canvas and that will be the result of the detect function applied to our frame which is the last frame captured by the webcam and gray the black and white version of this frame. So what we simply need to do here is to call our detect function and then apply gray and frame gray and frame and that will get us the last streamed image of the web cam with the rectangle detectors. Okay.

Then we need to use some more tricks. The first trick we need to do is to display in an animated way all the successive outputs that is all the successive processed images in a window. And to do this we're going to use from our cv2 module the imshow function. So that's that is just a function that will do that for you. Display all these processed images in an animated way in a window. And so this imshow function takes two arguments. The first one is video and the second one is the canvas canvas which is the output of the detect function.

That is the original image coming from the webcam but with the detected rectangles. Right, then we need to use another trick which will be used to stop the webcam and the face detection process if we press Q on the keyboard. So the trick to do that is to add an if condition saying that if cv2.waitKey, and you put one, and 0xFF equals equals ord, and in some quotes, q. That's Q on the keyboard. So if this, then what do we want to do? Remember where I told you about the while loop the infinite loop.

Well we want to break the process that is set stop everything. So this while loop will be over and that will allow us to end the process. So basically it's not very important to understand the techniques and syntax of this. This just means that if we press Q on the keyboard, Well this will break the process. No more facial recognition. OK. Perfect. So actually the while loop is over so we can just go back to the main code and we have only two things to do left.

The first thing is to turn off the webcam and to do this we take our video capture object and we're going to use this release method to exactly turn off the webcam, and eventually we need to destroy the window inside which all the images were displayed and to do this we take our cv2 module and then dot, and then we're going to use the destroyAllWindows function, and there we go the code is over. Congratulations. Now we're ready to detect our face and our eyes.

So let's do it right now because everything is ready. So here we go. I'm selecting all this. You have to select all this code. Make sure that you are in this folder to be able to load the Cascades. And if that's the case just press command or control enter. There we go. The code is well executed and hi guys. Welcome to my place. This is actually where I'm recording all these tutorials for you. So super happy to have you here. As you can see well we are detecting very well my face and my eyes.

I think that's the case for you too when you execute your code. So of course sometimes we see some false positive. We can see some rectangle around my mouth detecting the eyes; OpenCV thinks that's my eye. But if I don't make too much expression or if I don't talk, there we go. We have this blue rectangle detecting my face and these two green rectangles detecting my eyes. So there we go. That works pretty well. If you are not 100 percent convinced of the power of this model Well remember that in the next modules we'll be using some much more powerful models. OpenCV

definitely doesn't contain the most powerful models. We actually saw it for module 2. Module 2 will be about object detection, and we actually tried OpenCV to detect some very cute bouncing dog that we actually filmed ourself. But it really turned out to work very bad. So instead we implemented a much more powerful model based on neural networks. So hold onto that. This is going to be interesting and mostly much more powerful. So I was very happy to show you this.

This was just a warm up. Keep up the good energy for what's coming next because it's going to be much more challenging but also much more fascinating. So I'll see you soon for the next module object detection. But first I'll give you a little homework. This will be the homework of this module one face detection and this will be about detecting some of the features in the face. So good luck with that. And until then enjoy computer vision.

## 04 - Homework Challenge - Build a Happiness Detector

002 Homework Challenge - Solution (Video)_en
============================================

[text](https://github.com/opencv/opencv/tree/4.x/data/haarcascades)

Hello and welcome to the homework of Module one, face recognition. So this homework was about building a computer vision application that can detect smiles, which can be very useful today, as indeed, some businesses consist of building some computer vision tools to understand customers reactions when, for example, they're watching a movie. So it is widely used in the cinema industry, the movies industry. Some companies indeed use some computer vision tools to recognize customers expressions when they're watching a movie, to understand what makes them smile, what makes them sad, what makes them have strong emotions so that they can understand the customers and then, for example, recommend some new movies which will boost their emotions.

So today we're going to do exactly that, but only with the smile part. We're going to make a computer vision tool that will detect when a person is smiling. And now I get to say congratulations to the people who managed to make this smile detector. But also I want to congratulate the people who tried to do this homework. Trying is also very important by trying. We always progress. We always learn some things, even if we don't succeed. So what matters is to try hard.

So on that note, we're going to start the solution of this homework. And the solution of this homework will include everything from the research phase, because indeed, when you were a computer vision scientist or even a machine learning scientist or an engineer, well, there is always the research phase to, you know, look for some solutions. So I included this research phase in this tutorial. And this research phase consists of finding the Haar cascade that will help us build this smile detector.

And then, of course, we'll proceed to the implementation phase and we'll, of course, use the previous code to be more efficient. And then eventually we will watch the results. In phase three. We will notice that this is not optimal. And therefore, in phase four, we will try to improve the code, improve the computer vision application to make a much more accurate smile detector. So let's do this. Let's start with phase one, the research phase. So as you can see, I'm on Google right now.

We're going to do our research online to find the right cascade to detect smiles. And so what I'm going to do and actually we'll find a place where you have all the Cascades in case some of you were wondering about that. So what I'm going to do, I'm going to type here, opencv haar cascade. It's actually the first here, opencv haarcascade. Let's do this and let's see what we get. OK, so we get a couple of links. The first one is some OpenCV documentation on the OpenCV website.

That's not what we're interested in. Then the second one is still in the OpenCV documentation, but that's still not what we're interested in, because that's not where we'll find the Haar cascade. However, on the third link, we might have something interesting. This third link is actually the GitHub repository of OpenCV. So if we click on the link, what will we find? Well, we will find all the different cascades that allow to detect features. Most of them are face features, not only human face features, but also, as you can see, cat face features.

This one, for example, can detect a frontal face of a cat. So if you have a cat, you can play with it. And also it can detect some weird things like, as you can see, Russian plate number. So why not if you're in Russia? Well, feel free to practice to make tools to detect Russian plate numbers. And what do we see in all these Haar cascades? We see the haarcascade_smile.xml, and that's the one we'll use to build our smile detector. But you're going to see that it's not that easy.

We will need to change some parameters in the implementation to make it work better. So that's the first step of this homework. Finding the haarcascade_smile.xml. Congratulations if you reached that step, that's already excellent. So now how do we extract this Haar cascade? If some of you try to right click and then do something like Save Link as well? This will not work. The best way to extract that Haar cascade is to open it. I just clicked on it.

It should open right now. There we go. And inside you will find the whole cascade XML for the smile. And so what you can do then is copy all this text here. And the efficient way to do this is to scroll down all the way down and then press the shift key and then click again to select everything. Then you copy and you paste it in a text editor and you save your file by giving the following name, haarcascade_smile, and of course dot xml. This will work for sure. You will make sure to have the right haarcascade XML for the smile.

And so that's exactly what I did. I copied that, pasted it in text editor and saved it under this name. And so now what we're going to do is open Anaconda, Because, again, I really want to make sure you don't forget to connect to the virtual platform. So there we go. Let's do that right now so that we don't forget virtual platform that I remind contains all the packages, preinstalled to to all the computer vision models that we will implement in this course.

And then we're going to launch Spyder, and I'm going to show you what I prepared. So I prepared actually a folder, a homework folder in module one that contains this haarcascade XML for the smile that we just made. And so now let's go to file Explorer. Let's go to the folder that contains your Computer Vision A-Z. I'm taking this folder because in module one I added a new folder that I called homework, and that contains this new haarcascade_smile.xml that I've created.

This homework folder will be provided in the next tutorial, which will have the form of an article and you will get this homework folder that contains the four files here. The first two files you recognize them are XML for the eye and the face because we will still be detecting the eye and the face. But then it contains this new haarcascade XML for the smile, and the homework solution, that is open right now and inside of which we will implement the solution.

All right. So if you're ready, let's proceed to phase two, the implementation. All right. So as I said in the beginning of this tutorial, we're going to do that efficiently and to do that efficiently, we're going to take our face recognition code that we implemented through all the module one where we detected the face and the eye and we're going to simply copy paste the whole code. So I'm copying it right now and I'm going to close this because we don't we won't need it anymore.

And I'm going to paste this code inside the homework solution. So good news. Now we simply need to add something that will detect a smile in my face and your faces, of course. So according to you, what do we need to do now? Well, as you can see in the first code section, we load the cascade. So, as you might guess, we need to load the cascade for the smile. And that's exactly what we're going to do. But before we do that, let's not forget to go back to the homework folder, because that's the working directory folder.

We need to be in that folder because it contains this smile cascade. So what I'm going to do now, I'm going to copy this line pasted below and replace eye_cascade by a new object that will represent the smile cascade itself. And so I'm going to rename it smile_cascade. And of course, what do I need to do? I need to change the input here by the right input and the right input is no longer haarcascade_eye.xml. It is haarcascade_smile.xml. Perfect. Now we have the smile cascade.

We not only have the XML, we also have the smile_cascade object. Great. The next step. Let's move on to the second code section here where we define that function that will do the detections. And so inside this function we need to add the code that will detect a smile in the face, or multiple smile's if there are multiple faces and draw the rectangles around the smiles. So there we go, let's do this according to you. Do we need to do that in the referential of the face like we did for the eyes?

Well, the answer is, of course, yes, because we cannot have a smile if we don't have a face. So I'm going to copy the three lines here that corresponds to the detection of the eyes. And I'm going to paste that here. Right. So these are the same that correspond to the detection of the eyes. And then we're going to make the right replacement to make the detection of the smiles. So the first thing that we need to do, of course, is replace this eyes object here by smiles, that will contain, I remind the coordinates of the upper left corner of the rectangle that will detect the smiles,

if there are several smiles in the videos, that is, if there are several faces. And so this object contains the coordinates of the upper left corner of the rectangle, detecting the smiles, and also the width and the height of each of these rectangles. OK, so smiles. This is not eye_cascade, but this time smile_cascade, and from smile_cascade we use the detectMultiScale method that we will apply on the grey region of interest, which is the region of interest of the face with a scaling factor of one point one and a minimum number of neighbors of three.

So that's fine. Let's skip that for now and we'll see what happens. All right. Then we start this new for loop that will iterate through the different not eyes, but smiles that are in the face. So I'm replacing eyes. All right, good, but then we will replace the names of these variables here, we chose ex, ey, ew and eh for the eyes. And now since we're dealing with the smiles, we're going to replace ex by sx, ey by sy, ew by sw and eh by sh. That's safer, OK?

And then therefore for each smile detected, we are going to draw the rectangle around the smile. So we do that still in the region of interest this time the colored region of interest, because we want to have the original footage with the colors. Then of course we need to replace ex and ey by sx and sy, and same here, ex plus ew is replaced by sx plus sw, and ey plus eh we replace by sy plus sh. Perfect. And now let's choose a different color for the smiles.

So let's see, we have two five five zero zero zero two five five and zero. And so now let's choose zero, zero and two five five. That will give us a different color. Perfect. We will have three different colors to detect the face that will be in blue, then the eyes and green and now the smile will be detected in red. Perfect. All right. So that's it. That's actually done for phase two. We implemented the code to detect a smile. So now let's have a look at the results.

I'm going to execute this code and let's see if it manages to detect correctly some smiles. So I'm going to select everything here and press command and control, plus enter to execute. There we go. Here I am. Hello again, happy to see you again and congratulations, by the way, for those of you who reached this step with all the red rectangles in your face, don't worry about this. This is not our final answer. We will improve this. Of course, we don't have a good smile detector here, so we have to do something to improve this.

Indeed. So the face is correct, correctly detected the eyes of correctly detected, but we see some red rectangles all around my face. That's not good. So according to you, what do we have to do? Well, the answer is to. Choose some different parameters, some different parameters in our detectMultiScale method. So that's exactly what we're going to do. And in the end, we should have only one red rectangle around my around my mouth and only when I'm smiling, of course, we're making a small detector.

So let's do this. I'm going to press Q to quit. I just quit it. And now let's proceed to phase four, because phase three was about watching the results. Let's proceed to phase four to improve the code. So, as I said, we have to change the parameters and the detectMultiScale method. All right. So let's look at them one by one. The first one is roi_gray, Which is the region where we apply the detection according to you. Do we need to change that. Well, not really.

We're not going to replace it by gray, because then we will see some red rectangles all around my place. You know, if I have any shape of objects in my place that look like a smile, we will see a red rectangle around it. That will be not good. And believe it or not, that will be even worse than what we just got. So, no, we keep roi_gray because we want to make the detection in the referential of the face for the simple reason that a smile is in the face.

Then second parameter one, point one. Do you remember what this is about? This is about the scaling factor. And in fact, we're going to replace it by a new number. We're going to choose a larger scaling factor and we're going to increase it to one point seven. All right. This is not what will help the most improve the solution, but still it will help a little. But the parameter that will definitely make a difference is the number of neighbors. We really want to increase the number of neighbours, because in some way, the detection has to be much more thorough if we have a too low number of minimum neighbours.

Well, anything that looks approximately like a smile will be detected as a smile, and that will be not good. And that's why we obtained many rectangles in the previous detection. So we're going to considerably increase this minimum number of neighbours. Now, the right number is obtained with experimentation. That's another thing very common. When doing some computer vision or machine learning or AI, you always have to experiment. Well, this actually goes with research, but here we have to replace this number and I'm going to give you the right number now.

I mean, the number that works very well that will get us on one rectangle detecting when I'm smiling, when you're smiling and this number is twenty two, we increase the number of minimum neighbors from three to twenty two. And that's all we need to do to improve this computer vision solution. And now let's look at the results. I'm going to execute that again. There we go. Executed now let's see. All right, so hello again. Well, now, as you can see, I'm not smiling, I'm neutral and nothing happens.

And what does happen when I smile? There we go, we can see a red rectangle detecting and detecting when I'm smiling. I'm sorry for the non-natural smile, but I'm trying to make this work. All right, here, it works very well. We can we can try to still improve this, so I'm going to press Q, and I'm even going to increase the minimum number of neighbors of the eyes. And I'm also going to remove my mike because I think it's interfering with the detection.

So let's see. I'm going to increase the minimum number of neighbors of the eyes to also 22, and we'll see what happens. So there we go. Now we have for the eye, a scaling factor of one point one and twenty two minimum neighbors. And for the smile, we have a scaling factor of one point seven and twenty two minimum neighbors. Now I'm going to put my mike a little bit away from me, but not too far so that you can still hear me. I'm going to select that again.

Execute. And now let's see what happens. And here are the results. OK, so first of all, we see that the eye detection works much better. I'm trying not to smile so we can indeed see the two green rectangles around the eyes and not any around my nose as we could observe before. So right now I'm having a neutral face and not smiling. And what does happen when I smile? We see the red rectangle, cool. And then what happens when I don't smile? No smile, smile.

Smile, no smile, smile, no smile, OK, it seems to be working very well, the eyes work much better than before. I'm glad we improved this and the smile is really working. Well, not only we see only one rectangle when I'm smiling, but also it only appears when I smile. All right, perfect. So that's done for the homework. Congratulations, if you reached that phase, that is if you manage to make this smile detector by changing the parameters to make it work, that was not an easy homework.

We had several things to do, several phases to go through. But if you managed to get this, you know, face detector, eye detector and smile detector, well, really, congratulations. And again, for those of you who didn't obtain this but still tried and spend some time trying to get a good smile detector, well, congratulations to you too. I believe that also made you progress. Definitely. So now it's actually the end of module one face recognition. I was very happy to do this first module with you.

Now we're going to take things at the next level with object detection. We're going to build a state of the art computer vision model that beats any other model for object detection. It's SSD model, Single Shot MultiBox Detector. So I look forward to starting module two with you and until then, enjoy computer vision.

## 05 - Module 2 - Object Detection Intuition

001 Plan of attack_en
=====================

![135.png](./images/135.png)
![136.png](./images/136.png)
![137.png](./images/137.png)
![138.png](./images/138.png)

Hello and welcome back to the course in Computer Vision and welcome to this section on the single shot multi box detection algorithm. So plan of attack in this section, we will learn, first of all, how the single shot detection or SSD for short algorithm is different to others. And what are the innovations that it has brought in that helped it become one of the top algorithms in the world? Then we'll talk about the multi box concept, predicting object positions, how it happened, how SSD handles that, and the scale problem.

So some very important parts of SSD. We will definitely not cover everything related to SSD, But we'll look at some of the most important concepts underpinning the things that happen inside the SSD algorithm. So that should hopefully give you a better understanding of intuition and things when you go into the practical tutorials. And an important note is that we've got annexes at the bottom of the course annex number one is artificial neural networks, or ANNs, and annex number two is convolutional neural networks, or CNNs.

These are very important for this section because we will be heavily relying on a basic understanding of what convolutional neural networks are and how artificial neural networks are trained. So if you haven't seen these before, if you haven't seen these in our other courses, or if you haven't studied artificial neural networks or convolutional neural networks, and you need or you need a refresher on them, then I highly recommend going first to the annexes and going through them, understanding the concepts there and then coming back to the section, even though it will take time.

Those are quite long annexes. It will be very beneficial and will really speed up your how quickly you will grasp the concept that we talk about here. And on that note, I can't wait to get started with this section. I look forward to seeing you in the first tutorial, and until then, enjoy computer vision.

002 How SSD is different_en
===========================

![139.png](./images/139.png)
![140.png](./images/140.png)
![141.png](./images/141.png)
![142.png](./images/142.png)
![143.png](./images/143.png)
![144.png](./images/144.png)


Hello and welcome back to the course on Computer Vision. We've got an exciting section ahead and we're going to kick off by talking about how SSD or the single shot multiple box detection algorithm is different to others. So here, we're looking at this image. So here is an image and yeah, so we can see some sheep walking around on a field. And the question is, how would normally computer or object detection algorithms detect these sheep? Well, it's the sheep, as you can see, quite small.

And you not only need to look at the image, as we learned in the annex on convolutional neural networks, there, we were just looking at image and saying if something's present on the image or not here, we actually need to detect exactly where the sheep are and put those boxes around them to say that the sheep is here or the sheep is here and so on. And so what normally these algorithms would do is they would try to save time or try to save on the computational cost through certain tricks and hacks.

And of course, all of them, even SSD has its own tricks and hacks. But what changes is the tricks and hacks; those things have changed. And so previously, most are like a huge portion of the algorithms. What they would do is they would engage in something called an object proposal methodology. They would have some object proposal techniques. And basically. So you've got an image and of course, is a huge image. Normally these images are resized to smaller images and they were like their own algorithms work with smaller images and then maybe resize back and so on.

But like even on a small image, you still have the same problem that if you were to, for instance, cover this whole image with rectangles and then try to, you know, try to guess in which one there's a sheep or not, let's say here's a rectangle, here's a rectangle. You can see that most of them don't actually have the sheep. And you would be spending a lot of time finding these these sheep and a lot of computational cost and a lot of computation, and the algorithm would be slow, and that's a big problem.

And so what they would normally do is they would do this thing called object proposal, where they would come up with a way to break down the image, segment it into parts, to suggest where they could potentially be objects and where they could not be objects, for instance, by looking at the gradients in color. So if you look at this big chunk over here, it's all green. There's not much there's not much gradient. There's not much change. There's not much like it's all gradual and there's no there's no edges.

There's no there's a little bit of edges, but they're all kind of like it's all about the same kind of texture, same same color, more or less. And so there's no nothing changes radically even from like one neighboring pixel to the next. And therefore you could make a proposal that there is no object in here and then you would take this and, you know, maybe you would make a proposal that it depends on how you break it up, break it up like like in this you might say there's no there's no object here.

Then you might say that there's an object here because, you know, you can see the shadow. And again, we're not just detecting sheep. We're detecting ideally in the most complex of all challenges, detecting any types of objects that we're after. So, for instance, you know, sheep or we could be looking for mice and we could be looking for cars and we could be looking for giraffes, anything. So it's very dangerous to discard anything, any object, because then you might miss out.

And and then on the other hand, if you take this segment or if it's segmented like that or however it's segmented, you might you would see that you would first calculate the gradient that there is some kind of change happening over here. And there is an object proposal for this segment. And then we would dig into this further. And so that that way they save time. But as you can imagine, it's they would sacrifice accuracy because there's all lots of other details to it.

But in short, they would save computational cost, but they would sacrifice accuracy and miss object sometimes when it's kind of like it might be OK in some application, in other applications and like a very, very high percentage of accuracy, especially self-driving cars and things like that, you can't afford to sacrifice accuracy. But at the same time, you also need computational efficiency. So because it needs to happen in real time. Yeah.

And so what did SSD come up with? Well, let's have a look at this slide. SSD, They are the authors of SSD. They came up with a brand new solution. Oh, well, a very interesting solution. Where. They do everything in one shot. That's why it's called the single shot multiple box detection algorithm. It it can it just looks at the image once. It doesn't have to go back to it and doesn't have to do this object proposal. It doesn't have to then run many convolutional neural networks.

That's the part where the computational cost comes in. So if you if we go back one slide here, if you like, break it down and then you run a convolutional neural network for every single one of those rectangles to detect, OK, is there a sheep there? Is there a sheep there? Is there a sheep? Is there a sheep there? that's very computationally costly. And that's where you need to do these object proposals to cut out parts that are definitely out of the question.

So you don't have to run the convolutional network many times. But in the single shot multiple detection algorithm, what they did is they only look at it once. There's only one algorithm, one other algorithm in the world that does the same thing. It's called the YOLO algorithm. It's stands for you only look once and in their paper they actually compare the two and the SSD does a better job. They prove empirically that SSD is better. But apart from that, apart from YOLO and SSD, there is no algorithm other algorithm in the world that or at the time there was no other algorithm in the world that actually only looks at the image once, and that that's it.

It only does that one convolutional neural network. All of them would come back to the image several times or many times and one second, OK, and yeah. And so now we have this network and what did they do? So basically all of those boxes, as you will, we will discuss in the further tutorials, will be boxes, default boxes that are that appear on the image. All of them go through the network at the same time and moreover, not just to go through the network at the same time.

The network also remembers which boxes it's dealing with. The boxes train up on detecting objects and detecting the borders of objects correctly. And moreover, in this same network, another really cool thing that they introduced is that there's many convolutions to reduce the image size. So you can see started with a 300 image, thirty-eight pixels, 19, 10, 5, 3, 1, as the image size reduces, and that helps deal with different sizes of objects on the original image.

And we'll talk about that as well. So they combined lots of hacks in this one algorithm. And probably one of the most important ones is, of course, that they do everything in a single shot, that all these is all happens in one huge convolution as it goes through this network. And that really helps save on the computational cost. So that's, in a nutshell, how SSD is different. So it does everything a single shot. It can deal with training of identifying objects and also identifying the borders, and it can deal with a scale all at the same time.

And there's only one other algorithm that rivals the SSD in that architecture that set up. It's called the YOLO algorithm. And yeah, and they talk about more in the paper. So that's in a nutshell. We'll go into those components in more detail in the upcoming tutorials. But we'll go into them in a very intuitive sense. If you would like to get the math behind it or the more strict approach to what's going on, the best place to look at is, of course, the original paper by Wei Liu and others.

It's called Single Shot, Multi Box Detector. You can find it on arXiv. There's a link. And yeah, this is quite a it's a very new algorithm. And so therefore there isn't much written about it. But nevertheless, this paper is got, as you can imagine, the ultimate source of truth. And it's a great read. And on that note, I hope you enjoyed the tutorial. I hope you're excited about the tutorials coming up in the section. And I look forward to you next time. And until then, enjoy computer vision.

003 The Multi-Box Concept_en
============================

![145.png](./images/145.png)
![146.png](./images/146.png)
![147.png](./images/147.png)
![148.png](./images/148.png)
![149.png](./images/149.png)
![150.png](./images/150.png)
![151.png](./images/151.png)
![152.png](./images/152.png)
![153.png](./images/153.png)
![154.png](./images/154.png)
![155.png](./images/155.png)
![156.png](./images/156.png)
![157.png](./images/157.png)
![158.png](./images/158.png)
![159.png](./images/159.png)
![160.png](./images/160.png)
![161.png](./images/161.png)

Hello and welcome back to the course on Computer Vision, and today we're talking about the multi box concept behind the SSD algorithm. This is going to be quite a visual tutorial. So there we have Hadelin standing on a pontoon at Lake Bohinj in Slovenia. And just as a side note, if you're ever in Slovenia or around there, definitely visit Lake Bohinj. It's a beautiful, magical place. As you can see. It's it's amazing there. There's also those are the Alps behind.

The View is really great to have a lookout tower there so you can actually go up and see all the like a huge part of Alps from up there. Very lovely. We were there during our European road trip when we were visiting students all across Europe, and it's definitely great. They have two big lakes in Slovenia, Lake Bled and Lake Bohinj. And this is the bigger one. It's a bit further away from the main cities, but it is definitely worth the trip. And so, as you can see, we've already got a box around Hadelin identifying me as a person that is standing there pointing.

And what we're going to do today is we're going to take this box as the ground truth and then we're going to see how the SSD algorithm works with its own boxes to us to actually identify and build this same exact box. And first things first, what is the ground truth? Well, a ground truth is a concept that's not just used in AI; it's used in many places, and it separates the observed evidence or empirical evidence from inferred evidence. So, for instance, when you go and actually look at something and you see something and you can physically understand that this is the true state of things, that's your ground truth there.

There is no two ways about it. No, there's no gray areas, as you can see exactly that. This is the box that should be drawn around Hadelin. Whereas when you apply an algorithm and it goes processes all of this data through its convolutional neural networks and so on and comes back with boxes, those are not going to be ground truth boxes. Those are going to be inferred boxes. Those are going to be suggestions brought up by our algorithm. Even if they're correct, they're still merely suggestions.

And in order to make sure that they are correct, we need to have the ground truth. And that's why in the process of training these networks, the SSD in particular, we need the ground truth. So we already need these boxes to be identified. We cannot just train the algorithm if these boxes are not present in the first place. That's something important to keep in mind for that training process. And yeah, so there is Hadelin; let's see how the SSD algorithm will work and build its boxes and how the training will happen.

So what SSD will do is break down the image into segments. And then for every segment it will construct several boxes or construct a box like that. Looks like that. And a box like that for for instance. So these exact the exact set up can vary. But we're going to stick to this one. This is the most generic one. And basically the whole image will get covered with these boxes. As you can see, it's covered entirely. And then for every single one of these boxes is going to.

Ask the question, is there an object in there or not, and not just an object? I'm going to ask that question for every single class of objects that it's it's trained for or in the training process, is that he's going to ask that question for every single class of objects that it is training for. And so basically, in this case, it will identify that none of these boxes, except for the ones that are highlighted in red, actually have an object of interest in there.

And we're going to assume that in this case, for simplicity's sake, that we're only looking for people. There are people in the background there, but they're very small. And the the algorithm will not be able to pick up their features and therefore will not detect those people. I will talk about size and scale further down and on in the section for now, we're just going to focus on Hadelin. And we can see that some of the boxes have picked up certain features of a human being in that part of the image.

So if we remove all them, let's just look at one box just so that it's clear why, for instance, this box is able to pick up that there is a person and within this box or so, it doesn't have to be a full person. This is what I wanted to point out here. It doesn't have to be a full personal object. As long as it can find a sufficient number of features, it will produce a probability will say that likelihood of 80 percent or 70 percent of what I have in this box is a human being or is a car or as a boat or as a cat or a dog.

So in this case, it sees enough features to say that there is a human or a person inside this box. And yeah, then all of these ones that we have identified here can see the same almost the same features. They are very different, a bit different features, but nevertheless, they all have enough. I identified one with a green one. You can see that that green one, for instance. It can it only sees from the elbow downwards. So just for the sake of this tutorial, I decided to assume that the it's not seeing enough features, although as you'll see from the practical side of things, that is actually that would be enough features for the SSD algorithm to detect a human being.

But just for our case, I just wanted to show you that not always these three boxes, like you can see that the boxes come in threes in our case, not always all of them. So if one of them detects a person, that doesn't mean all of them detect in this case that one will be dropped. And so here we have not six but five boxes that have detected a person. And so that is the ideal case scenario. And that's what we're striving towards. That's what we want to train the network to do.

And the way it will happen is here's our network. And every time all of these boxes predict something, we'll have an output. So I'll bring them out here. So, for instance, don't look at these small letters from now. We'll talk about them later. We're dealing with this layer over here. And so we've got all these boxes and they all predict something. And so then the convolutional neural network searches for features. It predicts that, for instance, in these boxes, in these boxes, that there's a human that's what we want.

But, for example, if it had predicted that there's in these boxes as a human or in these boxes a human, and then on the other hand, it predicted that these some of these boxes don't have a human. At the end, we would have an error. How would we have this error? Because we actually have the ground truth. We have the ground truth with this white box. And we would actually know by overlaying these images, the algorithm knows exactly which boxes should say, yes, there's a human and which boxes should say no.

So it already knows the way. What we did actually here is the red boxes are the ones that ideally should say there is a human and we want them to say human. And all other boxes which we've deleted should say there is no human, there is no person. And so unless that is the case, there will be an error. So if say, for instance, a box over here says that there is a human and a box over here and there is a human and one or a couple of these boxes don't pick up the human, there'll be an error.

And at the end of the algorithm, that error can be calculated. It can be expressed mathematically. We could go into that, that you can find more information on that in the annex on convolutional neural networks. But basically that error can be expressed. And then what will happen with that error is will be back propagated through the network, as is just a visual representation, [unclear] just back propagated through the network and the weights of the network will be updated in order to better accommodate that.

So that's next time this box won't predict a human and this box will predict the human and but these boxes will predict the human. So it takes many iterations is going to happen on and on and on and on. But that's how the training process goes. And so the important thing here to remember is that we unlike just simple, convolutional neural networks where we just want to predict if there is a dog on the image or if. There is not a dog in this case, we actually need to find where on the image there is a person and so that we need a ground truth.

So it's not sufficient for us, for this image itself to be labeled that there is a person or there is not a person. No, that's not enough. We have to know exactly where the person is. So we need this box already on the image for the training process and the way to think about it. Kind of very intuitive we're thinking about it is take each one of these boxes as a separate. They think of each one of these boxes as a separate example of a convolutional neural network in practice.

If you think of each one of these boxes as a separate image, that's that's one. If you take each one of these boxes as a separate image, then yes, then you that that kind of is very similar to a convolutional neural networks, because for each one of the boxes, you just need to make sure it predicts that there's a human inside this box. And you also need to know for the training purposes is that indeed there was a human inside. So that's the ground truth in that case.

So that's how it works. So basically, all of those boxes that we saw around that were built, plotted around this image, you just can think of them as separate images in their own right. And each one is trying to understand, is there a human inside my image or is there not a human inside my image, and it doesn't care about the rest. But then the algorithm puts everything together on the end and it takes the aggregate error, propagates through the network and trains everything up like that.

So there we go. That's the multi-box concept of the SSD algorithm. And we will continue the next tutorial. I look forward to seeing you there. And until then, enjoy computer vision.

004 Predicting Object Positions_en
==================================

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

Hello and welcome back to the course on Computer Vision. In today's tutorial, we're going to talk about another powerful feature of the SSD algorithm, and that is how it predicts object positions. So here we've got another lovely photo which we took in Italy. And these are just parked boats. So small boats which are parked for the day or for the night and they're going to sometime soon go and maybe fishing or whatever they're meant to do. And as previously, we're going to overlay a grid over this image.

And then for every single center of this grid, we're going to introduce a couple of rectangles and we're going to stick with our example, three rectangles like that. And again, as we discussed previously, we're going to take each one of these rectangles and think of it as a separate image. And then within each rectangle, the convolutional neural network will ask the question, is there a boat or is there not a boat? Basically asking about objects. If you if you watch this video.

This is from the promotional video for the course. And you pause it at some point and you'll see that this boat actually at one in one frame was recognized as an airplane. Or there's like a boat and an airplane recognized in one here, so it kind of shows that that's it's doing it for all classes of objects at the same time. So, yeah, that's a that's a good verification that sometimes those errors happen. It's just shows that maybe it can confuse an object.

And this does look like a bit like a non-standard boat because it's like a rubber boat. Yeah. So basically each one of these squares, each one of these rectangles like, say, this rectangle can there's so many of them. You can see, let's say this rectangle here is going to ask is like just looking at it by itself, forgetting about everything else is going to ask, is there any object inside here? Can I detect any features of an object, yes or no. And yeah.

So in our case, in that well, after the training, in ideal scenario, these following rectangles will pick up features of boats. And so let's get rid of everything else. So there you go. You can see that these rectangles do overlap with our ground truth. And therefore, it's fair to say that there will pick up certain features of a boat. But again, just there's a couple of things I wanted to point out here, that this during training, this might not be the case. Maybe this rectangle will pick up the boat or this rectangle and this rectangle won't pick up a boat.

But then through the iterative training process, they will know they will learn what the features of boats are and how to pick them up and so on. So that's the training. That's a lengthy, hard part [unclear] the network. After it's trained up, this is what will happen. So we kind of like combining the concepts of training and application. So it's important just to keep in mind what exactly we're talking about. So this is the ideal scenario.

What would happen during training and during application after the network is trained up. And so let's have a look at one specific set of these three boxes, for instance, this one over here. So the interesting thing is that these boxes have picked up features of a boat, right? So they can see maybe the front of the boat and this anchor line, maybe some, you know, they can see that it's in the water. They can see like this this part is standing out, meaning that's where the driver stands on.

So some of we can see more, some of them can see less. But nevertheless, none of them can see the full image of the boat and none of them can see the full ground truth of the boat. And so the question is, how can a box predict? How can like one of these temporary or inferred boxes? How can it predict where exactly the full boat will be? That's the question. So by if you like, if you use your hand to just close that, this part of the image, how can you complete this boat without knowing where it actually is supposed to be complete, without knowing the full ground truth?

How do you know where it will be completed? And that is another special part in the SSD algorithm. It's actually not that complex when you think about it. So the underlying principle is that we have the ground truth when making these predictions, when training the algorithm. So now we're back to talking about training. So when training the SSD algorithm, we have these ground truths;, we have these actual boxes. And so we can then let these boxes, let the algorithm make its predictions.

So the algorithm, based on what it can see based on these individual boxes, it can then make a prediction. OK, I think the boat looks like maybe maybe you'll say it looks like this. So the full boat, the full rectangle should be around like this size, although it wouldn't do that because it knows that there's no features of a boat over here. Right. So but for instance, it could say, like it it knows that this rectangle has features of a boat. Right.

So it doesn't know maybe the boat actually goes up up to up to the top here. So it does use the overlapping. So it is it makes it easier. So, like, if you go if you go back, it will use the overlapping and where they are overlapping. This, of course, is a high probability chance that there is a boat where the rectangles which are. Yes, are overlapping. There's a high probability boat. But nevertheless, you can still make errors. You can still like come to the assumption that the boat is higher, longer or wider or something like that.

But the way this is mitigated is, again, through training. So at the end, once it's made its predictions, there will be a a certain box that it suggests for this boat. It will say that the box starts at this pixel. The bottom left corner is here, and the bottom right corner is instead of saying here, it might say over here. And then it will actually that result, that box that it creates will be compared to the ground truth. And then. Again, will be an error which can be calculated, and if you think of it in terms of coordinates, it can be calculated in terms of distance.

There's lots of the mathematics going on in the background. So we're not going to go into that right now how exactly the error is calculated. But you can envisage how the error would could be expressed in mathematical terms and that error would be then propagated back through the network in order to help update the weights. And again, we talked about all of this like the back propagation process and the gradient descent in the annexes for artificial neural networks and convolutional neural networks.

But conceptually, that's what is happening. So the bottom line, or takeaway, from this tutorial is that through training, two things happen. The first thing is that what we discussed previously is that each box will learn to better classify objects or better identify if it has objects inside there and in each box will use the ground truth to assess that. So, for instance, this box will say that, yes, there is a boat, whereas this box, well, this box we want it to say, yes, there is a boat, and this box, we don't want it to say that there is a boat, and that's what will happen through training.

They'll get better at that. But the second thing that will happen is they will get better at identifying the exact final output rectangle of that they should create. So we want we want these this this algorithm. This is to produce this exact rectangle which matches the ground truth rather than a larger rectangle rather than a shorter rectangle. So, for instance, here you can see there's always going to be some sort of error. So here you can see that this rectangle, because this isn't the ground truth, right from the beginning we discussed this isn't this isn't this isn't ground truth.

We assume this to be the ground truth. But as you can see and at the time I said that I wouldn't draw a better rectangle around any of them except maybe this one. But now if you look carefully, you can see that this rectangle could be a bit narrower, right? You could see that it could be a bit narrower here. And this rectangle could also be a bit narrower. So it's taking a little bit more. So there's no boat. There's no boat in these pixels over here. On the right is no boat in these pixels on the left.

And maybe even this one could be a tiny little bit narrower. So there we go. That's how one second that's how the training happens. And so that's another element of the training that is important to keep in mind. So maybe if this algorithm was trained longer, the one that was actually applied to draw what we took as the ground, maybe it was trained for a longer maybe this boat would have been more precisely identified during the application process.

But having said that, this was a quite a tough challenge because as you can imagine, the boats are kind of like moving around. They're floating with the waves, with the little waves, and also the drone is flying. So this is actually a pretty good result for those circumstances anyway. So that's the second part that happens in the training. And this is, as you can see, slowly, we're building up the different components of SSD. So training is twofold: it learns how to classify objects through the ground, but also uses the ground truth to identify the correct widths and heights of those boxes.

And in the next tutorial will continue and talk about the next part component of the SSD. And I look forward to seeing you there and until next time, enjoy computer vision.

005 The Scale Problem_en
========================

![178.png](./images/178.png)
![179.png](./images/180.png)
![181.png](./images/181.png)
![182.png](./images/182.png)
![183.png](./images/183.png)
![184.png](./images/184.png)
![185.png](./images/185.png)
![186.png](./images/186.png)
![187.png](./images/187.png)
![188.png](./images/188.png)
![189.png](./images/189.png)
![190.png](./images/190.png)
![191.png](./images/191.png)
![192.png](./images/192.png)

Hello and welcome back to the course on Computer Vision. Today, we're talking about the scale problem, the scale problem that the SSD algorithm actually solves, and how it solves it. OK, so what is the scale problem? Well, let's have a look at this image. This is an image we took in [unclear] in the Czech Republic. And yes, it's just some horses in a field. And what can we say here? Well, let's just do what we have learned so far and let's see how the algorithm would go if we just apply the concepts.

So with all that, the grid would apply some boxes. And right away, what do we see? The boxes that have identified have found features of horses and boxes which haven't found features of horses. And so if I remove the green boxes, which haven't found features of horses, then you will see that somehow this horse right in front of the main horse, the one that's like the most obvious to us as humans, it has been missed. The algorithm did not pick up the horse.

It picked up that horse over there. It's got the features, obviously seen features of that horse as features of that horse is even seen features of this horse that you can barely see. But it does not see this horse point blank. And what's the question is why? Why is that happening here? What's what's going on? Well, the reason for that is that this horse is too close. It's too big for the algorithm to pick up the features. And also what what I mean by that.

So let's look at just a pair of rectangles or a couple of rectangles. Let's look at these ones and let's just single out one of them. So that rectangle and while in this grand scheme of things, it might seem that how can you not pick up a horse is pretty obvious that there's a horse there. Let's remember what we talked about at the start. We said that every single one of these rectangles works as a separate image. It is dealing in its own right with what it has inside and is trying to understand, do I see features of a horse or do I not see the features of a horse?

And to make it even easier to visualize, let's crop the rest of the image, and let's look at what this rectangle looks at. Let's imagine that we are this rectangle and what this rectangle is seeing is that now by looking at that image, can you identify that there's a horse in there? Probably not. What that like if anything that looks like, I don't know, something like a puddle of mud or maybe, I don't know, like some fog, or like a fire in the distance.

I don't know, like maybe water falling or something like that. It could be anything. Right. If you if you just forget about what we saw previously and you let your eyes adjust, you'll notice that it doesn't resemble a horse in any sort of way. And you'll probably say, OK, that's fair enough. But there's other features on the horse that you could identify from this image. Then you could maybe identify the hooves or nose or the tail or the eyes. Well, let's have a look at that as well.

Let's have a look at another rectangle. Look at this one. So here you can see that, yes, we can kind of identify that there is an eye. And because of the the what is it called this this part that goes in the mouth of the horse. And I really should know this, but because of that pink strap, we can see that it's a horse, and it's fair that the algorithm should be also leveraging that pink strap. So, yes, it does resemble a horse better. But remember that SSD not only needs to identify that indeed there's a horse in there, but it also needs to identify it.

It will need to make a suggestion for the actual box that completes this horse and takes it that contains the horse. And so from here, can you tell just forgetting about that image, can you tell where the horse is actually located? Is it is it located like this or is it located like this? Or maybe it's located it's turned his head like this, but it's actually standing on this side. Maybe that's one of its hooves. Maybe that is the horse's hoof and maybe the horse is standing here.

So it's very hard for the algorithm to predict what the horse looks like, what the full image of the horse is like. Maybe maybe it's maybe there's something else blocking the horse in the way. So the horse is so big that in most cases for most rectangles, we cannot even see that it's a horse. But even in the rare cases where we can, due to certain features, identify that it's a horse. It's very hard to build the full rectangle, and so this is where the SSD, the next component of SSD that comes to the rescue.

And so let's have a look at the scale problem. That is how SSD deals with the scale problem. And so let's move back to the architecture. And here we can see how there's many layers. So far we've been talking mostly about like looking at examples on one layer of the original image. But in reality, what happens is the image is constantly reduced in size. There are many layers in this network that's working behind the algorithm and or in the background. And basically what it does is it applies a convolution operation to reduce the image in size.

So here you can see how it was. three hundred, thirty eight, 19, 10 pixels, five pixels, three pixels, one pixel. So it's constantly being reduced in size. [unclear] Then all of everything we talked about is applied on every single step on on all of those images, what we were talking about is applied to those rectangles, identified the training of where they should be and what they contain, where they should be happens. And as you can see here, there's a huge number of detections, eight thousand seven hundred thirty-two detections in this setup, for a 300 by 300 input image at the start:

eight thousand seven hundred thirty-two detections per class. And as you can imagine, there's many different classes as well. And that's because there's many iterations. And basically what happens is once every time we convolve the image further, we are again applying these classifiers. See here you can see classifiers are being applied to detect, for instance, in our case, horses again, classifiers as been applied to detect horses classified as have been applied classify.

So basically that just shows that everything is being repeated again and again. Again. And so let's have a look at that, how that happens, and then I'll provide some additional comments on that. So is our image what happens to the image? Is it is it actually goes through a convolution and we're going to just resize it. But that's just for visual purposes, just to help us understand better what's going on. In reality, it's not just resized, it actually goes through the convolution.

So the image won't look anything like itself anymore. It will be completely random looking thing for us, but it will preserve the features. So once again, we discuss this more in the convolutional neural networks tutorials, which are in annex number two. But for our purposes, just for us to better understand the intuition behind things, we're going to keep it as an image of horses. Exactly this image and just shrink it, and that will still help us understand what's going on.

And so here what happens is the image is resized, but the rectangles are stay the same size and now they are applied to this new image which is resized. And because the image is smaller, that means that horses are smaller. And now if we try to pick up features of horses, you'll see that these rectangles do pick up a horse, whereas those rectangles that used to pick up a horse. So this horse is not picked up anymore. That one isn't that one isn't, because they're smaller now, just similar to what we had in the first example with Hadelin at the lake.

And there's people there were people in the background that they were too small to be identified. Same thing here. So just for argument's sake, we're going to say that these horses are not picked up. And that's totally fine because we've already picked them up before, whereas now we've picked up this big horse, which in this new version of the image is smaller. And yeah. So now it's it'll be identified. Now, the question, though, that still remains is how will we draw the box for this horse in the original image?

We know from what we discussed in the previous tutorial, we know how the algorithm goes about drawing this box in this version of the image, because through training, it will understand, you know, it has it has lots of examples of of horses or other objects with the ground truth and will be able to understand how to draw these boxes. And so in this case, it will also know how to draw the boxes in this image. But remember that we got to this image not just through resizing, but through a convolution operation.

And that means how do that means we still have the question, how do we then take this box and move it back? Well, it's pretty straightforward, which just going to look at our architecture again here. And so wherever we are in the process, the SSD algorithm It's constructed in such a way that it preserves information about how to return, how to scale back to the original image. So how to go from, let's say, this layer to here or how to go from this layer to here.

So it will remember that it found the horse, for instance, over here in this part of this layer. And it will also know how it got to this layer so it will know how to get back. So how to unconvolve, in simplistic terms, how to get back to this original image and where it should place the horse there. So that's an important part that it needs to place the horse in the right place, not only in this image but in the original image. And the SSD algorithm is equipped to do that.

And so basically through this way, we are now able to handle objects of different sizes. And the beauty of the SSD algorithm is that it doesn't just resize the image and then do the convolution operation again. The idea here is that all this happens at the same time, all of these boxes that we're detecting, all of the positions of the boxes, the classes inside the boxes and even the resizing or the different scales of the images, it all happens in one neural network.

Over here like this, so instead of just having this image and then having a copy of the image, where is just resizing and another copy of the image where it's smaller and smaller and smaller and running neural networks for each one, we're running all of this in one neural network. And why is that good? Why is that important is because we can utilize the features. We can share the features across the different layers so that, you know, we've when we're when we're training the network, it learns how to detect horses at when they're in the full size or in this in this in this layer, in this size, then when they're smaller, when they're made smaller and so on.

So that weight, all of the layers are learning together. And that gives it that additional power that, you know, there's power in numbers that they're they're seeing more different horses at the same time. So some horses are seen here. Some horses are seen here. And therefore, it is more powerful in the sense that it has more examples to work off and the network can better adjust its weights to properly detect those horses. So this really helps or facilitates the training.

Yeah, so that's how the SSD algorithm deals with a scale problem, and it's quite a smart solution, and I'm sure you would agree that, you know, putting all of this into one convolutional neural network is is pretty exciting and definitely gives us some amazing results in that. And on that note, I hope you enjoyed today's tutorial. And I look forward to see you next time. And until then, enjoy computer vision.

## 06 - Module 2 - Object Detection with SSD

001 Object Detection - Step 1_en
================================

[text](https://github.com/amdegroot)

Hello and welcome to the practical applications of Module two object detection, I'm super excited to start this module for two reasons. First one is we are taking things at the next level. Now, as I told you, OpenCV is not the most powerful model,. And the model we will implement in this module is much more powerful because it is based on deep learning and neural networks. That's computer vision where the computer will have a brain;, that's exactly what it means.

And the second reason is that we have an exciting challenge. I will show you a video of a very cute dog bouncing on the field. And our challenge will be to detect the dog will be to implement some program that will detect the dog in the video. So it's good that you see several ways of doing some computer vision. In the first module. You learned how to do some face detection through a webcam, and now you're going to learn how to do some object detection on a video directly.

Now, before we start, I would like to say a big thank you to this developer here, Max de Groot. That's a picture of him in a horseshoe. He's the creator of the PyTorch implementation of the Single Shot MultiBox Detector that we're going to use in this module. So thank you very much for sharing this and make it open source. We actually tried several object detection models. We tried Faster R-CNN, YOLO, OpenCV and SSD. And we obtained the best results with the Single Shot MultiBox Detector.

Not only we obtain the best result with this model, but also if you look at the paper, you will see that on the test cases, the Single Shot MultiBox Detector model beats YOLO and Faster R-CNN. So that's why our choice for the ultimate object detection model for Module two was the Single Shot MultiBox Detector, and the best implementation we found was from this developer, Max deGroot. So thank you so much. Thank you for sharing this pretrained model.

It's actually a pre trained model that was trained to detect between 30 and 40 objects, including cars, dogs, horses, sheep, boats, planes and more. So a very useful model that you could use for your own business problems. We're going to go inside the SSD in this module and we're going to learn how to use it and how to detect any object on any video. So that's going to be a pretty exciting module. I can't wait to show you this video of this dog. I really like this dog.

It's actually Kirill who filmed this little dog with the drone. So the first thing we're going to do now is we're going to open Anaconda, because I want to make sure that you don't forget to connect to the virtual platform. So let's do it. I'm opening Anaconda Navigator. You have to find Anaconda Navigator. If you're on Windows, you will find it in the list of programs and on Linux you can open it through either the terminal or in the programs. All right.

So now Anaconda Navigator is opened, and don't forget to do this. Applications on virtual platform. There we go. Now we're connected to the virtual platform environment. And so we are ready to launch Spyder, and we don't have to install anything. Everything is already installed on the virtual platform. So we ready to execute the code. And I'm super happy to start. But before we start implementing the code, we have to be in the right folder because there are some external files that will be calling when executing the code in the end.

So anyway, we always have to be in the right folder where we implement the code. So that's the first thing I'm going to do now. I'm going to go to my desktop. This is where my Computer Vision A-Z folder is. So let's double click on it. And now congratulations. You reached module two object detection. All right, that's the folder. Let's quickly describe what's inside this folder. So you have data is just a folder that contains the classes base transform that will do the required transformations so that the input images will be compatible with the neural network.

Then funny_dog is, of course, this video of this very funny dog we will be trying to detect. I will show you this video in a second. But then layers is another folder that contains some other tools for the detection and the multi box part of the SSD. Then you have, of course, two codes: the commented version of the code object_detection_commented, where you have the whole code that we will implement in this module commented line by line. So that can be useful either before or after.

Actually, I also recommend to have a look at this before so that you can expect what you need to understand. And therefore, when I explain it, you might understand it more easily than this code object detection is. Actually, I'm going to open, is the code that we will implement. In this module, so I already import the libraries, I'm going to describe what those libraries are, but anyway, this is where we will implement this whole code. And when I'm done implementing it with you, I will rename it object_detection_

no_comment, so that you can have the commented version of the code and the non-commented version of the code. You can practice to recode it. That's excellent practice. Then we have ssd.py, which contains the architecture of the Single Shot MultiBox Detector model. We won't implement this one, because I wanted to keep what's most important for you to understand in this object detection implementation, because if we implement the whole model, this will be overwhelming and you might miss what's at the heart of the model.

So I prefer to proceed this way. And this model is all the architecture. And in fact, after you watched intuition lectures, you will be totally able to understand what's going on in this file. It's mostly about the architecture with all the boxes, how they're defined. But then the heart of the model will be in this implementation, object detection. And then finally, this file is the file we will be loading to get the pre trained SSD model. And more precisely, this is the file that contains the weight of the SSD neural network that was already pre trained.

So we will be loading this file with torch, the torch library, dot load, which is a function of torch. This torch.load function will open a tensor that will contain the weight of this already pre trained neural network. And then through a mapping with a dictionary, we will transfer these weights to the model we implement. So basically this just contains the weight of an already pretrained model, and we will transfer these weights to the model we will implement.

I hope that's clear. And that's it. So I guess we're ready to start. And therefore, let's start with some funny video of this very cute dog. So I'm going to double click on the video. There we go. That's the video you can recognize Kirill. I'm going to put that at the beginning. So this is Kirill, this is the dog; this video last two seconds so that it doesn't take too much time when you try to model this video. But we will still have time to see the dog bouncing.

It's very funny. Check this out. Very cute dog. When I watched this dog, I absolutely wanted to play with him. And actually, you can see Kirill piloting the drone behind, so there we go, that's the video. And actually the model we will implement will not only detect the dog bouncing on the field, but also this human here. And you will see that it will also manage to detect Kirill, even if Kirill is far actually from the video. And I'd like to tell you now that actually, you know, for you, it's very easy to detect a dog, but the dog is actually pretty small in the video.

You know, it's a pretty small object. And when we tried to detect this dog with OpenCV, we had extremely bad results. It couldn't detect the dog. It couldn't detect what it was. And there were some rectangles everywhere. You can actually try it yourself. And that's why I wanted to highlight that OpenCV is definitely not among the most powerful models. But you'll see that the model we will implement in this module we'll do a perfect job at detecting this dog, even if it is small and even if there is not a perfect contrast between the dog and the environment.

You know, it's not like we have a white environment with the black dog. The dog can be confused with something else. So you'll be convinced of the power of this model at the end. And I can't wait to show you how this model is going to do. All right, that's that's what I wanted to say. You know, sometimes it really doesn't look like a dog, but you'll see what happens. Let's implement the SSD, Single Shot MultiBox Detector, and let's do that from the next tutorial.

Until then, enjoy computer vision.

002 Object Detection - Step 2_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this new tutorial in the previous tutorials, we described the challenge that we have. We have to detect a funny dog on a two seconds video and we will do it through a computer vision based on deep learning neural networks. So we already found the right folder. Now, in this quick tutorial, I'm going to explain the libraries that we're going to use. They're already all installed. I already prepared the code that will import them. So there is nothing to do.

But I think it's important that you understand what we will be using them for. So let's start with the first one. As you can see, the first library we import is Torch. That's, of course, the torch library that contains PyTorch, which is definitely by far our best weapon to build a neural network and do some computer vision. And that's for a specific reason. It's because PyTorch contains dynamic graphs, thanks to which we are able to compute very efficiently the gradients of composition functions in backward propagation.

You know, when we have to update the weight through stochastic gradient descent, well, we have to compute the gradient of some composition functions because we have several layers. You know, it's a deep neural networks. We have several layers and therefore it's like one layer has some functions of the previous layer, which has some functions that the previous previous layer. So that generates some composition functions. We have to compute the gradient of these composition functions to update the weights according to how much they're responsible for the error between the target and the predictions.

So that's where it plays a role. And the dynamic graphs is highly advanced graph structure that allows us to have some very fast and efficient computation of the gradient. So that's why today it's our first choice. Then from torch.autograd, which is the module responsible for gradient descent, we are importing the variable class, which will be used to convert the tensors into some torch variables that will contain both a tensor and a gradient, and then this torch variable containing the tensor and gradient will be one element of the graph.

Then of course we import cv2, and even if we're not going to implement a model based on OpenCV cascades, we're just importing cv2 because we will be drawing some rectangles around the dog. But the detection of the dog will not be based on OpenCV Haar cascades. They will be based on the existing neural network that is Single Shot MultiBox Detector. So OpenCV is just to draw the rectangles. Then here, from data import BaseTransform, VOC_CLASSES as labelmap. data is just a folder that contains the class BaseTransform and VOC_CLASSES.

Then BaseTransform is a class that will do the required transformations so that the image, the input images will be compatible with the neural network. You know, when we feed the neural network with the input images, they have to have a certain format, and BaseTransform will be used to transform the images in this format so that they can be accepted into the neural network and then VOC_CLASSES. This is just a dictionary that will do the encoding of the classes.

So for example, planes will be encoded as one, dogs will be encoded as two. It's just an example. It's not exactly this mapping, but that's the idea. It will do a mapping because of course, we want to work with numbers and not text. So that's just a very simple dictionary doing the mapping between the text fields of the classes and some integers. All right, then from SSD, import build SSD. So first SSD is the library of the Single Shot MultiBox Detector model, and then build SSD that we import from the SSD library will be the constructor of the SSD neural network.

And so if you want to have a look, you can have a look in this ssd.py file to see how it works. But it is just a constructor that will build the architecture of this Single Shot MultiBox Detector model. And finally, imageio is just the library that we'll use to process the images of the video and apply the detect function that we'll implement on the images. So at first we wanted to import PIL, which is another library, but imageio actually turns out to be a much better choice in terms of lines of code.

You'll see we will only have to type two or three lines of code to be able to process the images of the video. That is funny_dog, and apply the detect function that we'll implement, to detect the dog and the humans on the video. All right. So I hope you have now a clear understanding of the libraries that will be used. It's important to know how they work and now what we're going to do. Is define the detect function that will do the detections.

So let's take a fresh start in the next tutorial. And so until then, enjoy computer vision.

003 Object Detection - Step 3_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this new tutorial. Today in this tutorial, we are going to define the detect function that will do the detection exactly like what we did for OpenCV. Only this time it is not going to be based on OpenCV. It's going to be based on deep learning because we're going to do that detection through the SSD model, Single Shot MultiBox Detector. Super excited to start because this time we're really taking things at the next level.

All right. So let's do this. The first thing very important to understand is that exactly like before, we're going to do a frame by frame detection. That is that the detect function that we're about to implement will work on single images. It will not do the detection on the video directly. It will do the detection on each single image of the video and then using some tricks with imageio, we will manage to extract all the frames of the video, apply the detect function on the frames and then reassemble the whole thing to make the video with the rectangles detecting the dog and the humans and Kirill. Kirill is actually going to be detected on just one frame, you'll see.

But anyway, that frame by frame detection, that's the first thing important to understand. And now let's start to implement that function. So as usual, we start with def to define a new function. Then we need to give a name to this function. So we are going to call it detect just like that. And now we need to specify the arguments that this function is going to take. So this function detect is going to take three arguments. The first one is the image on which the detect function is going to be applied to detect the object.

That's our first argument. And we're going to call it frame. Now, as opposed to before, with OpenCV, we only need to input as argument the frame and not the gray image. We only need to input the original image here, the frame, the original frame in color and not the grayscale. Because remember, we had to do this before because OpenCV only works on gray images. But here we are doing something totally different and therefore we don't have to take the black and white version of the frame.

All right. So that's our first argument. Then the second argument will be net, which will be the SSD neural network, the Single Shot MultiBox Detector neural network. And then the third and last argument is transform because there is going to be some transformations applied to the image, but not to put them in black and white, just to make sure that the images are compatible with the neural network. You know, the images will be the input of the neural network and therefore they have to have a certain format.

And this transform argument that is the final argument of this detect function, will transform the images so that they have the right format to get into the neural network. All right. And then it's important to understand what this function will do. So, as you might have guessed, it will do the detections on the images, the single images, one by one. But what exactly is this function going to return? Well, it will simply return this same frame, but with the rectangle detecting the objects, the dog and the humans, and not only will there be the rectangle, but also there will be the label on the rectangle.

So we will see some rectangles with the label humans because there are several persons on the video and one rectangle with the label dog. So there will be everything. It will be totally clear and amazing detection on the video. I can't wait to show you this. All right. So that's our three arguments. And now we are ready to go inside the function to define what we want it to do. All right. So the first thing we have to do is to get the height and the width of the image of the frame, the frame.

That is the argument here on which the function is applied. So we're going to introduce two new variables, height and width. Right. And to get this height and width of the frame, we're going to do that very efficiently, we're going to get it from our frame, obviously, because this is some information specific to the frame. And then this frame has some attributes. One of them is shape and shape is actually an attribute that returns a vector of three elements.

The first one is the height of the frame. The second one, therefore, of index one is the width of the frame and the third one, of index two, is the number of channels. So the number of channels means that if you have a black and white image, you will have one channel and if you have a color image, you will have three channels for red, blue and green. But we just want the height and width. So we're going to get the first index, which is zero corresponding to the height and the second index one corresponding to the width.

But the correct way to do this is actually to type colon here and then two, because that means we're taking the range from zero to two, but with two excluded. So we're just taking zero and one and therefore we're taking the height and the width. All right. So that's the first thing we had to do. And now we're going to do several transformations to go from the original image, which is our frame right now, to a torch variable that will be accepted into the SSD neural network.

So there is a series of transformations to do before getting to this torch variable. The first one is to apply the transform transformation to make sure that the image has the right format, that is the right dimensions and the right color values. That's the first transformation we need to make. Once we've done this transformation, then we will need to convert this transformed frame from a NumPy array, because it will still be a NumPy array, to a torch tensor.

That's not the same. A tensor is a more advanced matrix, a more advanced array, and therefore that's exactly what is our second transformation. We convert the transformed frame from a NumPy array to a torch tensor. But then that's not all. We will need to do a third transformation, which will be to add a fake dimension to the torch tensor, and that fake dimension will correspond to the batch. And then finally, the fourth and final transformation to do before it is ready to go into the neural network will be to convert it into a torch variable.

Remember, this variable class that's important here is a class that converts a torch tensor into a torch variable that contains both the tensor and a gradient. And this torch variable will then be an element of the dynamic graph, which will allow us later to do some very fast and efficient computations of the gradients during backward propagation. So there we go. We have four transformations to make. We'll make them in the next tutorial, starting with the first one.

And then finally we'll be able to feed the neural network with this image. So let's do this. And until then, enjoy computer vision.

004 Object Detection - Step 4_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this new tutorial. All right, so we have a series of transformations to make so that the input frame can be fed into the neural network. Let's do these four transformations in this tutorial and let's start immediately with the first one. So as we said in the previous tutorial, the first one is to apply the transform transformation so that our input frame has the right format, meaning the right dimensions and the right colors. So to apply this transformation, we're going to introduce a new variable, which will be frame_t, and that will correspond to this future transform frame.

But I'm calling it frame_t and not frame because I want to keep the original frame, because we will use the original frame in the end to put the rectangles inside. So frame_t will be the transformed frame after applying the transform transformation, and to apply this transform transformation. Well, we simply need to take that transformation, transform and as input as you might guess, we input the frame frame. Then we must understand that this transform function returns two elements, and we're only interested in the first element, which is actually the transform frame, the frame with the right format, and therefore to get the first element returned by this function, we simply need to add some brackets here and get the index of the first element, which is zero.

All right. So then we get this new transform frame. Now, frame_t has the right format. That is the right dimensions and the right color values. Good. First transformation done. Now second, transformation. Remember, frame_t is a NumPy array. We applied the first transformation, but it still returned a NumPy array. And so the second transformation to make now is to convert this NumPy array into a torch tensor. I remind you, the torch tensor is a much more advanced matrix of a single type than a NumPy array.

It is very useful for neural networks, but it will not be useful enough. You will see we will have still two transformations to make. So let's do this second transformation, converting the NumPy array into a torch tensor. So since we're getting closer and closer to the final inputs that will be accepted by our existing neural network, I'm going to start to call this input X because then I will just override the X variable with the same name. So x will be this torch tensor that will just be converted from the NumPy array.

So now it's very simple to convert a NumPy array into a torch tensor. We just need to take our torch library and then a simple function, very intuitive to remember, which is from_numpy. All right, from_numpy, the function that converts NumPy arrays into torch tensors. And therefore, very obviously what we have to input here in this function is, of course, our NumPy array, that is frame_t. OK, perfect. But now there is another slight thing to do, we could call it a transformation.

This wasn't a transformation that I mentioned because it's a small thing. But anyway, this small transformation is to convert the sequence red, blue, green into green, red, blue, because right now, the order of the indexes of the color for our image is red, blue, green. But the neural network SSD was trained under the convention, green, red, blue. So we just need to invert the order. But that's a specific thing to the neural network. And therefore this is not the general transformation that we have to make each time.

Remember that the transformations that we're making, except the one we're about to make right now, is the general process before feeding an input into a neural network implemented with PyTorch. That's very important to remember. But by doing it two or three times, it will be very easy for you. So let's do this small and quick transformation that is a permutation of colors. So we're going to add a dot here and then we're going to use the permute function.

And we want to go from red, blue, green to green, red, blue. So since green is the last index number two, we start with two here. Then since red is the first one, we put a zero. And since blue is the second index, that is one, we put one. Right. We want to go from red, blue, green to green, red, blue. So we want to go from zero one to two to zero one. Perfect. So now we have the right torch format, with the right order of colors. Perfect. Now, next, transformation.

This is the third transformation out of the four. But actually we're going to make the last two transformations in the same one line of code. So the third transformation is to add this fake dimension corresponding to the batch. And the reason for doing this is that the neural network cannot actually accept single inputs like a single input vector or a single input image. It only accepts them into some batches. So basically the neural network only accepts batches of inputs.

And that's why now we have to create a structure with the first dimension corresponding to the batch and then the other dimensions corresponding to the input. That's very, very important input, which you will always see that we do it with the unsqueeze function. So each time you see the unsqueeze function, it's definitely just before feeding the neural network with the input. We use the unsqueeze function to create that fake dimension of the batch. So good thing to keep in mind if you're going to use PyTorch in the future, which I highly recommend.

But let's do this third transformation, unsqueeze. And the good news is that it's very simple. We take our input image, which is now a torch tensor thanks to the previous transformation. We add a dot and then we use the unsqueeze function. And now this unsqueeze function takes one argument, which is exactly the index of the dimension of the batch, and the batch should always be the first dimension, so it should always have the first index. And therefore, since indexes in Python start at zero,

Well, we put a zero that zero. Here is the index of this first dimension corresponding to the batch that we are adding to our structure of inputs, images. All right. So that's the third transformation that's done. Perfect. And now we're going to do the last transformation in that same line and that last transformation, the final one. And then we'll be ready to feed the neural network with the input image is to convert this batch of torch tensor inputs into a torch variable.

I remind a torch variable is a highly advanced variable that contains both a tensor and a gradient. This torch variable will become an element of the dynamic graph, which will compute very efficiently the gradients of any composition functions during backward propagation. So there we go. That's the final transformation and that is very easy to do. We simply need to take the variable class. Like that. So this is the variable class which will create an object, which will be this torch variable, and therefore, since we're creating a new object, we need to override the previous variable X because I'm going to call it X again.

And so I'm going to add here X equals variable of X zero. And that's exactly an object, which is the torch variable. So now, perfect, our four transformations are done. So congratulations, you are ready to feed the SSD neural network with the input images that are now torch variables. So that's wonderful. We're done with this tutorial. We did very well, our four transformations. So in the next time we will feed this torch variable to the neural network SSD, which is already pre trained because, you know, it's a neural network that was pre trained to detect between 30 to 40 objects, including planes, horses, dogs, cars, boats, lot more.

So we're not going to do the whole training again. That's the beauty of it. We have a pre trained model. We're going to feed the input image to this pre train model and we will get the output. That is the prediction, the detection. So let's do this in the next tutorial. And until then, enjoy computer vision.

005 Object Detection - Step 5_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this new tutorial, now that we've done our four transformations, the input is ready to be fed into the neural network. It has the authorization to get in. And therefore, that's exactly what we're going to do. We are going to feed it. And so there is nothing more simple., you know, we already have our pre trained model SSD and it is already pre trained because we could load the weights thanks to this .pth file. But that's not actually what we'll do now.

We will load the weights in the end; right now, net is just a variable. So we will just use the variable. But then at the end of this implementation, we will load the weights to get our pre trained model. So to feed x, our torch variable that contains both the torch tensor of the input frame and the gradient into the neural network net. Well, we simply need to take our neural network net and then apply X and that's it. That's how we feed X to the neural network.

But then since this neural network net applied to the input, X will return the output Y. Well, we're going to get this output Y right now and therefore I'm adding y equals net of x; that gives us the output Y. We will of course describe what is Y directly. You can already start to try to think what it is exactly. But now we have the output. That's great. And so we can move on to the next step. So the next step, what is the next step? Well, we just got our output y y doesn't contain directly what we're interested in.

That is the result of the detection, whether we have a dog or human in the input frame to get that specific information we're interested in. Well, we need to take the data attribute from Y. And so what we're going to do now is create a new tensor that we're going to call detections. So detections is a new tensor, and that's a tensor contained in the output y, and that will contain the values we're interested in. And to get this tensor, well, we take our output y, and then we add that and we take our attribute data and then we get the values of the output perfect and then we have what we want.

The next step now is to create a new tensor object which will have the dimensions width, height, width, height. So I didn't say it twice by mistake. It's just a tensor of four dimensions. The first dimension is width. The second dimension is height, the third dimension is width, and the fourth dimension is height. And now, of course, most of you must be thinking, why do we have to create such a tensor? Well, that's because the position of the detected objects inside the image has to be normalized between zero and one.

And to do this normalization, we will need this scale tensor with these four dimensions. Basically, the new tensor we're about to create right now, scale, will be just used to do this normalization between zero and one of the positions of the object detected in the image. That's the only purpose. And now why do we have width, height with height? That's because the first two width height will correspond to the scale of values of the upper left corner of the rectangle detector, and the second width, height will correspond to the scale of values of the lower right corner of this same rectangle detector.

That's why we have a double width, height. So let's create this scale tensor so that you can visualize it. So as a general rule, to create a tensor in torch, well, we need to take our torch library and then we use the Tensor class. So scale will be an object of the Tensor class, which therefore will be a tensor, a torch tensor. But as the arguments of the Tensor class, we need to specify the four dimensions of the tensor. And these four dimensions are width,

height, width and height. Perfect. So this first width, height corresponds to the upper left corner of the rectangle and this second width height corresponds to the lower right corner of the rectangle. And we're doing this to normalize the scale of values, of the position of the detected objects between zero and one. Perfect. So another good thing done. Don't worry about the warnings here that just because we haven't used these detections and scale variables yet, we will do it very quickly.

But before we do that, I highly recommend to take a break because what we were about to do now will be slightly more complicated than what we've been doing so far. So we're going to finish with this tutorial now. Take a good break, possibly a little nap or a good coffee, and then we will attack the heart of the SSD model. Hope that didn't sound too aggressive. But yeah, we're going to get into the heart of the SSD neural network. So have a good break and I'll see you in the next tutorial.

Until then, enjoy computer vision.

006 Object Detection - Step 6_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this new tutorial. All right, now things are going to get slightly more difficult. We're going to get into the heart of the SSD model, so make sure you understand this model first. I highly recommend to watch Kirill's intuition lectures first. So if that's the case and you ready to go and you're all fresh, let's tackle this. So, first of all, let's remind the context. We got the output of the neural network SSD, which is y, and then from this output y we extracted the important information that we need and we extracted them in this detections variable, which is a tensor, by taking the data of Y, which corresponds to the tensor part of the torch variable.

Remember that a torch variable is composed of two elements a torch tensor and a gradient. And by taking the data attribute of the output y, which is a torch variable, well, we get the first element of this torch variable, which is the torch tensor, and now we're going to see what this tensor contains exactly. So what is this information exactly? What is this detections tensor and what does it contain? So this detections tensor, I'm going to write it in a comment here to make sure everybody understands this detections tensor right now contains four elements.

So I'm going to put them into brackets. The first element is the batch, because we created this fake dimension of the batch with this unsqueeze function here. So the first element of this detections tensor is this batch. So I know I told you about batch of inputs, but that's the same for the output. We also have batch of outputs associated to the same batch of inputs. That is, the batch of inputs contained several inputs for each of these inputs we get the outputs and these outputs are all into a batch.

And that's what this first element of detections is going to write. Detections here detections equal. All right. So first element, the batch. Now, the second element is the number of classes., so what do I mean by classes, I simply mean the objects that can be detected. So, for example, one class will be the dog another class will be the plane, another class will be the boat and another class will be the car. So each class corresponds to each object that can be detected.

And the second element of this detections tensor is the number of classes, that is the number of objects that was detected in the input image. So a number of classes. And now the third element is the number of occurrence of the class. So I'm going to write it down, number of occurrence of the class. So what does it mean? Well, it means that, for example, for class number two, the class number two, which, let's say, corresponds to the dog, Well, the number of occurrence will be the number of the occurrence of the dog.

So in the video of the funny dog that we watched in the first tutorial of this module, there was one dog. But imagine there are several dogs to detect in the video. Let's say there are two dogs. Well, we would have two numbers of occurrence. The first occurrence of the dog, that is the first dog on the video and the second occurrence of the dog corresponding to the second dog in the video. So we would have the occurrence zero and the occurrence one. But in the video, we only have one dog.

So we will only have one number of occurrence, one occurrence. All right. So that's the third element of this detections tensor. And the fourth element will be a tuple but tuple of five elements. So I'm going to write them now or we will go crazy. This is a tuple of the following five elements. First element is the score. Second element is X zero. Third element is Y zero. Then fourth element is X1. And the last element is Y one. And what is this tuple about?

Well, for each occurrence of each class in the batch, we will get a score for this occurrence. And of course, the coordinates of the upper left corner of the rectangle detecting the occurrence, and the lower right corner. And what are these scores about? Well, these scores are going to go from low to high. We will have a score for each occurrence of each class such that if the score is lower than 0.6, then the occurrence of the class won't be found in the image.

If it is higher than 0.6, then it will consider it to be found. So that's what the score is about. It's like a threshold for each occurrence of each class. We will get a score. If it is lower than 0.6, then no occurrence will be found. And if the score is above 0.6, the occurrence will be found, and we will get the coordinates and the upper left corner and the lower right corner of the detected object. All right, so now that we clearly understand what's inside the detections tensor, we can move on to a for loop.

Yes, there we go. We have to make a for loop because we have to iterate through all the classes and then through all the occurences of the classes. We're going to look for a certain number of occurences for each class. We're going to get the score for each of these occurrences, and we'll make an if condition to say that if the score is higher than 0.6, we keep the occurrence, and if the score is lower than 0.6, we reject the occurence. All right. Are you ready? Perfect.

So let's start this for loop. So for then, as I just said, we're going to iterate through all the classes and therefore I'm going to add here I for i in range detections.size(1). So detections.size(1) is exactly the number of classes, so this that I highlighted is the number of classes. So we're just making a for loop from zero to this number of classes. That is a number of detectable objects. And so for all these classes, we're going to go inside the loop and we're going to start by introducing the variable J, which will correspond to the occurrence.

Exactly the occurrence. So I is the class and J will be the occurrence of the class. And now we're going to start a second loop, not a for loop this time. It's going to be a while loop because, you know, we're going to put that if condition into the loop, which is actually more efficient. So it's like a loop combined with the if condition at the same time. And the trick to do that you're going to see it's very intuitive is to do this while loop. And since we only want to keep the occurences for which the score is higher than 0.6, well, we simply need to take the detections of the occurrence J of the class.

i. Well, then let's not forget the batch, zero, that has index zero and then we're going to get the score, which is the first element of this tuple here. So we simply need to add zero. Therefore, since zero corresponds here to the index of the score corresponds responds to the index of the occurrence of the class I. Well, this detections of zero zero is exactly the score of the occurrence j of the class i. And therefore, while the score of the occurrence of the class i is larger than 0.6,

Then what are we going to do? We are going to keep this occurrence and how are we going to keep it? Well, we are going to keep it in the variable that we're going to call pt, for point, because we're going to keep that occurrence by keeping the point and therefore the coordinates of the upper left corner and the lower right corner of the rectangle detecting this occurrence of the class i. So pt will be the detections, And we're going to take the same index is zero.

That is the batch, then the class i, then the occurrence j. And then be careful. Try to guess what I'm going to type here. Well, it's not going to be zero because we're no longer interested in the score, we are now interested in these four coordinates: x0, y0, that is the coordinates of the upper left corner of the rectangle, and x1, y1, That is the coordinates of the lower right corner of the rectangle. And therefore, we want to take the last four elements of this tuple.

And so we're going to take the range from one to the end. And the trick to take the range from one to the end is to use this the range from one colon and nothing, and nothing means to the end. Perfect. So here with this trick, we're taking x0, y0, x1 and y1. So now we have our coordinates. That's perfect. But now remember that we created this scale tensor to do this normalizations of the coordinates between zero and one. And that's exactly where we're going to use the scale tensor.

And to use it, we simply need to multiply all this by this scale tensor and that will apply the normalization, which will give us the coordinates of these points at the scale of the image. And finally, we need to do one last thing, we need to transform this tensor of coordinates; that is, all this, you know, all this is a tensor right now. It's a torch tensor. Well, since now we're going to use OpenCV to draw the rectangles thanks to the upper left corner and the lower right corner coordinates that we have.

Well, we need to put that back into a NumPy array, because OpenCV works with NumPy arrays. We're going to use the rectangle function, you know, to draw the rectangles exactly like what we did in the first module. But this rectangle function works only with NumPy arrays and not with torch tensors. So we just need to convert that back into a NumPy array. And to do this, there is nothing more simple. We just use the numpy function like that. And here we go. We have our NumPy array containing the four normalized coordinates of the upper left corner and the lower right corner of the occurrence of the class i.

And now, since we have these coordinates, well, we can draw the rectangle. We're going to do that. still in the while loop, obviously. And you know how to do that. We take OpenCV, cv2, then the rectangle function, and remember the arguments we first need to input frame the image. Then the second argument is x0, and that is pt of index zero, because it contains x0, y0, x1, y1. So x0 will be pt[0]. Then the third argument will be y0, and that is pt

[1]. Then the next argument is x1, and that is pt[2], and the last one is y1, and that is pt[3], because pt[0], pt[1], pt[2] and pt[3] are exactly these four coordinates in the same order: x0, y0, x1 and y1. And now we're just going to add a safety. We're going to convert these values of the coordinates into integers. It's always safer to do that. And to do this, we're going to use the int function to convert them. int, and int. And now be careful, the second argument of this rectangle function from OpenCV is actually the coordinates of the upper left corner of the rectangle.

So these two coordinates here should go into the same second argument. So I'm going to put some parentheses around these two coordinates. And same for these two coordinates that should go into one. Same argument. That's the third argument of the rectangle function. And this corresponds, of course, to the coordinates of the lower right corner of the rectangle that is detecting the object. So, again, I'm putting some parentheses around them. All right. So first argument frame, second argument, the coordinates of the upper left corner and third argument, the coordinates of the lower right corner of the detected rectangle.

Now, next argument, there is two more arguments to go, the next one is the color of the rectangle, and we're going to choose the red color that is coded in the RGB code by 255, 0, 0. All right. That's our next argument. And now the final arguments of our rectangle function is remember the thickness of the rectangle, and as in module one, we're going to choose two. All good. And now let's move on to the next step, which is to print the label onto the rectangle because we will have several objects to detect.

So we want to print the label dog onto the rectangle that is detecting the dog and then the label person onto the rectangle that is detecting the person. So it's indeed quite useful to print a label. So to print these labels, we're going to use OpenCV again, cv2, and then we're going to use another function. You can see that OpenCV has many functions, but the function we want right now is called putText. There we go, this one, putText, and this function takes several arguments, not exactly the same as the rectangle function, but pretty close.

The first one is, of course, our frame. The second one is the text to display. And to get this text, we need to use the labelmap shortcut name that we gave to VOC_CLASSES. Remember, VOC_CLASSES is this dictionary that maps the names of the classes with numbers and we can get the label of the text we're interested in. That is the class we're dealing with right now, which is the class i. Well, we get the index i minus one. Why minus one? It's because indexes in Python start at zero, so the index i minus one is actually the index of the i-th class.

All right. And then third argument will be the position of the text where we want to display the label and we're going to display it at the upper left corner of the rectangle, just above the upper left corner. And therefore we need to take these coordinates because they correspond exactly to the coordinates of the upper left corner. So that's our next argument. Then we need to choose a font. That's our next argument. And we're going to pick the following font, which we get from our OpenCV library.

And the name of the font is called FONT_HERSHEY, and not COMPLEX, but SIMPLEX. That's a nice one. Right? Then we need to choose a size of the text. We're going to choose size two, then a color of the text. We're going to choose the following color, 255, 255 and 255. Then a thickness of the text we're going to choose two again. And finally, we want our text to be displayed continuously, you know, with continuous lines and not little dots. And to make sure we get this, we need to put here

the last argument, which is going to be cv2.LINE_AA. Right. That will just give us some continuous lines to display the text and not little dots. And that's it. We displayed a nice label onto our detected rectangles. And now eventually we have one last thing to do inside this while loop, and then after that, one final thing to do overall. This one thing we have to do inside this while loop is, of course, to increment J because right now we're dealing with the occurence zero because J equals zero.

And we did not do a for loop. We did a while loop and in a while loop. We must not forget to increment the iterated variable. And that is J. So in other words, we just need to deal with the next occurrence of the class i. And to do this we just need to increment J like that. J plus equals one. Perfect. So now we can get out of this while loop and also get out of this for loop, because we did exactly what we had to do for all the objects that can be detected.

And now the final thing that we need to do is just to return the frame and that's it. We have the frame returned with the detected rectangles on any object that is part of the training of the SSD model. So, you know, the SSD model was trained to detect between thirty to forty objects. Here in this loop, we look for all these objects and several possible occurrences of these objects. We give them a score. And if this matching score is high enough, we keep it.

And therefore we have several objects detected on this return frame with the rectangles and the labels. So congratulations. That was the hardest part. I hope that's OK. Now the rest will be much easier and soon enough we should be able to see that output video with the several detected objects. I can't wait to show you this and until then, enjoy computer vision.

007 Object Detection - Step 7_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this Python tutorial. Today, we're going to create the SSD neural network, so we already defined our detect function. Now, the main thing that we have to do left is to indeed create the SSD neural network. But the good news is that we already have the weights of a pretrained SSD neural network. What we'll simply do is create an object that will represent the neural network itself, thanks to the build_ssd function that we import from this SSD python file.

I recommend to have a look at this. And then after we create this neural network object, we will get the weights by loading from an already pre trained SSD neural network. The weights are contained in this file. We're going to get these weights by using torch.load, which is a function of torch, and that will open a tensor that will contain these weights, and then using another function, the load_state_dict function, we will attribute these loaded weights to our instance object of our neural network.

So that's exactly the process. It's not that hard. We will do it in three or four lines of code. So let's do this. The first thing that we need to do is to create our neural network object. So we're going to call this neural network net just to align with this variable here. But we could actually choose another name. It's just less confusing this way. And now, as we just said, we're going to use the build_ssd function, that is a function from the SSD python file.

So we call this function build underscore ssd. And in this function, we actually have to input only one argument. This argument is the phase. You have two possible phases, the train phase and the test phase. But here, since we're going to use an already pre trained model by loading its weights, well, we're not going to train anything. We're just going to test, actually, because we're going to test the SSD model on our video of the funny dog. So the phase we have to choose here is test.

And we just put it this way in quotes test just like that. And that's it. Our neural network, our SSD neural network is created with this single line of code. Awesome. Then next step, as we said, the next step is to load the weights of an already pre trained SSD neural network. And the name of this already pre train neural network is exactly ssd300 underscore mAP underscore seventy seven point forty three underscore v2. That's the name of the neural network.

That's a powerful one. It was pre trained to detect between thirty to forty objects. And you're going to see that on the video, that it's not only going to detect the dog; it's going to detect more. So actually this model and this will be part of the homework, you will have to test this model on other videos containing other objects. So that's the best pre trained model we could find. And believe me or believe the paper, it is actually more powerful than some other great object detection models, like Faster R-CNN or YOLO, according to the paper.

That is according to the cases tested by the paper. The SSD is the most powerful among SSD, Faster R-CNN and YOLO. All right. So let's load these weights and to load these weights, we just need to take our net object and then we're going to use the load underscore state underscore dict function. And inside this function we input, in quotes, our pretrained model, ssd300 underscore mAP underscore seventy seven dot forty three underscore v2 dot pth.

But these weights, we're going to put them into a tensor, and therefore inside the load_state_dict function, I'm going to call another function which I already mentioned. It is the torch.load function, so the load function from the torch library, and this torch.load function will open a tensor that will contain these weights. And then the use of the load_state_dict function is to attribute these weights to our SSD neural network object. All right.

So that's almost ready. We just need to add two more arguments in our torch.load function. The first one is map underscore location, and that should be equal to lambda storage, and a third argument, loc: storage. All right, so that's just the way to open a tensor that will contain these weights. And so now not only we have a tensor that contains these weights, but also these weights are attributed to our SSD net object. All right. So now the neural network, SSD, Single Shot MultiBox Detector, is created.

So that means that we have the frames coming from the video and we have our neural network net. But remember to apply the detect function and the frames. We not only need the frames and the net, but we also need the transform transformation. And that's exactly what we're going to create in the next tutorial. We're going to create this transformation that will make sure that the input frames coming from the video and that will be the input of the detect function, will be compatible with our SSD neural network.

So let's just create this last thing we need that is a transformation in the next tutorial. And until then, enjoy computer vision.

008 Object Detection - Step 8_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this new tutorial. All right, so in the previous tutorial, we created our SSD neural network. So now we have the frame and the net, the neural network. So we have one last thing to create before we are ready to apply the detect function. It's the transformation. So that's exactly what we're going to do in this tutorial. We're going to create that transformation. I'm saying create because we're actually going to create an object of the BaseTransform class.

So it is exactly this object that will do the transformation itself on the image so that this image is compatible with the neural network. That is, this transformation will make sure that this frame can get into the neural network net. All right. So let's do this. It's going to be very easy and fast. We just need one line of code because we have the BaseTransform class. We just need to create an object of this class. So let's do this. We're going to call this transformation transform, obviously.

And since this transform transformation is going to be an object of the BaseTransform class. Well, I'm calling this class and now we have to input several arguments. So the first argument is net.size, and net.size is the target size of the images to feed to the neural network. So here we go, net.size. The second argument is a tuple of three arguments, a triplet. It's going to be a triplet of three numbers that will allow us to put the color values at the right scale.

And what is this right scale? Well, that's exactly the scale under which the neural network was trained. That is, this neural network from which we're loading the weights was trained. It was trained under some certain convention. And part of this convention concerns the scale. And what we're doing now is exactly putting the right scale for the color values. So now I'm just going to input three numbers. Don't worry about the numbers. These are just the numbers to get the right scale, but it's not the most important.

So these numbers are the first one is 104, divided by 256 point zero. Then the second number is one hundred and seventeen, divided by 256 point zero. And the third and final number is one hundred and twenty three, divided by two hundred and fifty six point zero. All right. So net size is the target size of the images to be given to the neural network and these three values here are some scale values to make sure that the color values are in the right scale.

And that's it. Actually, our transformation is ready. So now it's time for some exciting stuff. In the next tutorial, we will actually open the video. Then we will iterate on the frames of this video because I remind that this technique is a frame by frame detection. So we're applying the detect function on each frame of the video. You're going to see that this two seconds video has sixty eight frames, I think something like that, 67 or 68. And we are going to apply the detect function on the sixty eight frames of this video.

So the first thing we'll do after opening the video is that we'll get all these frames, then we'll apply the detect function on each of these frames. Then this detect function will detect some dogs, humans or whatever on the frames. We will print the rectangles on each of these frames and then we will reassemble the whole frames to make a new video. That is the original video with the detected rectangles detecting the objects. So I can't wait to do that in the next tutorial.

We're about to see the final video. Can't wait to show you this. Until then, enjoy computer vision.

009 Object Detection - Step 9_en
================================

See the code [here](./Resources/Computer_Vision_A_Z_Template_Folder/Module%202%20-%20Object%20Detection/Code%20for%20Mac%20and%20Linux/object_detection_nocomment.py)

Run the code:  

`uv run python 71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-\&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module\ 2\ -\ Object\ Detection/Code\ for\ Mac\ and\ Linux/object_detection_nocomment.py`

Hello and welcome to this tutorial now we have everything we have our frames that we're going to get from the video, we have our neural network net, the SSD neural network, and we have our transform transformation. So we are ready to do some object detection on a video. This video is going to be the funny_dog.mp4, that is this video of this very cute dog bouncing on the field on the grass. There is Kirill in the video. We're going to try to detect Kirill as well, another human, and some other humans behind it, see if it's powerful enough to even detect the humans that are behind the dog.

Well, we might figure it out in this tutorial. And if not in this tutorial, it's going to be the next one. So let's do it. Let's start by opening the video. That's the first thing we need to do. Then we're going to get all the frames of the video one by one. We're going to apply the detect function on these frames with our existing net and our transform transformation. Then we'll get the processed images with this rectangle and then we'll reassemble the whole thing to have the final video.

All right, let's do this. Let's first open the video. So we're going to create a new object that we're going to call reader. And this object is going to be created with imageio. imageio is a great library to process videos. There is another great library that could do the job, that is PIL, in capital letters. We actually tried that, but it turned out to be much more efficient with imageio. So we're going to open the video with imageio. And to do this, well, first we get our imageio library, and then we're going to use the get underscore reader function.

And inside this function, where do we need to input. Well of course it's the video in quotes and the video is. Well the name of the video is funny_dog.mp4. All right, so that opens the video, funny_dog.mp4. We're going to watch the video again before we get the final output, then the next step is to get the frequency of the frames. That is the FPS frequence FPS means frames per second. And we just need to get this frequency because we're going to need it afterwards.

So let's call this frequency fps. I'm introducing a new variable and to get it well, we can get it from our reader object from which we use get underscore meta underscore data, parentheses, nothing inside, but then in square brackets here you have to specify in quotes fps and that will just get you the FPS frequence. That is the number of frames per second. All right. And now next step and you're going to understand now why we needed that frames per second frequence.

The next step is to create an output video that is going to be the final output with that same FPS frequency. And we're going to create that output video with, again, imageio. So we have to give it a different name. We're going to call it writer. And again, we're going to call our imageio library, and this time since we're not opening a video, we are creating a new video, we're not going to use the get_reader function. We're going to use the get_writer function.

So that basically creates something like an object that will contain a video. And this something will add the sequence of frames. You know, we will append the processed frames, that is the frames on which we apply the detect function. So there we go, get_writer. And then we need to input two arguments. The first one is the name we want to give to this output video, and we're going to call it, well, very simply, output.mp4. This way, output.mp4. And the second argument, which is actually the frequence, how many frames per second do we want?

And so well, the name of the argument is fps. You have to specify it. And this is equal to this FPS variable here that we got thanks to the get_meta_data function from our reader object. So FPS equals FPS. All right. So now we have everything. We have all we need to start this for loop and process each of the images of the funny dog video. And so, of course, you understand that in each step of the loop, we're going to work on a specific frame of the video.

And on that frame we're going to apply the detect function, to detect the objects on the frame and print the rectangles. All right. So let's start this for loop for i. So i will just correspond to the number of the image that is processed. So, you know, I'm going to go from zero to I told you there's going to be sixty eight frames, so I'm going to go from zero to 68 or 67 or something like that. So for i, and then frame, of course we're iterating over the frames of the video.

So that's why I'm taking frame. That's just the name of the variable. That's what exactly correspond to each of the frames of the video. So for i, frame in, and then we can use enumerate, parentheses, reader, like that, so that we'll just iterate through all the frames of the reader video, the funny_dog video. So for i, frame in enumerate reader, well, what do we do? We simply need to apply the detect method on this frame right here to have some objects detected by the net, which is our neural network that we created associated to the right transformation, the transform object here to make sure that this frame can be accepted into this net.

All right. So nothing more easy to do here. We apply the detect function to our frame with our neural network net and with our transformation transform. However, there is just a little trick here, and that is actually an advanced structure. Remember, it's an object of the build SSD class. And in order to get this neural network that is expected by the detect function, it's not only net that we need to input, it's actually net.eval. That's just to align with the way the build_ssd function was made, but basically that net.eval represents our neural network net from which we get the output y, and therefore the detections on each frame so perfect we detected the object on our frame.

But remember, the detect function returns, actually the frame, the processed frame with the detected object. And therefore, I'm going to introduce here a new variable that will represent that process frame. And there is actually no danger to call it again frame. So I'm just overwriting the frame here. But that's totally OK here. The frame is the original frame with no detection made yet, and this frame is the new frame after we apply the detect function, with the detected rectangles.

All right. So now the loop is not over. What do we need to do? Well, each time we get a new processing frame with the objects detected, we need to append this frame to our writer output video. And that's exactly what we're going to do now to append a frame, to the writer video, we simply need to take our writer object, then dot, and then we use the append underscore data function to which we need to input, of course, what we want to append to the writer output video.

And that is, of course, this new processed frame with the detected objects. Perfect. So now the process frame is appended and now we can just add print I just to see during the detection which frame we reached. Right. That's just a practical thing to see. The number of the process frame will be displayed during the detection. And finally, last line of code. Well, we just need to close the process that manages the creation of this video and to close it. We just need to take our writer and then add dot and then close, parentheses, the close function that we'll close the process and we'll get the output video in that same repository.

That is our working directory folder. All right. So that's it. We're ready to watch the final output. So what do you think? Do we do it in this tutorial? Well, yeah, let's do it. Let's do it right now. So we simply need to select all the code and execute. There we go. No error. Just a warning. That's OK. That's just a warning for the imageio library. But it's OK. And here we can see the number of the frame that is processed. You can see that it's going actually pretty fast.

So we'll get the final output video very quickly. I told you, there's about sixty eight frames to be processed that is on each frame we were applying the detect function, to detect the object. Let's see what happens and we'll get quickly to the final result. All right, so it's about to end very, very soon, 67. Yeah, OK, so it went from zero to 67. So there was indeed 68 frames to process, that is to detect some object in the video and in two seconds video.

OK, so let's watch the final output. But before that, I just want to show you again the original video. funny_dog.mp4. So let's watch this again. Boing, boing, boing, boing, boing, boing. All right, the dog bouncing on the field. And now let's see what our model was able to do. So there is this dog here, a human here, Kirill here, and some other humans here. Let's see what this model was able to detect. Going to close that video. I'm going to get my output and let's watch the result.

Ready and play. All right, amazing job, the dog was detected, the human was detected, and I didn't have time to see how well Kirill was detected, but I think I saw some detections on this humans. Let's watch this again. So that's an amazing job. You can try to do that with OpenCV or some other models. I'm not sure you'll get such a great result. I actually tried it with OpenCV and I definitely didn't get the same results. There were rectangles everywhere, so that didn't work.

But with this SSD model, detection is amazing. The dog is perfectly well detected. So now let's see. Let's see for the other detection. So the human is also detected, this human here, but it's quite big in the video. So, of course, it's detected. The dog is well detected as well. Let's see some other OK, so the humans behind are hidden by the dog, of course;, they're not yet detected, but let's see what happens next. All right, that's what I'm talking about here on this special frame, this special frame is very interesting because not only we can see the humans behind detected very well detected.

It's actually detected this lady here and and also Kirill was detected, but we lost the detection on the dog. And why is that? It's because the dog merged with Kirill. You see, it has the upper body of Kirill, but the lower body of the dog, and therefore the model thinks that's one same person, and that's why it detected the person. So that's pretty funny. And then if I move on to the next frame, well, the detection of the Kirill person is gone,. And we got back the detection of the dog.

So that's a pretty funny thing that happened here. OK. And then. All right. We had some more dog and more, OK, so that's pretty cool, isn't it? The dog is well detected, the humans well detected, and sometimes we get some other detections on other humans that are much harder to detect. So I hope you are convinced by the power of this SSD. You can actually try it with other ones;, you'll see that it's a pretty great job that was done here by the SSD neural network. In the next tutorial

I'll give you a little homework. It will be to do some detection and some other video, some very cool and really, really beautiful video of some horses running on some field and filmed by the drone. I'd like you to try this because I'd like you to keep in mind that this model can not only detect common things like humans and dogs, but also many other objects like horses, boats, cars, planes, whatever. I think between 30 to 40 objects. So that will be a funny homework to do.

Not difficult, but don't worry, we'll get back to difficult things in Module three with deep convolutional GANs. So I'll see you in the homework and module three. And until then, enjoy computer vision.

010 Object Detection - Step 10_en
=================================

[text](http://host.robots.ox.ac.uk/pascal/VOC/index.html)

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
![203.png](./images/203.png)
![204.png](./images/204.png)
![205.png](./images/205.png)
![206.png](./images/206.png)
![207.png](./images/207.png)
![208.png](./images/208.png)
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

Hello and welcome to the last step of this module, two, object detection, before we start the homework. But here we go with the last step in. This step is going to be about the training of the SSD. So we're not going to implement the whole code that will train the SSD simply because it's a huge code. And besides, you're going to see that you're going to need specific requirements to be able to run the training. So this tutorial is not going to be about explaining how you could train the SSD.

So I'm going to show you the file, how to execute it, and mostly I'm going to show you the dataset on which the SSD was trained. So in case you want to train the SSD with some other objects, you would understand the approach of how to do it. But remember, you're going to see that you're going to need some pretty advanced system. So as you can see right now, I'm on a Web page and this is the Web page that contains the dataset on which SSD was trained. This dataset is not ImageNet, if you were hoping for that, but the PASCAL Visual Object Classes dataset.

So if you remember in the code we saw VOC, you know, VOC_CLASSES, to have the mapping between the classes and the integers. Well, VOC stands for visual object classes, and this is already a huge dataset, not as huge as ImageNet, but a huge one that you will see contains lots and lots of images. So you can find this page at this address. But don't worry, the next tutorial will be an article where you will find the homework folder that will contain all the tools to train the SSD, plus the address of this website so that you can have a look at this better.

All right. So let's go through this Web page. So as you can see, the PASCAL VOC project provides standardised image datasets for object class recognition. So exactly what we're doing. And besides, it provides a common set of tools for accessing the dataset and annotations. So it's not only a dataset, it's also an advanced structure of dataset that helps a lot for the training. And also you can see that there were some challenges, but now finished.

But anyway, it is definitely useful dataset to train the SSD. And so now if we have a closer look at what these datasets are, well, we need to scroll down to the VOC challenges from 2005 to 2012. And here are the datasets. You can see there are several of them from 2005 up to 2012. And the ones on which SSD was trained, I'm going to show you the code and the datasets themselves and how you can execute the code to train SSD on these two datasets.

These two datasets are the VOC 2007 and the 2012. So let's have a closer look at where they are right now. And we need to scroll down even more actually at the bottom of the page. There we go. So here you have this table. That's the most important part of this page. That's where you can see how the datasets are structured and made and what they contain. Exactly. So let's have a look at the first one. Remember, we have the 2007 dataset and 2012 so that the 2007 dataset contains twenty classes.

Remember I told you that the pretrained SSD model we have can detect between 30 to 40 object? Well, among these objects, we have some persons. Well, SSD can detect any person in a video or in some images, then several animals, some birds, cats, cows, dogs, horses, sheeps, some vehicles, airplanes, bicycles, boats, buses, cars. You can do some computer vision for self-driving car. If you have a self-driving car business. I would highly recommend to integrate an SSD model for the computer vision inside your self-driving cars, then also motorbikes and trains, of course.

And then we have some other objects, like some bottles, chairs, dining tables, potted plants, sofas and TV monitors. All right. And I think we have even more. But there you go. You can see you have plenty of objects to detect. So really, really useful. And now if we go to the 2012 dataset of 2012, we can see we also have twenty classes and the data contains eleven thousand five hundred and thirty images containing 27 450 annotated objects. So we're going to have a look at these objects specifically because as I told you, I've prepared for you a folder.

The training SSD folder that contains not only the codes, but also these two datasets. We're going to have a clear look at the images. So we're going to look at some of them. And so what I'm going to do right now is walk you through this folder that I have prepared. So let's open Anaconda. There we go. We need to connect to the virtual platform, of course, because the training is made with PyTorch and some other tools that are preinstalled in the virtual

platform. So there we go. Let's not forget to connect to the virtual platform applications on virtual platform. There we go. And now we launch Spyder. So Spyder is launching, and I'm going to show you this training SSD folder that I've prepared for you. I put it in the module 2 Object Detection folder, which I'm going to go to right now. So in File Explorer, it is on my desktop. That's the Computer Vision A-Z folder. And if we go to module two, you'll find a new folder, this folder training SSD that contains all the tools and dataset for you to train the SSD.

But I have to specify something very important. Now, remember, at the beginning of this tutorial, I told you that you need an advanced system to train the SSD. Well, this advanced system is simply to have CUDA on your machine. CUDA is like an accelerator that is connected to NVIDIA graphics cards, and that allows to speed up considerably the training computations. Therefore, the training implementations that were made are only compatible with CUDA. And I'm going to tell you a fun fact now.

If there was an implementation of the training implemented without CUDA, I can tell you for sure that the training would take several months or even years. This is not a joke. The training of the SSD is, first of all, made with thousands and thousands of images. But if you trained that without CUDA, it would definitely take several months. You cannot train the SSD on your CPU. You have to train it with a GPU and the best you can find is CUDA. So just to set things clear, this implementation is only CUDA compatible, and therefore you will only be able to execute the code if you have an NVIDIA graphics card with CUDA enabled on your machine.

But even if that's the case, well, it would take some time and you would not have your SSD trained in the next hour. But I think it's still interesting for you to see how you can run the training. And therefore that's exactly what I'm going to show you right now. But first, let me walk you through this training SSD folder, starting with the data so you can see we have this data folder that contains several files here. You can have the scripts which are shell scripts and which allow to download the datasets, VOC 2007 and 2012.

So to do that, you simply need to open a terminal and then type sh space VOC2007.sh, then execute, and this will download VOC 2007. And then you can type another command, sh space VOC2012.sh, and then press enter to execute, to download also VOC 2012. But I've already done that for you. I've downloaded these datasets and here they are, they're in this folder, VOCdevkit, and you have VOC2007 and VOC2012. So let's have a look at VOC2007 first.

You have several subfolder, but the one I want to show you is this one JPEG images, which contains lots and lots of images, as you can see. Let's open randomly some of them. So let's see this one, for example. Number eight, it's a chair. All right. So that's the ground truth for the chair. Remember Kirill's intuition lectures. You need to start with ground truth. The ground truth is the truth, that there is, in fact, a chair right here on this image. So that's the ground truth that will be compared to the prediction of the SSD during the training, just before a possible error is back propagated into the neural network.

All right. So let's close this. Let's open another one, No.14. It's a car, a yellow cab, probably in New York, I would say maybe or some other cities in the US. But there we go. That's to detect a car. So it's a ground truth for a car number thirty one, then a train. There we go. You can even detect train and let's open a few more. So that's a pigeon, to detect birds, ground truth for the bird. And now 53, a cat, cute little cat and one last one hundred. Well, let's go further.

Let's open the number one thousand five hundred and eighty six. And that's a beautiful horse jumping. And speaking of horses, well, that's going to be the homework for this section. It's going to be it's more going to be a fun homework for you to relax and enjoy applying some object detection on some really, really nice videos. We're going to do some object detection on beautiful horses running on a field. So there we go. You have the objects. And now let's have a look at the other dataset because the training is made on the two datasets at the same time.

So have to scroll back up. There we go. VOC2007. And now let's have a look at VOC2012, same subfolders, but this time with different JPEG images. All right. Here they are. So in VOC2012, you actually have images of several. 2007, 2008, and probably 2009, there we go, and up to 2012, so let's open any of them. For example, this one from 2010, beautiful dog with a somewhat suspicious look. But I love dogs. I hope you liked the dog bouncing on the field that we detected during this module two.

I really like this dog. So let's have let's open another one. Let's open one image from 2011. There we go. This one. Well, two nice persons, probably a mother with her daughter. So very nice. Let's open one from 2012 now, and that will be our last. So there we go. The last ground truth we have, oh, another kid and we can see several persons. This one is actually interesting. There are several ground truth in this image. So maybe let's open the last one to look for the last object.

So that's another person and another person. So probably all the images from 2012 are persons. Now, here we have a horse and a person. So that's basically combining several different classes for the SSD to be able to recognize several objects in an image. All right, so we're going to stop here and now now that we're done with the dataset, I'm going to show you the code and I'm going to show you how to run the code. First, let me just scroll back up to find my way back to the folder.

There we go. Script's done. Data done and going back to the main training SSD folder. All right, so in this folder, you also have besides the data, you also have the layers, which was the same folder as before when we made the detection. So that's because in order to train the SSD, we need some of the functions and modules of the SSD. Then we have ssd.py, the implementation that contains all the architecture of the SSD. I encourage you to have a look at this.

And we have our trained file, which I'm going to open right now, because that's from this file that we're going to execute the training of the SSD on these two datasets, VOC2007 and VOC2012, all right, and then we have utils, which contains some tools for the training like augmentation. So augmentations are some ways to increase the amount of images so that we can have even more material to train our SSD, even if we have already lots and lots of images.

You can actually check that in our deep learning course. We have some tutorials explaining in more details how image augmentations work. And then finally, we have this folder that contains some weights. So make sure to understand that these are not some weights of some pre trained model, because actually right now we're doing some training, but these are just some initialised weights. You imagine that they need to be initialized in some way, a way that should be compatible with the future.

Updates of the weights during the training. So these are the weights. And now we're going to go through this train file. And mostly we're going to execute the code to show you how the training is done. It's actually going to be very easy. We simply need to select the whole code and then press command or control enter to execute. But before we do that, I would just like to show you some of the arguments here. So basically, these are some boxes containing all the arguments that you can change if you want to change the way the training will be done.

So, for example, you can change the argument related to the learning rate here. The default learning rate is 0.01, but you can change it to 0.05,. For example, if you want to try a different training, then you can also change the parameter for the momentum, the weight decay, the gamma parameter. Well, these are all the parameters that you can change, the hyperparameters, to do some hyperparameter tuning of the training. But again, remember that training is taking lots and lots of time.

So it's mostly for the research and developers working on the state of the art deep learning models. That's not for us to do right now anyway. But then you have some other parameters. I mentioned ImageNet, which is another big, huge dataset on which you can train your models and computer vision models. And therefore, if you want to train your SSD on a different dataset than VOC 2007 and 2012, well, here is the parameter related to that, which contains the path to the datasets, data/VOCdevkit.

That's exactly the path: data is this folder, and then VOCdevkit is this folder containing VOC2007 and VOC2012. All right. So let me go back. So basically, that's how it works. You know, you have several hyperparameters. You can change them to experiment different trainings and the rest is some implementation of other functions like xavier and the weights_init function that initializes the weights the proper way. So we're going to see that in more details in module three, because in module three, we will implement from scratch the training of the GANs, generative adversarial networks, because this will be possible to do without CUDA and without thousands of lines of code.

So you have central functions and mostly we have there you go, the train function that does the training of the SSD on all the images that are contained in the VOC folders. So there we go. And now to finish the tutorial, I'm going to show you how you can execute this well. So very simply, you just select the whole code again, make sure that you have an NVIDIA graphics card and CUDA enabled. If that's not the case, you will get an error. And believe me,

even if we had a non-CUDA version of this training, well, it would take months or years and therefore this would be completely useless. And that's exactly the reason why the developers have not implemented a non-CUDA version of the SSD training. That is because it would be completely useless. So I'm going to execute now. There we go. The training is on its way and it's basically going to take several hours. So we're just going to stop here. It was just to show you how the training works, how the datasets were structured, and to show you a little behind the scene how the SSD is trained.

And now we hope you understand why we had to use a pre trained model to do our detection. All right. So now we're going to move on to the homework. It's going to be a fun and exciting homework about detecting some beautiful horses running on the field. I can't wait to show you this. And until then, enjoy computer vision.

## 07 - Homework Challenge - Detect Epic Horses galloping in Monument Valley

002 Homework Challenge - Solution (Video)_en
============================================

Hello and welcome to the homework of module two, object detection. As you can hear by the sound of my voice, I'm super excited to start this homework because in this homework, we're not going to try to build the new state of the Art 2018 computer vision model. And therefore, I'm giving you this homework for three different purposes. First, to congratulate you for passing the first half of this course. Indeed, we have done the two first modules. There are three modules, so we are more than halfway there.

Then the second purpose is to make sure that you know how to use the SSD model if you want to apply it on any other video to detect any other objects. So that's what this homework is about. I'm going to give you a new video and I just want to make sure that you are able to use the tool we implemented in Module two to detect whatever objects you would like to detect in the video. So that's the second purpose. And then the third purpose is to give you some inspiration, some excitement for Module three, because module three is going to be quite huge.

We're going to implement a model from scratch and not any model. It's one of the most powerful models in computer vision. That's GANs, generative adversarial networks. And this time we're going to implement the whole model from scratch, including the training that is we're not only going to implement the code that will do the detections. And this time it's not going to be detection. It's going to be actually creation. So you're going to start doing some real creation with computer vision.

But there is not only that, we're also going to implement the training implementation. That is the code that will do the whole process of the training. And therefore, we need to fuel ourselves with energy, inspiration, excitement. That's what I do in my day to day entrepreneurship life. I'm always looking for some positive energies, inspiration, and therefore that's exactly what I'm giving you with this homework. This is going to be an exciting homework.

We're going to do some object detection on an incredibly beautiful video of some horses running in one of my favorite places in the world. Not going to tell you what it is now, but it's really one of the most beautiful places in the world. And I actually rode a horse there. So let's do this. Let's do this homework. As you can see, I am starting from scratch. The first thing we need to do is to open Anaconda. There we go. Anaconda is opening now. We're going to connect to the virtual platform because indeed we're going to use the SSD and we need some preinstalled packages that are all in the virtual platform.

So there we go, applications on virtual platform. Here we are inside and now we're going to launch Spyder, and this will open itself in the virtual platform. All right. So now Spyder is opened. We are connected to the virtual platform. Now, the next thing we need to do is to find the homework folder for module two. So as you might guess, I put it in the Computer Vision A-Z folder, then in module two, object detection. Here it is. That's the homework folder.

And it contains exactly the same codes as before except the object detection code, because we will implement a new code in this tutorial. But you're going to see that it's going to be so simple. We will just have one thing to replace and I'm sure you know exactly what we have to replace. So that's the code, the solution of the homework that we need to implement to make that detection happen. And now I'm going to show you the video of these horses, these epic horses.

You see, I named this video Epic Horses and one of the most beautiful places in the world, my favorite place in the world that I visited. And in case you don't recognize it in the video, this place is Monument Valley, a very mythical place. You can actually ride some horses there, and you can do some other stuff like just driving. But it's really, really, really mythical. So I'm going to open the video now. The video is also mythical. And so here we go.

Let's start the show. So here is the video. It's a ten seconds video. This time I'm going to press play. I hope you will hear the sound because there is a beautiful music with these horses running. That's Monument Valley. That's one of the big rocks in Monument Valley. There we go. Play. All right, I hope you liked it. I really like this video. I think this is absolutely fantastic. I'm going to put it again. There we go. Fantastic. So, of course, you will have the video, you can watch it as many times as you want.

And so now let's do the object detection. Let's see what our SSD is capable of doing if it's capable of detecting the horses inside the video. Well, this should be actually good stuff for the SSD. We're going to try and therefore we're going to implement the solution. So, closing this, I have homework_solution.py open. And so now what do you think we have to do? Well, as you understood, this is a very important thing to understand. This Computer Vision

A-Z package is not only a course, it's also a toolbox that we're giving you so that you can very easily reproduce the codes we're implementing in the course. So that's why I want to highlight that the only thing that we have to do right now, and actually that's the same as what we did in module one, face detection. Well, we only need to take our code from module two, which is here. Let's take the non-commented version. Then, Exactly. As for module one, we're going to copy the whole code and then we're going to close this and then we're going to paste it here and do the required changes.

But this time it's going to be even easier than module one. We only have one change to make. And this change is not even technical. It is just the name of the video. Of course, this time we're not doing some object detection on the video of the funny dog bouncing on the field. We're doing some object detection on the epic horses. That is this video in the homework folder. And and as you can see, the name of the video is Epic Underscore Horses. And that's exactly what we need to replace here.

Funny Dog by Epic Horses. And that's it. You're ready to detect the horses in the video. So make sure to understand this. You have a tool that contains a model that is already pre trained. And to use this tool, you just need to take your video, include all these files here that are the same files as what we had in module two, put the video inside this folder and then just change the name of the video and then you're good to go. The only thing that you have to do is select the whole code and execute.

And there we go. The detection is on its way and you can recognize the same process as what we saw in Module two. It is processing each of the images of the video. And on each of these images, it is detecting the objects. So remember, we had we worked on a two seconds video with the funny dog, and this time we work on a ten seconds video. The two seconds video had about sixty seven frames, if I remember correctly. So here, since it's ten seconds video, it should be around multiplied by five.

That is something around 300 frames to detect. So it should go up to 300 right now. But it's OK, it's going to come fast and it should take around five minutes on this computer. I have a pretty powerful computer so it might take longer for you, but definitely you will get the result in maximum one hour. You don't have to worry about this. It's not like training the SSD, as we saw in the previous tutorial, you should get the results in maximum one hour.

I don't know how powerful is your computer, but mine is pretty powerful. But it's OK. It's not a computer from MIT. So but anyway, we're not going to wait for the five minutes here. I'm going to accelerate the video and I'll see you at the end for the results. All right, all right, so it's about to end. It should be, according to my calculus, a little more than 300 and oh, no, actually it's already over. So it's actually less than what I expected. But anyway, we have the results.

And exactly as in module two, the result is given in the output.mp4 video, which was created by the writer object from imageio. All right. So let's see the results now. Unfortunately, we're not going to have the music because of course, it's only taking the frames and not the audio, but it's OK. What matters is to see if we get some detection. So here we go. All right. So we can see a first preview of the results so far. It's great. Great start.

We can see the detections of three horses here. There's more, but at least it can recognize some horses. And so now let's press play. Let's see if the detection is 100 percent perfect or if there is some false positive. That's totally possible. And also, let's see if it was able to detect the birds here, which I would be very surprised because they're really small. So I don't think it was able to detect the birds, but if it was, it would be impressive. So here we go.

Let's press play and SSD. Let's see what you got. All right. So interesting. Interesting. I can see, well, some detection of horses, but some false positives. We're going to play back. I saw some cows and also some dogs, so we're going to play that again. I don't know if you saw this: horse, horse, cow, cow, cow, horse, dog, horse, horse, horse, horse, horse. Yeah. So interesting. Interesting. So yeah, the detection is really, really good definitely. But we have some false positives.

This was expected. It's hard to have a 100 percent accurate model today, especially for these kind of tests. So let's have a look again at the video by moving the cursor. So here it's perfectly well detecting the horses, and let's move forward a little bit horse so we can detect this horse here, this one and this one. And that's it. Let's move forward. And here we go with the first false positive it is detecting right here a cow. But actually, he's pretty right.

When we think about this kind of wool here that we see on this horse actually looks like the one of a cow, right? I've been many times in the countryside in France; I'm sure that I've seen this wool on cows before. So and if you play the game to isolate this one without the context and without everything around it, well, we even humans well, myself actually could confuse it with the cow. So that's pretty interesting. It's actually a mistake that we could accept.

And then if we move forward again, I think I saw some other false positives. Horse, horse. That's perfect. Great detection here and here. Another cow. And maybe that's because, you know, cows or there are a lot of white cows, and here we don't see the head of the horse. And therefore it's also easily confusable with a cow. Well, it's obvious here that it's a horse, but due to its white color and due to the fact that we don't see the head, it seems fair that SSD did confuse that with a cow.

Then let's move forward even more. And then we got some other false positives, but this time with some dogs. So here, nothing to say. The horses here definitely don't look like dogs, but this was not very easy for the SSD because, you know, this red rectangle here detecting a dog is actually for this horse here. And since this horse is hidden by this horse right here, well, it's actually pretty hard to recognize a horse. And besides, if we have a little imagination, we can still transform it into a dog.

So that would explain. But again, I'm telling you, this is really, really hard to get a 100 percent detection. So let's move forward again. Cow, another cow here. We first went from horse to dog and now from a dog to a cow. So a lot of style transfer is happening here. And let's and another dog here, actually. OK, two cows now and one dog. So that's the bad result here we see on this frame. So pretty bad. But remember, in the end, we get some absolutely great results.

All right. Let's move forward a little bit. Nothing here, nothing on this frame. Two dogs, one dog and one cow, one cow. Two cows, three cows, OK, so pretty bad, it's actually a sequence, you know, it's actually this sequence that is pretty bad, but then it's going to get better. And here we go again. SSD is coming back. It actually got tired, but now it is now back in the game detecting correctly one horse. And now it's not only getting back in the game, but smashing the detection, detecting three horses and again, one horse and one cow.

One horse. This beautiful horse here. It's actually a great horse running sequence here. Then two horses, three dogs, one dog, one cow, two dogs, one horse, one dog, and then actually I think it's making some correct predictions. So that's horse, horse, dog. Here we see three horses and one dog, horse, cow, horse, horse, horse, horse, three horses, horse, horse, horse, three horses again, three horses. So as you can see, the result is really, really good.

Horse, horse. Some horses everywhere. Everything is great horse. And again, well yet here it's very obvious we can see some really clear frames of horses and. Actually. Here we can see the perfect detection of what is happening in the frame because we have three horses in the frame and it is detecting the three horses and as I told you, impossible to detect the birds, they're way too small. It's only for the humans so far, in 2017, as I'm speaking. All right. And let's move on to the end.

All right, so happy ending, so perfect, I hope you like this homework and mostly I hope you are now inspired for the third module of this course. You're going to need some energy. You're going to need some focus. And I can't wait to implement the GANs with you. Until then, enjoy computer vision.

## 08 - Module 3 - Generative Adversarial Networks (GANs) Intuition

001 Plan of Attack_en
=====================

![221.png](./images/221.png)
![222.png](./images/222.png)
![223.png](./images/223.png)

Hello and welcome back to the course on Computer Vision. In today's tutorial, we'll talk about the plan of attack. So what we will learn in the section about GANs. We'll first talk about the idea behind GANs, and who came up with the idea, and why they're generally even necessary in the world, why the world needed them and how they have helped the space of neural networks and computer vision progress forward, what purpose they serve. I think this will be a very important tutorial to lay the foundation of why we're going to be doing what we're doing in this section, why it's important to learn about GANs.

Then we'll talk about how GANs actually work. We'll get into the detail, into the nitty gritty of GANs, and we'll actually look at three steps. This was a very long tutorial, so broken down into three tutorials to represent the three steps that we take. So those are just three iterations of the training process, which we'll look at in detail and watch our network grow is going to be very exciting to observe. But also keep in mind that these are just three steps out of the hundreds and thousands that actually happened during the training.

So you can imagine how, you know, what a small portion of the training process we're going to be looking at. But at the same time, just those three steps, they will help us lay that intuition foundation. So when you get to the practical tutorials coding with Hadelin, you will know exactly what's going on and exactly what's happening. Also, we'll talk about applications of GANs and how they are changing the world, how they're applied in so many different spaces.

And hopefully this tutorial will inspire you to come up with your own applications and see how you can use GANs in either your work or your hobbies or maybe your side projects that you might be working on already or might start after this course. And this is quite a technical section. So I we have included some annexes to the course at the bottom, artificial neural networks and convolutional neural networks. Make sure to check them out. You'll need them, especially in this section, because we'll be talking about things like back propagation and we won't be actually talking a lot about back propagation, gradient descent,.

But they will be underpinning concepts in the process of training a neural network. So if you're not familiar or aware of those concepts and highly encourage you to check out the annexes of this course before proceeding with the section, because it will be helpful knowledge for you to really soak in the concepts that we're going to be talking about in the upcoming tutorials. And on that note, I can't wait to get started with the first tutorial in this section, and I look forward to seeing you there.

And until next time, enjoy computer vision.

002 The Idea Behind GANs_en
===========================

![224.png](./images/224.png)
![225.png](./images/225.png)
![226.png](./images/226.png)
![227.png](./images/227.png)
![228.png](./images/228.png)

Hello and welcome back to the course on Computer Vision. In today's tutorial, we'll talk about the idea behind GANs. GANs were invented by Ian Goodfellow, or to be entirely correct, by Dr. Ian Goodfellow, who currently works at OpenAI as a researcher. And he's only 31 years old, but he actually created GANs even earlier. So when he was in his late 20s, a couple of years ago, he created GANs. And the story goes that he thought up the idea for GANs And when he was at a bar, I don't know if that's true or not, but you can definitely check out more about all of that online.

But it's a crazy story anyway, how someone at such a young age has brought something to the world that is really drastically changing this whole field of neural networks and computer vision. And so what are GANs? The abbreviation GAN stands for generative adversarial network. And we're going to talk more about what GANs are and how they're structured, how they're trained, what they're used for in the further tutorials in this section. But today, I just want to talk about the philosophy.

Why were they created in the first place? Well, the reason why GANs were constructed is because neural networks are generally good at predicting things or classifying things and solving problems. But we wanted to create or I guess better to say that researchers, A.I. researchers wanted to create a type of neural network that which can create for itself. And that's why they came up with this idea of generative adversarial networks. So GANs can actually generate images, they can create images of, like, kind of photos of things that never actually existed before.

So they learn about the world. They learn about other objects that we have that we use or animals or anything, and then they can create new versions of those objects that actually never walk this planet or never these objects never existed, were never built by humans. But they can create images of those objects. So they can actually if you think you can think about it as they can have an imagination and the way that GANs work is, they have two components.

They have a generator and a discriminator. And these two components are constantly in touch. The generator generates images and the discriminator then assesses those images and tells the generator whether or not those images are likely to be similar or are similar to what it has actually seen in the real world that already exists. So he's got these two components that work in tandem. And when you're training, this is the interesting part. This is like a very philosophical part.

We will definitely go into the detail about how the generator works, how discriminator works, how they connected and so on. But what we need to understand is the philosophical concept that when you're creating a generative adversarial network, when you're training it up, you are bringing these two up together from scratch. So it's not like you have. And this is a part of what I needed to get my head around when I was learning about them is that you're not just creating is that like you have a discriminator that really knows everything about the world?

And then it is this generator is generating things and the discriminator can right away tell the generator if that is, you know, that looks like a real object or not. No. The fact is that they start from scratch from zero and then they learn together. So the generator generates some images. For instance, you're generating, let's say, images of tables. And then the discriminator will look at the images that the generator generated and we'll look at some images of real tables.

We'll compare the two and it will learn for itself what is a table, what isn't a table, because it will know by default they will know what the generator generates actually doesn't exist, in reality. It has that knowledge and therefore it will know what is a table, what isn't a table. And then it'll also give feedback to the generator saying, hey, your tables are not really tables because of this. In this in this, I could tell right away. So they kind of playing a game there.

Think of it as they're against each other, but they're learning together. So the generator is always trying to create images which look like real tables to fool the discriminator, to trick the discriminator in believing that those are real tables, whereas the discriminator always has actual real images of actual real tables to compare to in order to learn better. And then also give feedback to the generator. And in that sense, and we'll see exactly the mechanics of the experiment in that sense, they learn together, they grow together, and eventually this whole network as a whole.

It's two. It learns how to better and better and better create these tables that are indistinguishable from their real world tables. And so even though they're working against each other, they're fighting against each other as a whole. The network is getting better and better and better and more robust. So that's the philosophy behind GANs, that they are designed to create objects or images, to be to be exactly to be entirely accurate images of objects, animals or even humans based on what we have in the real world.

So you can think of it as a generative adversarial network is actually learning about our world and then creating objects or images of objects which actually are very similar to what we have in our world but never actually existed. So, yeah, that's I hope that sounds exciting. We're going to delve into that in the upcoming tutorials. And for now, if you'd like some additional reading, there's a great blog post by [unclear]. I hope I pronounce that right.

It's on Hacker Noon. You can check it out there. I've got a link. Basically, it will talk you through the intuition behind GANs. We're going to discuss all of this in upcoming tutorials. But in case you wanted to prepare, in case you wanted to do some prereading so that you're you know, you have an additional point of view, then you can check out some extra insights over there. But again, we'll definitely discuss all of this in upcoming tutorials.

And I can't wait to see you there. And until next time, enjoy computer vision.

003 How Do GANs Work (Step 1)_en
================================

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

Hello and welcome back to the course on Computer Vision. Today, we're going to find out how GANs work. So this is going to be an interesting tutorial. Some exciting slides prepared; it is going to be quite long. So prepare yourself for that and let's dive straight into it. All right. So as we discussed GANs stand for generative adversarial networks and we're going to go through these letters one by one, and then we'll get to the training part of the GANs, which is the exciting part.

All right. So G stands for Generative, and this is a model which takes as input a random noise, a signal, and then it can output an image. The adversarial part stands for the discriminator. It's another model which is going to be rivaling the generator is going to be the opponent of the generator. You can think of the generator as like a thief or somebody who's trying to forge dollar bills and discriminator as as the police officers, the detective. D.

There you go, D for detective. So D is going to be the rival of the generator and D is a model which is capable of learning about objects, animals or people, or basically certain features capable of learning features. For instance, if you show it lots of dogs and then you show it lots of non-dogs, it will be able to after that discriminate between dogs and non-dogs. So in an ideal world, if you show the discriminator, this image, it'll say zero. I will give it a zero probability that it's a dog.

And if you show it this image, it will give it a one. It'll give it 100 percent probability that it's a dog. So that is the ideal world. Now we're going to get to N; now we have the letter N. And so that's why we had this little animation. You'll see, there we go, the network letters jumping around. And that stands for the fact that these two models are actually neural networks. So we're going to replace them with neural networks because that's what they are.

So we've got a neural network on the left, a neural network on the right. And why that's important is because, as we discussed in the annex to the course about neural networks, hopefully you check that out. They are capable of learning. That's where, you know, the weights of those synapses that we see in blue. They are that's where information that's where the training is going to go. That's where those weights are going to be updated so that the neural networks learn.

All right. So we discussed the letters. Let's go through the training. Exciting times. All right. Step one, basically, all the steps. It's not like step one, step two, step three that you need to. consecutively; it's not that they're different. It's all, we're just going to be repeating the same step. We're going to be doing it many times. In fact, here in this intuition tutorial, we're going to do it three times in the practical tutorials. You're going to do it, oh, hundreds and thousands of times.

But for intuition, it's going to be enough three. But basically you will see how the networks evolve over the iterations. So every step is an iteration. Don't confuse step with epoch. An epoch is after you've done your steps; that's one epoch. And then you do another epoch; you do all the steps again and again. So you'll see that in the practice. But back here, what we have is step one. We input the noise signal into a noise, a signal, a random noise signal into our generator.

It just basically kind of like gives it some randomness to generate from it needs to start somewhere and then it generates some images. These images are, as you can see, completely useless, completely random images. And at this stage, what we want to train is we want to train the discriminator. So this is what we're going to be doing. And you will see it exactly the same steps in the practical tutorials. And this is how the generative adversarial networks concept or our algorithm was like was designed in the first place.

So first we train the discriminator and as we discussed, we want the discriminator to be able to distinguish between, for instance, we're going to stick with the example of dogs between dogs and non-dogs. So we need to give it in addition to these random images that we generated, we need to give it some dog images. So there you go. We've got some dog images. And so we're going to input these and batch of a batch of non dog images and a batch of dog images.

We're going to put them into the discriminator and we'll see what probabilities discriminator will spit out. And remember, the discriminator knows nothing at this stage hasn't been trained at all. This is the very first step. None of these two models have been trained. So the discrimination might spit out numbers like this, for instance, zero point eight, zero point three, zero point one, zero point five, like quite high probabilities for the images at the top that that they're dogs, even though we can see they're not dogs. The discriminator has never seen a dog before.

So it might give them some, you know, just based on its initial configuration will just give them some probabilities and doesn't really worry us at this stage. It's got to start somewhere again, but it's going to start somewhere. And we'll fix this as we go along as a train that'll fix this. And then it gives some probabilities to the images below, even though we know they're dogs. The discriminator has never seen a dog before. So it just gives them some probabilities.

That happened to be the outputs of this neural network at this point in time. Or at this stage at this at the very beginning, at the very first stage. So what happens next is we take these values and we look at what they should have been. So we as humans, because we are training this neural network, we know what it should have outputs. In the ideal scenario and the ideal scenario, the top values should have been zeros. The bottom values should have been once.

So the top values, top pictures are not dogs. So they should have gotten a zero percent likelihood of being dogs, but the ones below should have gotten a 100 percent likelihood of being dogs. So that's an ideal world. Obviously our model isn't ideal, but it can learn from this. So what's going to happen is the error is going to be calculated. So basically in every single case, the values will be subtracted one from the other. So zero minus zero point eight, zero minus zero point three, zero minus zero point one, zero minus zero point five, and zero point one minus one, and so on.

So all those will be subtracted, then the cumulative error will be calculated and will be back propagated through the network of the discriminator. So if you haven't you're not familiar with the term back propagation, then I highly recommend checking out the annexes of this course. We talk about artificial neural networks and convolutional neural networks, and you will be up to after that, you'll be up to speed with everything that we discuss, including back propagation.

It's quite a lengthy concept. Not going to discuss it here, but if you are aware of back propagation, then this is exactly what's happening here. These errors are back propagated through network and the weights on the network are updated. So there we go. Now, the discriminator has learned that that is basically the learning process of the discriminator, to learn from its mistakes, and next time is going to do a better job. And now we want to train the generator, so this part of our.

And how we're going to train the generator: we're going to take the same images, images that we've created, this batch of images which are supposed to be dogs and we're going to use them again. So a quick note here is that you will notice that this is exactly what we did in the practical tutorials. We took the images that were indeed that we had generated for the training of the discriminator and we use the same images. In his paper, Ian Goodfellow recommends taking images, generating new images.

So running the noise part and the generation part again and using those images for the training of generator, we just use the same images and it worked very fine. It's up to you how you want to go. You might want to experiment with this part in the practical, if you like, or just follow along with our tutorials and the networks work really well. But just so that you're aware of what it was originally in the paper by Ian Goodfellow. OK, so we're going to take those images and we're going to run them through the discriminator again.

But this time we don't need any dog images because the way that the generator learns is by trying to trick the discriminator and based on whether it succeeds or not, it will update its weight. So it doesn't need to compare to any dogs or not dogs. It just needs to try and trick the discriminator. So the discriminator will provide an output. As you can see, the output is different to what it had before because it has already been trained itself and therefore it now knows what a what a dog kind of more or less it knows what a dog looks like and it knows what a dog doesn't look like.

And as you can see here, the numbers are not all like zero zero zero. They're kind of close to zero. They're lower, but they're not just all zero zero zero because it takes time for the discriminator to learn as well. And this illustrate the concept that why these two should be trained at the same time. Because if you if, for instance, the discriminator was very well trained, like it was it had been trained for a very long time or it was trained separately and up until to a very good level then and then and the generator was only being trained now.

Then the discriminator would always like completely, completely leave no chances for the for the generator. And that's why the it would be like it would be too smart for the generator. The generator would have no chances of tricking those discriminator. But that would be not good for anybody. They have to they have to train together. They have to kind of get better and better and better with time together. And so so what are we going to do now is we're going to take these values and we're going to compare them to what it should have been.

And do you know what these values should have been like? What would you what would you compare them to? You compare them to zero. But this time we're going to compare them to one, because now our objective is different. We are not training the discriminator now; we're training the generator, and for the generator. It wants to trick the discriminator; it wants those values to be ones. As it can see, those values are much less than one. So it will calculate the error or calculate the difference between each value and one.

And you'll take the aggregate error and it will be and that error will be back propagated through the network of the generator this time around. And yeah, so that's going to allow the generator to now update its weights. They were also, as you can see it, updated its weights there and now this time now, next time around, they will know it will do a better job. It will do a better job of generating the images, because now it knows that this wasn't this wasn't good enough.

So it knows how to how to tweak the weights to improve the result. And again, this is this all boils down to neural networks and the process of back propagation and gradient descent and stochastic gradient descent, which happens in the neural network. So those are concepts that are required in order for if you would like to understand in detail how this is happening and those concepts we discussed in the annex. OK, so that was the first step, right.

So let's move on to step two.

004 How Do GANs Work (Step 2)_en
================================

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

Step two is basically the same thing, but now the networks are a bit more trained and we're just going to do this again to reiterate this whole process and understand it better. So step two, noise goes into the generator. Generator generates images which are not they don't look as random anymore. They're kind of a bit clearer. And we'll understand why. And just in a second, after once we were finishing up with step two, will understand how the generator understand these things, but basically through the through the back propagation of error, the calculation of error, it understood where it was making mistakes, and it's adjusted its weights, and now it's generating images which look a bit more like dogs.

And now we're going to train the discriminator again, and for that, we need some images of dogs, new batch, and now we're going to put all of those into the discriminator, along with the images of the dogs. And it will output some values, so output's the values now we need to compare the values to the actual numbers that we want, that we know which ones are dogs, which are not dogs. The top ones are not dogs, but the ones are dogs. So we tell that to the discriminator.

The discriminator calculates the error, back propagates the error through its network and therefore learns from that and the weights are updated. So next time we'll do a better job at discriminating dogs versus non-dogs. So it's learning. So it's now it's on level two. It kind of like metaphorically speaking, and now we want to train the generator. So we want to get rid of that. The generator, we run the generator again;, we're going to use the same images. We're going to put them through the network of the discriminator is going to output some values.

As you can see, these values are lower. So if I go back, you'll see that the values were 0.8, 0.3, 0.1, 0.5. Now the values are zero point five, zero point [unclear], zero point one. So they've dropped because the discriminator has learned what how that these don't really look like dogs. But as you can see, they don't they didn't drop as low. They're not like dropping to like a complete zero. Well, we'll talk about that later, further down when we're doing step three.

But for now, just kind of notice that. What do we want to discuss now, though? Is that what happens? How does a generator kind of get better? Well, how how to think of that intuitively? Well, again, we take these values. We calculate errors because we want these values to be ones. That's what the generator wants. It wants to trick the discriminator and this error, these errors are back propagated through to the generator, and the weights are updated. And the way to think of it intuitively is these networks are huge.

What we have drawn here is like these are very small just representations of those networks, just like images to show that this is indeed a network. But in reality, those networks are much, much bigger. And the way to think about it is that the the there's the communication happening between the generator and discriminator. So the generator creates these images, sends them to discriminate and says, hey, discriminator. I have some images here. Do you do you think these are images of dogs or not?

And what do you think the possibilities are? And the discriminator looks at them and says, oh, well, you know, those don't really look like dogs to me. I'll give them about 50 percent probability, 10 percent probability, 20 percent probability. And then the generator's like, oh, yeah, OK, you're totally right. These I was trying to trick you. These are not dogs. But can you tell me what I did wrong? You know, like what? Where did I go wrong? And the discriminator in this case might look at the images and say, this is the back propagation, we're kind of like this is intuitive understanding of the back propagation process and the gradient descent.

The the discriminator might say something like, look, I checked your images of dogs. You know, the images you send me and I really have seen images of dogs. So I know that dogs normally, for instance, have eyes. Your dogs have some little black dots which don't really look like eyes to me. And you're missing out on eyes, or, you know, you don't have enough paws, or you don't have tails, and your dogs, those don't look like dogs to me, or they don't look three-dimensional enough.

They look very flat. Dogs that are real look three-dimensional to me. So it's and that's this process of back propagation. This error is actually that's what it's kind of like overall in the human language, telling the discriminator telling the generator. But in reality, of course, it's just telling the generator that, look, you know, you got to you got to this part of your image doesn't feel right. This part of your image doesn't feel right. And just basically dealing with individual pixels and how they should be updated for these images to better resemble dogs.

And then the weights of the neural network are updated. And so the next time you'll do a better job, the generator. So step three.

005 How Do GANs Work (Step 3)_en
================================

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

OK, final step that we're going to look at, noise goes into the generator, the generator generates dogs with eyes this time, and they look more three-dimensional and have ears, for instance. Too bad they have too many eyes, some of them. But already, you know, it's learned from the mistakes it made previously. And so now we want to train the discriminator and we're going to need another batch of dog images. We're going to put them in. And there you go.

So it outputs, and we've got some values, top values, bottom values. Yeah, so what we can see now is that these values are slowly converging, so the values are getting closer. The values for the dogs or the fake dogs are getting bigger with time. And it's harder it is becoming harder for the discriminator to discriminate between dogs and non-dogs. And we also noticed that in the past, when we're training the generator and that's good, that means these images are getting closer to what we want to more realistic dogs.

Again, we're going to take these values and calculate the errors based on what we know they should be and they should be zeroes at the top, ones at the bottom. And that error is going to be back propagated through the network of the discriminator, whose weights are going to be updated. And then then it's time to train the generator. So now we're going to train the generator. We're going to have to put these images into the network and watch. What happens next is we get an output.

You can see this output is lower than it was just now. But also, as you can see, it's slowly it's not as low as at the very start. Again, this is a sign it's showing us that these images are actually getting closer to a realistic dog images. Again, the these values are going to be we're going to take the values, calculate the error, and we're going to back propagate the error through the network of the generator and update the weights there. So there we go. That's how it works.

This is just three steps in training. In reality, there's like hundreds and thousands of these steps and then multiple epochs as well. And as you can imagine, through many, many, many, many iterations, these images are going to get better and better and better and better through this struggle or through this confrontation between the generator and the discriminator. Additional information is definitely available. And one of the best place to go to is the original paper by Ian Goodfellow.

It's called Generative Adversarial, and that's 2014 paper, which you can find on arXiv. Yeah, and he explains everything there. And one more thing I wanted to mention here. When we were talking about the generator, we just said it's a neural network, but this type of neural network we haven't discussed it is not even discussed in Annex. It's called a deconvolutional neural network. In the annexes, you'll find artificial neural networks and convolutional neural networks, but not deconvolutional neural networks.

So I just wanted to make a quick note here. So there's our [unclear] deconvolutional neural network. What a de convolutional neural network is, is if you flip this upside down or run it back to front and then you say run it this way instead of the normal way, you run the other way. Basically, you start with the vector of values, which is our random signal, and you'll get the image. And if you'd like to learn more about deconvolutional neural networks, there's some additional reading over here.

We're not discussing it here because it's not the main concept of for us to focus on. We want to focus on GANs. But if you'd like to learn more about deconvnets, then this is a paper which talks about them; it's called Adaptive Deconvolutional Networks for Mid and High Level Feature Learning, by Matthew Zeiler and others. So yeah, that's a go-to paper for deconvnets. Hopefully you enjoyed today's tutorial and you now know how GANs work in the background and I look forward to seeing you back here next time.

And until then, enjoy computer vision.

006 Applications of GANs_en
===========================

![274.png](./images/274.png)
![275.png](./images/275.png)
![276.png](./images/276.png)
![277.png](./images/277.png)
![278.png](./images/278.png)
![279.png](./images/279.png)
![280.png](./images/280.png)
![281.png](./images/281.png)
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
![293.png](./images/293.png)
![294.png](./images/294.png)
![295.png](./images/295.png)

Hello and welcome back to the course on Computer Vision. Today, we're going to talk about some applications of GANs. All right. So let's have a look. GANs can be used for many different things. And for instance, here's a couple generating images. Image modification, super resolution, assisting artists, photorealistic images, speech generation and face aging. So those are just a couple of examples of how GANs can be used. Then we're going to look into a few of them in more detail.

So not all of them, but just a few. So just to kind of give you some ideas maybe for how you can use GANs in your own life, in your work, maybe in your own projects, maybe in some applications that you might want to create. All right. So generating images, what can they be used for in this space? Well, we saw how GANs generate images;, that's kind of like the core use case for GANs, or how they came to be. And we saw that in an example of dogs. Let's have a look at a more successful example.

Like you can see that it's really hard for a generative, adversarial network to generate an image of a like a realistic dog. But let's see where they do actually really well. So, for instance, these are can you just by looking at this, can you say what this is? What do you think these are images of? They're all images of one certain thing. So you probably can already tell what they are. And by the way, this is just like after one iteration, after one epoch.

And this is taken from an official paper, which I will link to at the end of this tutorial. But this is just like a very undertrained GAN. But you can really kind of see what it is if you can you tell that I'm going to show you just now what it looks like, what these same images look like after more steps. I think it was like after 12 steps. So not steps, epochs, up to 12 epochs, up to 12 training cycles. So if I'm going to show you that and let's see if you'll see if it's easier to tell what's going on.

So there you go. So these are actually generated images. And as you can probably tell, these are images of bedrooms. And this is an example of where GANs are doing really well;, some of these bedrooms look so realistic, right? So here you got a bed, you've got a pillow, you've got a window. Let's see what else here. You've got like a big window here somewhere and somewhere. There's a bed here. Here you've got a bed with some pillows, another window. You can see the lighting changes.

The colors are changing here. You've got a bed and kind of like a closet over there. You've got to like a bed up close over here so you can see is doing well. And that's one of the cases where it can do well, not just bedrooms, but and then just images of bedrooms. But actually when you have a very confined domain where something is like very, you know, like bedrooms and like dogs are usually much more similar one to another, even though they can be a lot of variety.

But there is less variety than in images of dogs because, you know, dogs are so different, backgrounds are different, their positions are different. But for instance, for bedrooms, it works quite well. So we're going to just go back and forward a couple of times so you can see just pick an image and try to observe how it changes. For instance, look at this one. You can see that it's quite pronounced here. Before it was not as well defined. Let's have a look, another one and this one looks quite good, before it looked like that; it looked a little bit different as well.

So as you can see, the more training you put in, the better the final outputs like these ones. They don't look as defined over here. But once you do more training, they look more defined. So there you go. You know, if you want to generate some fake images of bedrooms, then GANs are your go-to. But also not just bedrooms; any kind of confined space, or confined to like very the type of image or object that where the variety isn't that great. then GANs can do a pretty good job. Image modification.

OK, so what does that mean? Well, let's have a look at this example. So here we've got this from the same paper and here we've got a smiling woman on the left. These are images generated by a GAN, all of them. Then you've got a neutral woman in the middle and then you've got a neutral man. So if you take the smiling woman. So basically what they're showing here is that through GANs, through the way that these images are generated, they're actually assigned a vector.

If you look at the neural network that represents them and represent that in a vector, you can then do arithmetic on those vectors. So you can take a picture for a smiling woman, subtract a vector for a neutral woman, and you will get and then you add a picture of a neutral man, Well, you will get the smiling man. So basically by subtracting this from this, you'll get a vector for the smile you added on top of the neutral man, and you get the man that is smiling.

Very, very interesting. A little bit creepy as well. But, you know, that's the state they're at now. Here's another example. Man with glasses, subtract man without glasses, completely different man, as you can see. And then you add a woman with glasses and you get a woman with glasses. Very interesting as well. Similar results have been already seen in the space of text where, for instance, a very famous example is if you use neural networks to represent words or sentences, [unclear] if you take words and represent them with vectors, and then, for instance, you take King and you subtract man and you add the word woman, then you get something close to queen.

And that can be that has been achieved before. But it's not as like not as big as a breakthrough, as the same with images, because images actually represent not just something that we have like an alphabet or different words. They actually represent something that we can see in real life. And as you can see, this woman with glasses over here is pretty distinct. It's pretty. You can really see that it's a woman with glasses, even though these people never existed.

These are all GAN-generated images. And for example, here they're showing that if you tried to do the same with just arithmetic operations for pixels, then you will never actually have the result as good. Because as you can see, you just get like overlay on different images. And that's nowhere near to as good as what we had over here. All right. So that's a what is this what was this application? Image modification. So this next one is a super resolution.

Here's an example from Ian Goodfellow's presentation, where they had an original image which looked like that. Then they reduced the resolution, so made it look like a more grainy and less detailed, and then they applied different algorithms to increase the resolution back. And so there is bicubic, there is SRResNet, and there is super resolution with SRGAN. And so you can see that the GAN did a really good job, even though this one's a bit smoother than did a really good job.

And you can see that is quite crisp. Unfortunately, [unclear] it'd be really cool if they had the image of the in the low resolution image that they created in between here. So the image that they took from from this what they created and then the results, that would be cool to compare, but I couldn't find that image, unfortunately. So all we have is to compare it to the original. And we can see kind of how it performs overall.

Well, but if you look in detail, like, for instance, here on the hat, there is a pattern. And it's not here. There's some like horses or elephants there. They're not here. There's certain detail here that has been destroyed, but nevertheless, this is already very good. You can see the precision. So now imagine if you didn't have the original. If you just have a low resolution image and you want to recreate the high resolution version of that image, then then you could use a GAN for that as well.

OK, photorealistic images, these are very interesting ones. So there was this company, or there was this application online, pix2pix, which allowed you to draw something with just lines, and then you apply a GAN, a generative adversarial network, literally just press this button, basically, and you get a photorealistic image. So the GAN uses this as an input and learns what a human should look like. It already knows kind of from its training what a human should look like and it will overlay styles on top of that.

It will overlay this line image into something that looks like a real photo. And this service was so popular, they got over like two million views, two million visitors on the website to the people that put it up. They just didn't have enough funds to maintain the service. So they had to close it, unfortunately. But it is a really cool YouTube video of a an artist playing around with this. And we'll link to it at the end in additional reading or viewing in this case, and you'll be able to check it out.

There's some very interesting stuff. But this is really crazy. Like, from just a pencil drawing, a line drawing, you get a realistic looking photo like that. Face aging, a popular one. So I think these are all Hollywood actors. I'm not actually sure they look like Hollywood actors. So and I don't really know the background of this, how they did it. Did they? Maybe they took these photos over here at the start and then age them. But basically what was applied here is a generative adversarial network, to generate a sequence of photos from a photo.

So basically, you can use you can start off like a young photo and see how a person will age over time by applying generative adversarial networks. Of course, they have to go through certain training to understand, you know, the concepts of aging to for those concepts to be programmed in, embedded into the neural network. But this is another application of generative adversarial networks, as you can see, quite a lot of different applications.

So the couple of resources that I mentioned, this one is a paper called Unsupervised Representation Learning with deep, convolutional, generative adversarial networks. So DCGANs. This is like a step above GANs, or an enhancement on top of GANs, where the networks are even deeper, and you can find it on arXiv there. And it's actually got a lot of those examples that we talked about. They are given in this paper, if you want to read about it and see some additional images.

And the YouTube video that I referenced is called Artist vs Pix2Pix: is this humor or horror show? [unclear] There's just this artist drawing these images. If you just Google artist versus pix2pix, you'll find an artist drawing these images and then applying the GAN to see how it'll overlay human skin and hair and tones over. And it's very interesting. A lot of the time it's very creepy. All right. So that's applications of GANs. Hope you enjoyed this tutorial.

And I'll see you next time. Until then, enjoy computer vision.

[https://www.youtube.com/watch?v=9cgFPttB_RQ]

## 09 - Module 3 - Image Creation with GANs

001 GANs - Step 1_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to the practical applications of Module three, deep convolutional GANs. GANs mean generative adversarial networks, and they are the new big thing in deep learning, that are used today to do some amazing stuff. One of these things is to generate some fake images based on the vision of real images. And that's exactly what we'll do in this module. And it's part of computer vision because the GANs will have eyes through the convolutional layers to watch all these images and then train itself to reproduce some fake images.

But then you have some other amazing applications of GANs that are, for example, style transfer or face swap. You can make a face swap with CycleGANs. Basically, GANs are the cutting edge models in computer vision. So I'm super excited to implement it with you in this module three. And the good news is that this time we will implement the whole model from scratch. And this not only includes the generation of the images, that is we're not going to take a pre trained model like in Module two to generate some fake images.

We're going to make the whole thing from scratch. And by that I mean we're going to make a brain we're going to create a brain which will have some eyes and we're going to train that brain to make it smart. And by smart, I mean capable of generating some fake images based on the vision of a lot and lots of real images. These real images will get them from CIFAR-10, which is a very well-known dataset containing lots and lots of images. That will be the real images on which our deep convolutional

GANs will be trained, and based on its training. It will then be smart enough to generate some fake images. And you're going to see that fake images. I'm not talking about some random gradients of colors. It really looks like something real. So you'll see that in the end. We will see that in the final tutorial, this module as usual. And now if you're ready, we're going to start implementing this model from scratch, the deep convolutional GANs. So the first thing we're going to do is open Anaconda, because I want to make sure you don't forget to connect to the virtual platform.

There we go. So you go to applications on virtual platform and right after it's loaded, you click on launch here to launch the Spyder IDE. All right, Spyder is coming, and here is Spyder. OK, so now we have to set the right folder as working directory. So we're going to go to file Explorer. We're going to go to where your Computer Vision A-Z folder is. It is on my desktop. We go inside the Computer Vision A-Z folder. And now I have to say congratulations.

You reached module three. This is going to be a big module. We're going to implement a real huge, powerful computer vision model from scratch, including the training. So let's do this. Let's go inside module three, and as for module one and two, you have two codes: dcgan_commented, We're going to look at that right now, by the way, because I really want you to get the structure of the code and we have our implementation that we'll do ourselves. It contains more than 100 lines of code.

So that's quite a challenge, but will make it. But before we make it, I would like to, as I just said, show you the structure of the code. So that's the code, all the lines of the code commented, and you can have a clear global view of the structure. It's important sometimes to take a step back and visualize the structure. So that's exactly what we're going to do now. So we start by importing all the libraries. So that's almost the same as before, except that this time we're going to use torchvision to visualize the images.

Then we set the values of some hyperparameters like the batch size, the image size that is, we said the size of the generated images to 64 by 64. Then we create some transformations exactly like in module two. We'll use some transformations to make the input images compatible with the neural network of the generator. Prepare yourself. This time we're going to have two neural networks. We're going to have the neural network of the generator and the neural network of the discriminator.

So that's going to be something. But these transformations are for the generator. Then we load the dataset from this folder here, data that contains the CIFAR-10 dataset, in batches. So we just have the dataset from this folder. As you can see here, root, we take this data folder, and then we use torch.utils.data.DataLoader to get the images of the dataset batch by batch. Indeed, as you can see, we specify here the batch size to specify the size of the batch and then we use this shuffle equals true here just so that we can get the images in a random order.

All right. And then num_workers equals two means that we're going to have two parallel threads that will load the data and using the data loader with this shuffle and two threads allows us in fact, to get the data faster, much faster when the datasets are huge, which is the case for the CIFAR-10 dataset. All right, then we define the weights_init function that will take as input a neural network and that will initialize all the weight of the neural network.

So we will apply the weights_init function to both the neural networks, that is, the neural network of the generator and the neural network of the discriminator to initialize all their weights the right way for the adversarial networks. And then here comes the structure. I really want to highlight and that I really want you to have a clear understanding that superimportant before we tackle this. So the first thing we're going to do is defining the generator and we are going to define it through a class.

That's the best way to define a neural network. So we will define the architecture of the neural network in this first class G, which will contain this architecture and the forward function that will propagate the signal inside this neural network. Then once we define our generator with this class, will be able to create the generator itself, which will be an object of the G class. So that's the first important section of the structure of the code. Then once we're done with the generator, we'll take care of the discriminator and same will define the architecture of the discriminator with this Class D, which will contain the architecture itself and same the forward function that will propagate the signal inside the neural network of the discriminator.

Then, once we define all this, will be able to create the discriminator itself by creating an object of this previous class, the D class. And then that will be a huge step done because we will have created the brain of our computer vision model because the brain is composed of the generator and the discriminator. But then we will just have a brain, a brain that is not trained yet. So our DCGANs will still be stupid, and therefore we will need to train it.

And that's exactly the last. Section of the code where we will train the DCGANs by training two brains at the same time, you know, we have this big brain of the DCGAN that is composed of two brains:, the brain that is a neural network of the generator and the other brain, the neural network of the discriminator. So we will train these two brains at the same time, according to the process that you saw with Kirill in the intuition lectures, that, as you know, we first train the discriminator with a real image of the dataset.

Then we train the discriminator with a fake image generated before by the generator. That's the first step of this big step here. And then the second step is to update the weight of the neural network of the generator. So we will see that in details. Great details, actually. We will code each of these lines of code by explaining what's going on. And eventually, after we're done with the implementation of this section, not only will we have brains, but also these brains will be smart enough to generate some images.

And since they'll be smart enough, well, of course, we'll make them generate some fake images and we'll see these fake images in the last tutorial. So I can't wait to start. I'm super excited to code all this with you. I'm going to close this now. And here we are back in our non-commented version of the code. That is the code where we will implement the whole model. I already prepared the first sections here where we import the library, set the parameters, create the transformations, load the dataset and define the weights_init function, so that we can directly dive in to the implementation of our future smart brains.

So let's do this. And getting back into my repo, data. Oh, and by the way, this last folder here result is an empty folder so far, but that will exactly be the folder that will be populated with the fake images of our DCGANs. So here we go. Let's tackle our deep convolutional GANs, and it starts in the next tutorial. Until then, enjoy computer vision.

002 GANs - Step 2_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this tutorial today, we're going to start with the big first step of the implementation of our deep convolutional GANs, that consists of defining the generator. That's the big first step. And the second big step will be to define the discriminator. Then we'll have our brains and then we will train these brains to generate some fake images. But today, we're going to start with this big first step, defining the generator, and we'll do it in two steps.

First, we will make the class that will define the architecture of the neural network of the generator. So we will put in a sequence the different modules that is the different layers of the neural network. Then we'll make the forward function to propagate the signal inside the new network. And then once this class is done, will be able to create the generator itself. That is the neural network of the generator by simply creating an object of the class, an instance of the class.

So let's do this. Let's make this class. So to define a class in Python we start with class, and then we give the name of the class, which is going to be G, for generator, and then we'll call the class for the discriminator D And now we're going to use a trick, in object-oriented programming, which is inheritance. We're going to inherit from nn.Module, which contains all the tools that allow us to build a neural network. And it's called nn.Module because the modules are the different applications and connections you can make inside a neural network.

For example, one module can be a convolution, another module can be a full connection, therefore the name. And to apply the inheritance, there is nothing more simple. We just need to put as argument of this class G, the module we want to inherit from which is nn.Module. There we go, this one, nn.Module. So that introduces a new class. And now inside this new class, we have to define the whole architecture and besides will include the forward function to be able to forward propagate the signal.

That's the advantage of making a class. A class is an advanced structure inside of which you can include some properties of the future, instances of the class that will be created. That is the future object and also some different functions that will be like some tools of your object. A quick example, the best example, for those of you who are seeing a class for the first time. Well, we could define a self-driving car with a class in one same class. We could include all the properties of the self-driving car and then different functions, for example, to move forward, function to turn left, function to turn right, a stop function, all these functions that would allow to control the self-driving car.

Well, here, that's exactly the same. We're making a class to not only define the architecture of the neural network of the generator, but also will add the forward function, which is like a tool that we can apply on the neural network. And this tool will be used to forward propagate the signal inside the neural network. So let's do this. Let's first start by defining the architecture of the neural network. And as for every neural network that we make with a class, we do this inside the init function.

The init function is the function you always start with in a class. It is the function that defines the properties of the future, objects that will be created from your class. And speaking of this object, that's exactly the argument that we have to input right now. And this is called self. Self has been a mystery for a lot of people, but there is absolutely no mystery about it. It just refers to the future object that will be created. It's just a common way to specify that when we create a variable, we use the self to specify that this variable belongs to the object.

So each time I put self, that means I'm referring to the object. That means I'm taking the object and setting some properties to it so self. And now we are going to activate the inheritance, because we imported nn.Module to inherit from it. But now we have to activate this inheritance. And to do this we use the super function inside of which we input our Class G, which is inheriting from the nn.Module right here. And then the second argument is self, because we will use the tools of nn.Module on our object, because our object is nothing else than the neural network of the generator.

And the neural network of the generator will be composed of the different modules. from nn.Module, the convolutions, the connections and more. All right. And then that's not over. We just need to add a dot and underscore, underscore init, underscore underscore again, and parentheses., all right, nothing more important to know about this. That's just what we have to type here to activate the inheritance of nn.Module. The next step now is to make a meta module.

What is a meta module? That's a huge module that will be composed of several modules. I remind that by module I mean the different layers, the different connections inside the neural network. So now we'll create a big meta module, which will be a sequence of several modules, some convolutions, full connections, inversed convolutions and more, and to create this module. Well, we're going to take our object because this module is going to be a property of the object.

And therefore I'm taking my object. And this meta module of the object will be called main. main will be the module that will contain all the different modules in a sequence of layers. And speaking of sequence of layers, that's exactly what will introduce right now with the nn.Sequential class, inside of which will create the different modules. All right. So you probably recognize that sequential is actually a class so self.main is actually an object of the sequential class.

But of course, this object represents this module composed of the different modules. All right. So now we're starting to define the architecture of the neural network. And let's start with the first module. According to you, according to the intuition lectures you saw with Kirill, what is going to be this first module? Well, of course, that's going to be an inversed convolution, not a convolution, an inverse one that is exactly the inverse of a convolution.

And why do we have to start with an inverse convolution? Well, that's because the role of the generator is to generate some fake images. And therefore, since CNN takes as input some images and returns as output a vector, well, an inverse, CNN will do exactly the opposite. It will take as input a vector. We will create that vector. We'll call it noise later on in the training. That will be the input of this inverse CNN and it will return a fake image. So you're going to see that the input of this inverse CNN that we're about to make will be a random vector of size 100 and to get the inverse of a convolution in PyTorch, we're going to use the ConvTranspose2d class.

That is, this inverse convolution module that we're going to create will be an object of the ConvTranspose2d class. So let's do it. We take our nn module, because this ConvTranspose2d class is taken from the nn module. So nn dot Conv, capital C, Transpose2d. Here it is, this one that's the inverse convolution, the first module of our big meta module, that is the first module of our neural network ConvTranspose2d. And now we need to input several arguments, get ready for them.

As you can see, there are many of them. All right. So the first argument is 100. That's the size of the input 100, meaning that the input of our inverse CNN will be a vector of size 100. Then the second argument is 512, and that's the number of feature maps of the output. Then the third argument is four, and that's the size of the kernel, which means that the kernels will be squares of size four by four. Then the next argument is one and that's the stride, and the last argument is zero.

And that's the padding, by the way, the architecture that I'm about to define right now. I did not invent it. It is coming from a lot of experimenting that was done by researchers and machine learning and AI contributors. So I did not invent it. I just took an architecture that is open source and that turns out to work very well for adversarial networks. So don't worry about the choice of the numbers. They just come from experimentation. All right. And then we have one last argument, and I'm specifying it because it is actually about the bias which by default is equal to true.

But I'm going to set it equal to false because we don't want any bias. It works better this way. And therefore, I'm setting the bias here to false. So one hundred for the size of the input 512 feature maps in the output, meaning the output of the inverse convolution, not the final output. Then the kernel of size four, four by four, a stride of one, a padding of zero and no bias. That's the first module of our neural network. Congratulations. You just applied an inverse convolution.

All right, and now we are going to normalize all the features along the dimension of the batch, the dimension of the batch is 512. We have 512 feature maps and we are going to batch norm each of these 512 feature maps. And to do this, we take again our nn module, and then we apply the batch norm; we should find it in here. Here we go, that's BatchNorm2d. And as arguments, we need to input the number of feature maps we want to batch Norm. And since there are 512 feature maps, well, we are going to batch Norm 512 feature maps.

All right. So applying batch normalization is pretty simple. Then we are going to apply a ReLU rectification for the nonlinearity of the neural network, that is to break the linearity and to do this, nothing more simple, thanks to our nn module. We take our module, dot, and we apply the ReLU rectifier activation function, and as argument we just need to input True. Just like that, that applies a rectification. Then we are going to apply another inversed convolution, so I'm simply going to take my nn.ConvTranspose2d module, paste it here.

And then here we go with the series of arguments. So this time we don't have 100 for the size of input, because the input is now the output of the previous module, which was an inverse convolution. But in the output we got 512 feature maps and these feature maps become the new input of our new inversed convolution. So this time we don't input 100 here. We input five hundred and twelve. That's the number of inputs of this new inverse convolution. Then we need to choose a new number of feature maps in the output of this new inverse convolution.

And this time we're not going to pick 512. We're going to pick 256. Again, that's a choice motivated by experimentation. That's really not easy to figure out such an architecture. All right, then we're going to choose a kernel size of four, four by four, then a stride of two this time and a padding of one, and then same, we don't want any bias, and therefore I'm adding bias equals False. Perfect, that's our next module. We now have two inversed convolutions;, our generator is getting into shape.

So now we're going to do the same. We're going to batch norm each of the new 256 feature maps. So I'm just going to take this, nn.BatchNorm2d, paste it here, but then replace 512 by 256, because we're batch norming each of the new 256 feature maps and then we apply another rectification, which is going to be the ReLU again. So here, let's just copy this. And pasted here. All right, then, guess what we're going to do again, we're going to apply another inversed convolution, so I am taking this, nn.ConvTranspose2d,

I'm pasting it here. And then the input is actually the output of the previous operation. That is the inverse convolution. So that's 256. The 256 outputs feature maps become the input of our new inversed convolution. So 256. And now guess what we want in the output? Well, you probably understood the logic. We want to divide it by two. So we're going to take 128 output feature maps in this new inverse convolution. And then the good news is that we're keeping a size of four by four for the kernels, a stride of two and a padding of one, and then no bias.

Congratulations. You just applied your third inversed convolution. And so then that's the same. We're going to apply a BatchNorm2d to batch norm each of the new 128 feature maps. So here I am replacing 256 by 128. And we are going to apply a ReLU rectification to make sure we break the linearity for the non-linearity of the neural network. All right. And then guess what we're going to do again. We are going to apply an inversed convolution again. So I'm taking this again.

I'm taking the ConvTranspose2d and I'm pasting it here. And this time we have as input of this new inverse convolution one hundred and twenty eight feature maps because that was the output of the previous inverse convolution. And this time, guess what we want for the number of the outputs feature maps of this inverse convolution? Well, of course we want 64 new feature maps and then good news again. We were keeping a size four by four for the kernels, a stride of two and a padding of one, and then no bias.

All right. We're getting close to the end. We need again to apply a batch norm. So let's copy this again. We are going to batch norm each of the new 64 feature maps that are the output of our new inverse convolution, and then we are going to apply a ReLU rectification to again break the linearity. All right, there we go. Almost over. Don't get crazy too fast. We have one final inverse convolution to make. So that's exactly what we're going to do. We are going to apply our last module, the inversed convolution.

And I'm just copying the name of the module because this time we are going to input different arguments. So the first argument is the number of input, which is the output of the previous inverse convolution. So that's 64 again. And then for the output that's important since we're making the generator that is supposed to generate some fake images. And since these fake images are going to be with three channels, well, the output of the generator is exactly going to be the three channels of the fake images.

And therefore, the number of dimensions for the output is going to be three corresponding to the three channels. All right. And then actually that's the same. We're going to use kernels of size four by four, a stride of two and a padding of one. And again, no bias. So I can just copy this and paste it here. And there we go. We have applied all our inverse convolution. That's almost over. We just need to end this up with a hyperbolic tangent rectification to not only break the linearity again, but also to make sure we are between minus one and plus one.

Have a look at the tanh function; you'll see that the values are between minus one and plus one and also it is centered around zero. And why do we want to output values to fall between minus one and plus one and being centered around zero? That's because we want the same standards as the images of the dataset and because the created images of the generator will become the input of the discriminator that will come after that. All right. So now we just need to end this architecture with our nn module again, and then we apply the Tanh, the hyperbolic tangent rectification for the nonlinearity of the neural network and to be between minus one and plus one centered around zero.

Well, congratulations. You made a neural network that was definitely not a piece of cake. So I guess now it would be nice to have a break. In the next tutorial, we will make the forward function that will propagate the signal, that is the input of the generator through all the different layers of this neural network. So have a good break and I'll see you in the next tutorial. Until then, enjoy computer vision.

003 GANs - Step 3_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this Python tutorial we have just defined in the previous tutorial the architecture of the neural network of the generator, and now we need to add a tool to our Class G, which will be the forward function that will forward propagate the signal inside the whole neural network. The good news is that after the storm we had in the previous tutorial, now things are going to get really easy because we will simply use the main object, which, I remind you, is an object of the sequential class that contains all the different modules to forward propagate the signal in just one line of code.

Let's do it. We are going to define a new function, therefore starting with DEF, and then we need to specify the name of this function, which will be forward for the forward propagation. And this function is going to take two arguments: self, our object, which represents nothing else than the neural network itself, the neural network of the generator. And also because, as I've just said, we're going to use the main object to forward propagate the signal.

But since this main object is a variable attached to our object, well, we need to input self, our object, here to be able to use self.main. All right. And then the second argument you can see it here is actually going to be the input that is nothing else than the input of the neural network of the generator. I remind this input is going to be some random vector of size 100. That's why we specified one hundred here for the size of the input of our first inverse convolution.

This is going to be a random vector input of the generator, which will just represent some noise to generate a fake image. And that fake image will be the output of the generator. It will be the fake image generated by the generator. But to get this fake image, we need to create this random vector noise that will be exactly this input. The input of the generator and this input will have a size of one hundred. It will become much more clear when we start the training of our two brains, the brain of the generator and the brain of the discriminator, because right now you only see some names for the variable, such as the input, but you'll see that we will create those actual inputs later on in the training phase.

So no worries. If it's not 100 percent crystal clear right now, it will become much clearer when we start their training phase. For now, just make sure to understand that we are creating the generator and the discriminator. And right now we're making the forward function that will propagate the signal inside the neural network of the generator. All right. So now things are going to get super easy. We are going to take our self.main meta module, which is the meta module of our neural network object represented by self.

We're going to feed this neural network with the input, which so far is just an argument, but then will become a noise, random vector. We're feeding the neural network with the input, and this will return the output because the signal is propagated through all the different modules, layers of this neural network, and then in the end will get the output, which are the three channels of the fake generated images. And therefore, since we get an output here, I am introducing a new variable that I'm calling outputs, and that is equal to exactly what is returned by the main meta module.

All right. So now that we get the output, we just need to return it. And therefore, I'm just adding the forward function with return output. And then we go. We have our output of the generator. Perfect. So double congratulations because you made the forward function, and because you're done with the whole class defining the generator. But be careful, we just defined the class. Nothing is created yet. And so in the next tutorial, we'll have to create an instance that is an object of the class of the generator class.

And this object will be nothing else than the neural network of the generator defined by the following properties and containing the tool of the forward function to propagate the signal inside the neural network. So let's create this object in the next tutorial. It will be quick and easy, will just create the object and we'll just apply the weights_init function to initialize the weights of the neural network as it should be. That is according to the conventions of the adversarial networks.

So let's do that in the next tutorial and until then, enjoy computer vision.

004 GANs - Step 4_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial, previously, we define the generator through our Class G, which contains the architecture of the neural network inside the Init function and the forward function to propagate the signal inside this architecture. And now that we have defined the class, we are ready to create as many objects as we want. That is as many generators as we want, but we only need one, and that's the one we'll create in this tutorial.

So to create an object of the class, we need to choose a name for this object. And the name we'll choose is netG, for, as you might have guessed, the neural network of the generator. netG. And then, to create an object of the class. Well, there is nothing more simple. You take your class and then you add some parentheses. Why do you only need to add some parentheses? It's because in the arguments of the class we only inherited from the module and we didn't input any argument.

So basically there is no argument and therefore there is no argument to input here. Hence the only parenthesis. Perfect. And so in the flashiest of flashes, we got our generator, neural network, congratulations. And now, as I said, in the end of the previous tutorial, we need to initialize the weights the proper way to respect the convention of the adversarial networks. And to do this, we have the weights_init function that can do that for us. So I'm quickly going to explain what it's going to do.

As you can see, we start with the classname variable. There is some kind of a search tool that will look for some names in the definition of the class. So it will look for some names inside this class and the names it's going to look are Conv and BatchNorm. And since ConvTranspose2d contains Conv, well, it will find ConvTranspose2d, and then it will initialize the weights to 0.0 and 0.02 for the convolution modules. And then same for BatchNorm.

It's going to look for any name in the class that contains BatchNorm, which are of course the BatchNorm2d, to batch normalize the feature maps, and on each of these layers related to the batch norms, inside each of these BatchNorm layers, it will initialize the weights to 1.0 and 0.02. And remember, in each layer, you also have some bias and all the biases at the batch norm levels will be initialized to zero. So that's exactly what it's going to do.

And it's using this class name trick to look for the convolutions and the batch normalizations inside the class to initialize these weights the right way. All right. So that's how it works. And now to apply this function, we just need to take our generator neural network, which is which we've just called netG, and then we add dot, then we're going to use the apply function to apply the weights_init function. So I'm just copying this. And pasting it inside, all right, and this will just apply the weights_init function to our netG object, that is the neural network of our generator.

All right. So congratulations. We now have a generator, a real generator, neural network. So basically we we're done with the first big step of this implementation of the deep convolutional GANs, which was all about defining and creating the generator. Now we're going to move on to the second big step of this implementation, which will be about defining and creating this time the discriminator. So we'll do that in the next three tutorials. We will start by defining the class.

Then we'll define the forward function, and then eventually we'll create our discriminator object. Until then, enjoy computer vision.

005 GANs - Step 5_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial, the second big step of this implementation, we have already created one brain, the brain of the generator, and now we are about to create the second brain of our deep convolutional GANs. I'm talking, of course, about the brain of the discriminator. And we're going to proceed exactly the same way as we proceeded for the generator. We're first going to define a class that will define the architecture of the neural network for the discriminator.

Then this class will also include a forward function to forward propagate the signal inside this new neural network and then once the class is made, will create a discriminator object that is will create the brain of the discriminator. So let's do this. Let's tackle the second big step of our deep convolutional GANs. So we are starting with class, of course. Then we need to give a name to this new class that will define the discriminator. And since we called the class of our generator G, we're going to call this one D.

I think that makes sense. And so D again is going to inherit from the nn module, and so inside we use again nn.Module. All right, then colon, And then we go inside the class to start with the init function that will define the architecture of the neural network. So that's the same. We start with def and then double underscore init, double underscore again, and some parentheses. And inside we only input self, which will refer to the future instances of our class that will be created.

That is the object and that will allow us to associate the specific variables that are attached to the object. That is, I'm talking about the properties of the object. The object will be the new network of the discriminator. So these properties and variables will be the different modules composing the architecture of the discriminator. All right. So now, colon, we go inside the function and same we start by activating the inheritance, using the super function, which takes as arguments are discriminator class and our object self.

Then don't forget we add a dot here, double underscore init, double underscore again, and some parenthesis perfect inheritance activated. All right. And now things are going to get interesting. I'm going to try to make you guess what we're going to start with. We have to start with the first module of this architecture of the neural network of the discriminator. And so according to you, what is going to be this first module? Is it going to be an inversed convolution like before or is it going to be a convolution or is it going to be a full connection?

Well, think about this for a second, and until then, I will get my main again, which represents the meta module that will contain the different modules composing the architecture of the neural network. So exactly like before. So self.main. And this module will be a big sequence of layers. That is a big sequence of modules. And therefore I'm setting this main meta module to be an object of the nn.Sequential class, parenthesis. And here we go.

Let's see if you got this right for this first module of this architecture. Let's see. All right. So to answer this question right. Well, we need to understand what the discriminator is going to do. It's going to take as input a generated image coming from the generator and return as output, a discriminating number, which will be a value between zero and one. Therefore, since it takes as input a generated image, the generated image created by the generator, well, that means it takes as input an image.

And therefore, the first module of our architecture is simply going to be a convolution, not an inverse convolution. That's only for the generator, but this time a convolution. It's going to take as input an image, an image created by the generator and through the convolution. And then, of course, some more convolutions. We will get in the end a simple vector of one element that will contain the discriminating number of value between zero and one. So there we go.

You have the idea and now it's going to be the same as before. We're going to add a series of different convolutions with different parameters and will batch norm the feature maps, and of course, will apply some rectifications. And we'll let you find out about some surprise regarding the rectification. It's not going to be a ReLU. It's going to be something a little more sophisticated, we will see that in one or two minutes. But let's start with our first module.

That is our convolution. So to get this first module, we're going to create an object of the Conv2d class, and therefore I'm taking my nn module, dot, and then I'm getting the Conv2d class. Here it is. Perfect, very easy. Now something less easy, the parameters of this Conv2d class. So it's actually not that hard. And I'm going to give you something else to guess. What do you think is going to be the parameter we have to input here for the first argument of this Conv2d class? Remember, that corresponds to in channels.

That is the dimensions of the input. So as we just said, the input of our discriminator and therefore of this first module, that is, the convolution, is an image, an image created by the generator. So to answer the question, what is going to be the input of this first convolution? We simply need to look at the output of the generator and the output of the generator. Remember, is these three channels here of the image? So the input of our discriminator is nothing else than three, the three channels of the generated image created by the generator.

Perfect. And then it's going to be the same. We're going to specify a number of feature maps, kernel size, a stride, a padding, and choosing true or false for the bias. So here we go. Let's do it. We're going to choose 64 feature maps, then a size of four for the kernels. So so these are going to be squares of size four by four, then a stride of two and a padding of one. And eventually, last but not least, we choose to have no bias. And therefore, like before, I'm choosing bias equals false.

All right. First module done. Congratulations. Now, second module, what do you think the second operation is going to be? We're not going to apply a batch norm yet. We will do that for the next convolution. However, we always need to apply rectification. And that's the surprise I wanted to keep from you. But I'll tell you it right now, we're not going to use a rectifier activation function. We're not going to use a ReLU function. We're going to use a leaky ReLU.

So what I'm going to do now, I'm going to go to Google. Here is Google and here is the leaky ReLU, the leaky ReLU is very close to the ReLU, but besides having the max of zero and X, which actually is the formula for the ReLU, we have this addition of the negative slope multiplied by the min of zero and x. So that's a slight change in the formula. And if you put that into a graph, you can see the difference. The ReLU is a horizontal line equal to zero here for the negative values of X and then the straight line Y equals X, but for the leaky ReLU, we have this slight change here, which gives some negative values for the negative values of X.

So that's the slight difference. I thought it was good to show you this. And now why do we choose to use a leaky ReLU instead of a ReLU? Well, again, that's an artist's job; it comes from experimentation and research. Basically for the convolutions of the discriminator. It works better with the leaky ReLU than a simple ReLU. So I'm getting back to Python, and therefore, if you all agree with the LeakyReLU, let's apply a leaky ReLU. So to apply a LeakyReLU, we take our nn module, and then that and then we will find very easily the leaky ReLU.

Here it is. And we need to input several arguments, of course, the negative slope, and we'll choose not 0.01, but 0.2, again, a value chosen from experimentation and research. So 0.2, and then we have a second argument in place equals false but will not set the value of in place to false will set it to. True, again, if we go back to the PyTorch documentation, by the way, yes, this is the PyTorch documentation, that I highly recommend to go through while watching the tutorials or even any time that a great documentation.

It's very clear. And so if we look at this second argument in place, well, you can see that's an argument that if set to true, can optionally do the operation in place. The default value is false, but we chose to set it to true to benefit from this option. All right. So let's go back to Python that we are and we are done now with the LeakyReLU. All right. Let's not forget the comma and let's move on to the next module. So the next module is going to be another convolution.

Rest assured, we'll get many convolutions as we got many in the first inverse convolutions. So we have a long way to go before making the architecture. So let's do it. Let's add the second convolution and nn.Conv2d, there it is. And let's specify the arguments. So now you understand clearly the logic, the input of this new convolution is the output of the previous convolution, and therefore it is going to be the 64 feature maps and now we need to choose an output.

So since it's actually the inverse operation as the previous one, which was an inverse convolution, well, this time we're not going to reduce the number of feature maps each time for each new convolution. As you might have guessed, we're going to do the exact opposite. We are going to increase and more specifically, multiply by two the number of feature maps in each new convolution, therefore, the size of the outputs here. That is the new number of feature maps we're getting as the output of this new convolution is going to be one hundred and twenty eight.

There we go. I think now you can almost finished it yourself, but we never know. Please stay with me. Then we're going to choose a size of four for the kernel. a stride of two, a padding of one and no bias. Bias equals false. All right. Second convolution done. Perfect. Next step. Next step, as I just give you a hint, is to apply a batch normalization to batch normalize each of the 128 new feature maps. And so that's exactly the same as before. We're going to take our end in module, then dot, and then we're going to apply a BatchNorm2d.

And since we're batch normalizing the 128 feature maps, we exactly need to input one hundred and twenty-eight, exactly like before. No new mystery coming up. Next step. All right. And now that's going to be the same. We're going to apply a new LeakyReLU. So I'm copying this. I am pasting it right here. And good news. We have the exact same arguments. We don't have to replace anything. We choose a slope of 0.2 and inplace equals True. The next step, the next step, as you might guess, and I strongly recommend play this game to try to type the next module in the architecture before me.

The next module is going to be nn dot, a new convolution, of course, Conv2d, parentheses, and now, of course, you guess what we're going to input and what we're going to output, we're going to input what was output by the previous convolution, which was one hundred and twenty eight feature maps. That becomes the new input of this new convolution. And for the output, well, we increase this time the number of feature maps we multiplied by two.

So we're going to get the new output of two hundred and fifty six feature maps. All right. And then again, we choose the kernel of size four, a stride of two and a padding of one. And again, no, absolutely no bias. Bias equals false. Perfect comma. Next step. The next step is to guess what? Well, to apply batch normalization. So we take our nn module, dot BatchNorm2d. And as arguments, we're going to input the number of new feature maps that we got and that we want to batch normalize.

And since what we got is 256 new feature maps, well, we're going to input here 256 to batch normalize these new 256 feature maps. Perfect. Next step, the leaky ReLU again. So nn.LeakyReLU. There it is. And that's the same. I don't know why I'm typing this again. I just need to copy and paste it. And there we go. Now another convolution again. So this time let's not miss it and copy this, copy, paste. So this time we have 256 feature maps for the input and we double it for the output, so we get five hundred and twelve new feature maps in the output of this new convolution and then same kernel size of four, a stride of two and a padding of one.

And no bias. Great, then our batch norm again. Copying this, I'm pasting it just below, I am not forgetting to replace the two hundred and fifty six previous feature maps by the new 512 new feature maps that we have to batch norm. Then we apply our leaky ReLU with the same parameters. So I just need to copy this. Paste it here. I hope you are doing all this faster than me. All right, then, almost over. We have one final convolution to add. This is the last one.

I'm pasting it here. And so we're going to get now 512 feature maps for the input. And now the question is, since this is the last convolution, what is going to be the output? Please don't answer 1024. We're done with the convolutions here. We stop playing the game of doubling the feature maps. No, this time we have to specify the final output, therefore the discriminator. And so if you understood the role of the discriminator, you should be able to guess the output here.

Well, I'm going to tell you right now, it is actually one. Why one? That's because the discriminator is returning a discriminating number, a number between zero and one. So that's a simple vector of one dimension containing this number. And therefore, that's why we have a one here. And then just a little trap. You cannot really guess that. But we're going to keep a kernel size of four, but then we're going to choose a stride of one and a padding of zero, and then that's the same.

No bias. All right. We're almost done. We have one final thing to do for this architecture. If you look at what we did for the generator, well, you can see that after the last inverse convolution well, we applied an activation function again to break the linearity. And we were going to do the same for the discriminator. But this time, it's not going to be the hyperbolic tangent according to you. What is it going to be? It's actually a very classic activation function to use at the end of a neural network.

It is the sigmoid function. And if you went deep into the theory of the deep convolutional GANs, and especially the part related to the discriminator, well, you would understand that the sigmoid function is the best choice because it returns some values between zero and one. And for the discriminator, we actually want to be between zero and one. Why is that? Well, the answer of that question is in the name of the discriminator, it's for discriminating reason.

The principle of the discriminator is that zero corresponds to the rejection of the image and one corresponds to the acceptance of the image. So zero means we reject the image and one means we accept the image, therefore the name discriminator. And so basically we want to be between zero and one to do some discrimination. And that's why the output is actually a value between zero and one, because then using classic threshold technique, well, for the values below 0.5, we will consider it as zero.

We will reject the image and for the values above zero point five, we will consider it as one and we will accept the image. So that's very important to understand. And therefore the sigmoid function that not only break the linearity but also returns a value between zero and one is the optimal choice for the activation function at the level of the output of the discriminator. All right. So if you're convinced we're going to get our nn module and then dot, and then we get our sigmoid activation function, so it's an object of the sigmoid class which will represent the sigmoid activation function itself and we don't have any argument to input.

So congratulations. You are done with the architecture of the second brain you have to create for the DCGAN. So now our DCGANs have the two brains. Let's make the forward function to propagate the signal inside the second brain. We'll make it in the next tutorial. And until then, enjoy computer vision.

006 GANs - Step 6_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial and the previous tutorial, we defined the architecture of our discriminator. So now we have one step left to get our second brain. Before that, we need to make the forward function. We're going to make a new forward function, this time for the brain of the discriminator. This is going to be almost the same as the forward function we made for the generator. But there is going to be a slight difference, a slight trick not to forget to apply.

We'll see that in this tutorial. All right. So let's define a new function that we're going to call again forward. There is no danger to call it again forward. And this forward function is going to take two arguments the same as before self to refer to the object. And because we're going to use the meta module main to forward propagate the signal inside the neural network. And the second argument is going to be the input of the discriminator neural network.

So keep in mind and keep it well understood, the input of the neural network of the discriminator is an image that is going to be one of the images created by the generator. All right. So an input of three dimensions corresponding to the three channels. And let's also keep in mind that the output of the discriminator and therefore of this forward function is a discriminating number that is going to be a value between zero and one. And that will do the discrimination, according to which a number close to zero will reject the image and the number close to one will accept the image.

So let's recap. The process is actually very easy to understand for the discriminator. The discriminator takes as input an image created by the generator. And for this image, it will decide if it wants to accept it or reject it. And to make that decision, it will return the output that is a discriminating number between zero and one. And if this output is close to zero, it will reject it. And if it is close to one, it will accept it. So that's why in some way, the discriminator is discriminating the creations of the generator.

And so now we perfectly understand the name of what we're implementing, the generative adversarial networks. Well, this name is perfectly chosen because the discriminator is an adversary of the generator. It is like some kind of an adversary judge judging the creations of the generator, judging whether they should be accepted or not. All right. So now that we understand clearly, what's the input and what's the output, let's go inside the function and let's define what we want it to do.

So the first thing that we need to do is get the output. All right. The output that is returned by the main meta module of our object, which is referred to by self. So I'm taking my object self and then I'm taking the main meta module, inside, which, of course, I have to input, well, the inputs. All right. The input, image and image created by the generator. So that returns the output. And in the end, of course, we must not forget to return the output because that's exactly the role of the forward function.

Not only it propagates the signal inside the neural network, but also and mostly it returns the output that is discriminating value between zero and one. But here comes the little trick that we must not forget here. If you have guessed about it, congratulations. It's actually slightly technical. This trick has to do with the result of the convolutions. If we have a better look at the architecture of the neural network of the discriminator, we see that it's actually a sequence of convolutions.

But if you remember how a CNN works, that is a convolutional neural network composed of several convolutions. That is exactly what we have right here. Well, at the end of a CNN, we need to flatten the result of all the convolutions. That is the result of what we get after applying the last convolution. So the trick well, actually, the thing that we have to do now is exactly this flattening. We have to flatten the result of the convolutions and we need to do this so that all the elements of the output are along one same dimension.

And by the way, this dimension corresponds to the dimension of the batch size. So now the question is, how do we flatten, using PyTorch, an output that is the result of several convolutions? Well, it's actually very easy. Once you know the trick, we have to add here a dot, and then we simply need to use the view function, to which we input minus one. This means nothing else than we want to flatten the result of the convolutions. that at the end are in two dimensions into one same dimension along one same flattened vector.

All right. And that's done. We are done with the forward function. So congratulations. You have made the architecture of the second brain of the deep convolutional GANs. So that's quite a big deal. And now, since the architecture is made, we can create as many brains of discriminator as we want and we'll create one in the next tutorial. Until then, enjoy computer vision.

007 GANs - Step 7_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial and this tutorial, we're going to create the brain of our discriminator now that we have the class. But the thing is, I might break the record for the fastest tutorial in the world because actually we already have everything. There is nothing more easy to create the brain of the discriminator, because basically that's exactly the same as what we did for the brain of the generator. We simply need to choose a new name.

We're going to call it netD. Obviously, we need to create an object of the D class corresponding to the discriminator that contains the architecture of the neural network and the forward function. And then that's the same here. We're going to take our discriminator object and apply the weights_init function that will initialize the weights the proper way. And here we are done with the creation of the brain of the discriminator. So now huge. Congratulations. You created two brains.

It's now time to train them, make them smart and actually make them artists because they will actually generate some art by creating some fake images. But you're going to see that these are actually going to be some beautiful images. I mean, some images that look like something. So, again, I have to insist congratulations, because not only have you created two brains, but also you are done with the first huge step of this implementation if we want to divide this implementation into two big parts.

Well, I would say that the first big part is the creation of these two brains. And the second big part is the training of these two brains. So you're done with the first big part because you have created these two brains. And now we're going to move on to the second part to train these two brains and, of course, train them according to the process of generative adversarial networks. And let's give a quick reminder of what this process is about. This process is in two big steps.

The first step is to update the weight of the discriminator neural network, and that consists of minimizing the error calculated by the BCE loss. We will see that. And the second big part and then the second big step of this process is to update the weights of this time the generator, which again will consist of minimizing the error calculated by the BCE loss. All right, so if you accept to take the challenge to train these brains, join me for the second big part of this implementation.

And so I'll see you very soon to make our DCGANs the greatest artists of all the computer vision models. Until then, enjoy computer vision.

008 GANs - Step 8_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to the second big part of this implementation, training the brains, so we have just smashed part one, creating the brains, and now we're going to tackle part two, training the brains. So this training implementation will be broken down into two big steps. First step will be to update the weight of the neural network of the discriminator. And then the second big step will be to update the weight of the neural network of the generator. And then if we want to break down this process into some more steps, well, that's how it goes in the first big step, updating the weights of the discriminator.

We will want to train the discriminator to see to understand what's real and what's fake. So we will first train it by giving it a real image and we will set the target to one, because one means that the image is accepted and then we'll do another training by giving it this time a fake image and setting this time to target to zero, because zero means that the image is not accepted. So this first big step can be broken down into two steps. First, training the discriminator with a real image and then training the discriminator with a fake image.

And this fake image will be, of course, a fake image created by the generator. And then in the second big step of the training, that is about updating the weight of the neural network of the generator. Well, we'll take the fake image again, which will be in one step of the loop. Then we'll feed this fake image into the discriminator to get the output, which will be a value between zero and one the discriminating value. But then we will set a new target to one.

The target will be equal to one always and will compute the loss between the output of the discriminator, the value between zero and one, and this target always equal to one. Then be careful. That's the key thing to understand. We'll back propagate this error, Not back inside the discriminator, but back inside the generator? That's the key thing to understand. The error is the error between the prediction of the discriminator and the target equal to one.

But we will back propagate this error back inside the neural network of the generator. And then once we do, that we'll apply stochastic gradient descent to the weight of the neural network of the generator. All right. So we have given a teaser of what's going to happen in the second phase, training the brains. So let's tackle the second phase and let's start right now. All right. So we have to start by getting a criterion that will measure the error of prediction.

That will be a value between zero and one, because that will be the prediction of the discriminator, the discriminating number between zero and one and a ground truth that will only be zero or one zero means fake and one means real. So let's do this, that our first step, we create a criterion, object, criterion, object that will be an object of the BCELoss class. So if we go to the PyTorch documentation, we can see that the BCE loss is actually given by this formula.

And so this is a special kind of loss, perfect to train adversarial networks. BCE means binary cross entropy. So that's the loss we'll be using for our DCGANs. But we see that it is also used for autoencoders. But the most important thing is that the target should be numbers between zero and one, and that will be the case for DCGANs because the targets will either be zero when we want to train the discriminator to recognize a fake image or one when we train the discriminator to recognize a real image. So BCELoss,

and then we just need some parentheses. All right. So perfect. We have our criterion and now we need two optimizers, one optimizer for the generator and one optimizer for the discriminator. So we'll start with the optimizer of the discriminator. And this time we're not going to get it from the nn module. But if we have a look again at our libraries that we imported, well, as you can see here, we imported torch.optim, and we gave it a shortcut name, optim, to simplify. That's from which we will import our optimizer objects.

So here we go. optimizerD equals optim dot, and we'll get the Adam optimizer, which is a highly advanced optimized for stochastic gradient descent. OK, and now this time we have to input some arguments. The first arguments we need to input are the parameters of our neural network, the one of the discriminator. And to get them, we're going to take our neural network object of the discriminator that we called netD. So netD and then dot, and then we get the parameters this way with some parentheses, then we need to

specify a learning rate, and the argument for that is lr, and we'll choose the value of 0.0002. And then the third argument, we need to specify the beta parameters, and we're going to input them this way. The name of the argument is betas, and it's actually a couple of two values that we have to choose. And if we go to the PyTorch documentation again, well, we see that for this Adam optimizer, these betas are actually coefficients used for computing running averages of gradients and its square.

So we're just going to pick two values now. Again, coming from experimentation and we'll choose 0.5 and 0.999. Great, perfect. We have the optimizer of the discriminator and now let's get the optimizer of the generator. So since we're going to have the same parameters, the same learning rate and the same betas, we simply need to change the name of the optimizer. And of course, we're going to call the optimizer of the generator optimizerG, which will also be an Adam optimizer with the same parameters, except, of course, for the parameters of the neural network.

So here we just need to replace netD by netG, and perfect. Now we have the criterion attached to the BCELoss, the optimizer of the discriminator and the optimizer of the generator. And that's good news because basically we're ready to start the big loop of the training that is the loop over the different epochs. So we're going to have 25 epochs, and therefore this loop is simply going to be for epoch in range 25, and colon. And this way the epochs will go from zero to 24; we'll have 25 epochs.

You're welcome to try more epochs if you want to try to have some even better images. But I can tell you that already with 25 epochs, we'll get some great images. And also, it's important to understand is that in each of these 25 epochs, we'll go through all the images of the dataset. We'll go through all the images of the dataset 25 times. All right. So now we're directly going to start with a new for loop that if you've listened to the last sentence I've just said is going to be the loop that will go through all the images of the dataset.

Therefore, the second for loop is going to be for i, which will just be the index of the loop, and then data that will contain a mini batch of images. We will go through all the images of the dataset mini batch by mini batch. That's exactly what it means. And data will be one of these mini batches. So we're breaking the data. The whole dataset of all the images into mini batches, and data will be each of these different mini batches. And so now to get these different mini batches, we're going to use dataloader, and we're going to use the enumerate function to get these separate mini batches of the dataset.

And so inside the we have to input our data loader, which will get us the mini batches. But then we also have to specify where the index of the loop is going to start from. That is where I is going to start from and I will start from zero. So I'm just adding zero here and there we go. We are ready to start the big two steps of the training. So we'll do these big two steps in two separate tutorials. The next one will be about updating the weights of the neural network of the discriminator.

Then the next tutorial after that will be about the second big step about the updates of the weights of the neural network of the generator. And then we'll have the last final exciting tutorial to print the losses, save the real images, save the fake images and watch the final results. So be ready for all this. And until then, enjoy computer vision.

009 GANs - Step 9_en
====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial, so here we are ready for the big first step of the training that is updating the weights of the neural network of the discriminator, this big first step. We're going to tackle it in three steps. The first step is to train the discriminator with a real image of the dataset. The second step is to train the discriminator with this time a fake image generated by the generator and finally will back propagate the total error, which will be the sum of the errors of these two previous trainings.

So now I have a question for you. Why do you think we have to do a training of the discriminator with both a real image of the dataset and a fake image generated by the generator? And the answer is that simply because we want to train the discriminator to see and understand what's real and what's fake, and therefore to make the discriminator, understand that, well, we need to give him the two different ground truth. We need to give him the ground truth of what's real and the ground truth of what's fake.

So the ground truth of what's real is, of course, the real image and the ground truth of what's fake is, of course, the fake image generated by the generator. So if you understand that, well, it will be very easy. These two steps will appear very natural to you. And so now if you're ready, let's do these three steps. But before we start with the first step that is training the discriminator with the real image of the dataset to train it to understand what's real, well, we need to initialize the gradient of the discriminator with respect to the weight to zero.

And to do this, it's very simple. We take the neural network of the discriminator, which we called netD. Then we add dot, and then we use the zero_grad function, and that will automatically initialize to zero the gradients with respect to the weights. So that's done. And now we can move on to the first step that is training the discriminator with a real image of the dataset. All right. So the first thing we need to do is get the real images. Why do I say real images?

That's because we're going to get, in fact, a mini batch of real images. And that's because a neural network actually accepts as input some mini batches of single inputs, like single images. And therefore, we have to work with mini batches. But that's perfect because we already iterate through some mini batches that we got with the dataloader. So we already have these mini batches. And therefore, as you will see right now, it will be very easy to get this input mini batch of real images.

So this input mini batch, I'm going to call it real. And it's actually going to be the first element of our mini batch data. Right now, we're dealing with a specific mini batch, which is data and data is composed of two elements. The first elements are the real images themselves and the second element are the labels. But we don't really care about the labels right now. So I'm just getting the first element. And to do that, to get the first element, the technique is to add a comma here and then an underscore to specify we actually don't care about the second element and then equals data.

All right. So perfect. We have our input, but it is not yet an accepted input of a neural network. In PyTorch, neural networks only accept inputs in torch variables. And I remind you that a torch variable is a highly advanced variable that contains both a tensor and a gradient. Right now we have a tensor, because real is actually a tensor of images, but we need to wrap it into a torch variable to associate it with a gradient. And to do this, we're going to introduce a new variable.

We're going to call input, because this will be the input of the neural network. And this input is going to be an object of the variable class, which will take as argument our real input images in the mini batch. And now our input images are not only into a mini batch, but also in a torch variable. So now we're allowed to feed the neural network with this input, but before that we will get the target. And now the line of code I'm going to type is very, very important at this stage.

You're going to try to guess what the target is going to be. We're going to have two targets for the two different trainings, this training and the following training. And so try to guess what exactly these targets are going to be. So I'm going to introduce here a new target. So now, according to you, what is this target going to be? Well, since we're training the discriminator with a real image of the dataset to train him to understand what's real, what is a real image?

Well, for each of the real images of the batch, well, we need to set the target to one. Why one? That's because, remember, zero corresponds to rejection. The image is rejected by the discriminator and one corresponds to acceptance. The image is accepted by the discriminator. And therefore, we need to set the target to one because we need to specify to the discriminator that the ground truth is actually one. The ground truth is the image is real. So the image gets a one.

And that's why right now we're going to create a torch tensor that is going to have the size of the mini batch and that is going to be composed of only ones. We will have one for each of the input image of the mini batch. So there we go. Let's do this. We need to take the torch library. And then very simply, we have a great function that is called ones, and that will create this tensor of only ones. And as you might guess, what we need to input in this ones function is actually the size of the tensor.

That is how many ones do we want? And we want as many ones as there are real images in the real input mini batch. So how can we get this size of the input mini batch? Well, we just need to take our input mini batch and then add dot and then size with some parentheses. input.size contains the size of the mini batch that is contains a number of real images of the input mini batch and therefore also the number of ones the target should contain. But as you notice, I said contained.

And to get this actual number, we need to take the first index of this element input.size, which is zero. So input.size of index zero will return you the size of the mini batch. That's perfect. And now, question: are we allowed to move on to the next step? No, we're not. The reason is we have to wrap the target in a torch variable. Indeed, We're going to compute some gradients of the target as well. And therefore, we need to attach this target tensor to a gradient inside a torch

variable. So I'm going to take my variable class again and I'm going to put everything inside some parenthesis so that target becomes an object of the variable class. taking as argument this torch tensor of ones. All right. So now we have the inputs and the target. So you know what to do next. We need to get the output. So let's do this. Let's get the output. Well, to get the output, it's actually pretty fun and very simple. We'll first introduce a new variable for the output output and we are going to call our neural network of the discriminator.

So, netD, and we're going to feed this neural network with, of course, the inputs, the input, which is a torch variable of a mini batch of real images. And so inside netD here, I just need to input, well, input. All right. So through the main meta module, that forward propagates the real input images of the mini batch inside the neural network of the discriminator to get for each of these real inputs, images, the prediction of the discriminator, whether they should be accepted or not.

So I remind that for each of these real images, the output that is a prediction is a number between zero and one and a number close to zero means that the discriminator will reject the image. And a number close to one means that the discriminator will accept the image. So that's the discriminating number and it's a number between zero and one. All right, perfect. And now that we have the target full of ones and the output, well, guess what we're going to get.

Well, of course we're going to get the error, the first error coming from this first training of the discriminator with the real image, ground truth. And so this specific first error, we're going to call it errD, because we're also going to have an error for the generator. But much later, that is in the second big step of the training. And since this error corresponds to the real ground truth, well, I'm going to add here an underscore and real. All right.

errD_real. And now to get this error, well, what should I take? I should take my criterion. We have an object that will compute the error for us. It will compute the loss error between the output and the target. So that's perfect. And as you might guess, inside this criterion, we need to input first the output and second, the target. And there we go. We have our first loss error of the discriminator, the one corresponding to the training of the discriminator with the real images to train it, to understand, to recognize.

What's real, real images, perfect, so now we're ready to move on to the second step of the training of the discriminator, it is the training with this time a fake image generated by the generator. So this time we were training the discriminator to see and understand what's fake, that is to recognize fake images. So we're going to do the same process as we did here. We're going to get first the input, then the target, then the output. Then this will generate a loss which we'll call errD underscore fake, and will be done with this second step.

And then finally, we'll get the total error as the sum of these two errors, errD_real and errD_fake. And then we'll do the big back propagation of this total error back inside the neural network of the discriminator. So let's do this. Let's tackle this second training with the ground truth of the fake images. And let's start right now by getting the inputs. So it's actually not that direct, according to you. How are we going to get the input which this time should be a mini batch of fake images?

Well, if you remember what we did here when defining the architecture of the generator. Well, remember that the first inverted convolution takes as input a random vector of size 100. And that, I remind, is because the generator is like an inverted CNN. And since the CNN takes as input some images and returns a flattened vector of one dimension, well, this inverted CNN of the generator will do exactly the opposite. It will take as input a vector one dimension and will return the images.

It will return some fake images. And since we specify here that the input vector is of size 100, well, right now we are exactly going to create a vector of size 100. This will be a random vector and that will represent some noise. And then we'll feed the neural network of the generator with this random vector and it will return some fake images there. Of course, at the beginning, it will return some images that look like nothing, but already at each epoch We will update the weights so that the images look like something that is look like some real images.

But before doing that, that's actually what will be doing the second step. Before doing that, we need to train the discriminator to recognize what's fake. So let's do this. Let's make this random vector of size 100. And as we just said, we're going to call it noise. It actually represents some noise being a random input vector. So to create with PyTorch a vector of random values of a specific size. Well, it's actually very simple. We have a function for this this function.

We get it from the torch library, of course. And the name of this function is randn, rand n, and now inside this randn function, we need to input several arguments. The first one is going to be the batch size, which I remind is 64. So that's the first argument we input here. And therefore I'm going to copy this batch size, which I got from my ones function. There we go, copy and paste. So we need to input this first argument of the batch size because we're not only going to create one random vector of size 100, we're going to create, of course, a mini batch of random vectors of size 100 so that then we can get a mini batch of fake images.

So input.size corresponds to the size of the batch. And then the second argument will be, well, the number of elements we want in this vector, and that is 100 because we specified in the architecture of the generator that the input vector should be of size 100. And then we're going to add two arguments, which are going to be one and one, and that is just to give to these random vectors some fake dimensions that will correspond to a feature map that is, in fact, instead of having 100 values in the vector, it's like we will have 100 feature maps of size one by one, meaning each of the 100 feature maps will be a matrix of size one by one.

Great. So now we get our noise. So are we ready to move on to the next step? Well, no, no, we're not, because always for the same reason we have to wrap this mini batch of random vectors inside a variable. Why is that? That's because this noise here is going to be the input of the neural network of the generator and neural networks, in PyTorch only accept torch variables. So let's do that quickly. Let's get our variable class and put this torch tensor of random vectors inside the variable, so that now noise becomes an object of this Variable class containing this tensor.

All right. And now we're allowed to move on to the next step. So now, according to you, what is the next step? Well, obviously, the next step is to get what we want. That is this new ground truth we're looking for, which are the fake images and the fake images. We can now get them because we have the right inputs of the neural network of the generator. So let's get them. We're going to call them fake. But keep in mind that this will represent a mini batch of fake images.

So fake is the name of the mini batch. So fake equals then very simple. Again, we're going to take the neural network of the generator to which we're going to feed. Well, this noise mini batch containing the random vectors and therefore we'll get a mini batch of the same size containing some fake images. Awesome. So now it is important to understand that this is the new input compared to this one. This was the input containing the ground truth of the real images.

And this is a new input containing the ground, truth of the fake images. And therefore, very quickly, we will get the new output. That is, the output will get after feeding our discriminator with these new input, fake images. But before we get this output, we need to get the target. And now that's crucial to understand that this time the target is going to be a new kind of target. And so what is it going to be? Well, this time, since we're training the discriminator with some fake images, we want to train it to recognize the fake images.

We want to try to recognize what's fake. And therefore, the target should be the rejection of the images and the rejection of the images correspond to zero. Zero means that the image is rejected by the discriminator, and therefore the target should be this time a tensor full of zeros. And so what I'm going to do, I'm going to take this again because it's the same. We're going to wrap it into a torch variable. But instead of using the ones function to get a tensor full of ones, well, I'm going to replace it by guess what zeros.

We have these very practical functions, intuitive to remember, in PyTorch. This time we have the zeros function that will return a tensor full of zeros, and the number of zeros will be the size of the batch, input.size of index zero. Perfect. We have our new target. And so now let's get the output. So I'm going to introduce the variable for this output, which I'm going to call outputs again and to get my new output. Well, I'm going to take the neural network of the discriminator because we're still training the discriminator.

And I'm going to feed this neural network with, of course, the fake images. And then for each of the fake images of the fake mini batch, well, we will get a prediction, which is the discriminating number between zero and one. And again, if it is close to zero, discriminator will reject the image. And if it is close to one, it will accept it. All right, perfect. But we can do something actually better here. We can save up some memory. Remember that fake is a torch variable, because the output of a PyTorch neural network is also a torch variable, and therefore it contains not only the tensor of the predictions, the discriminating numbers between zero and one, but also the gradients.

But actually, we're not going to use this gradient after back propagating the error back inside the neural network and when applying stochastic gradient descent. So what we can do now is actually detach the gradient of this fake torch variable; that will save up some memory and that will speed up the computations. And trust me, we want to do this because the training is going to take quite a while. So we want. To save up as much memory as possible and get the fastest computations as possible, so we're going to detach the gradient here of this torch variable.

And to do this, we add a dot here, and then detach and then some parenthesis. We absolutely don't care of the gradient of the output with respect to the weight of the generator. It will not be part of the computations and stochastic gradient descent. All right. So now we have the target. We have the output. So guess what we're ready to have we are ready to have the new error corresponding to the training of the discriminator with the fake images. So let's do this.

And actually, it's very simple. We just need to copy this line because it's almost going to be the same. We will just need to change the name of this new error. So this new error corresponds to the training of the discriminator with the fake image. So instead of calling it errD_real we will call it errD_fake. And there we go. And then that's the same because we have the same variable names for the outputs and the target. Wonderful. And so now congratulations.

You are done with the two trainings that we had to do with the discriminator. We trained the discriminator to recognize real images and fake images. So two steps done one more to go, and we'll do the last one about back propagating the total error back into the neural network of the discriminator in the next tutorial. Until then, enjoy computer vision.

010 GANs - Step 10_en
=====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial in the previous tutorial, we tackled the first two steps of the training of the discriminator. We trained it on real images and then on fake images. And so now it's almost over. We are ready for the third step, which is to get the total error as the sum of the two, errD_real and errD_fake. So we'll get this sum that will get us the total error and then will back propagate this total error back into the neural network of the discriminator to then update the weights through stochastic gradient descent according to how much they're responsible for the error.

So very easy. Now, let's start by getting the total error. We're going to call it errD. It's the total error of the discriminator. So errD equals, well, errD_real, which I'm copying and pasting, plus errD_fake again, which I'm copying and pasting. And there we go. We have the total error. So now let's back propagate it back into the neural network of the discriminator. And to do this, thanks to PyTorch, it's really simple. We just need to take the error, the total error, errD, and then dot, and then we use the backward function to back propagate it.

Perfect. And now one final step of this first big step of the training. We need to apply stochastic gradient descent to the weight. And to do this, guess which we're going to take right now? We're going to take the optimizer of the discriminator. And so I'm copying this. I'm pasting it here and there we go, almost over. We just need to add a dot and apply the step function. The step function applies the optimizer on the neural network of the discriminator to the weight of the discriminator according to how much they're responsible for the total loss error, which is the sum of the real error and the fake error.

And so now. Well done. Good job. You're ready to move on to the second step of the training and we'll take care of that in the next tutorial. Until then, enjoy computer vision.

011 GANs - Step 11_en
=====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to this new tutorial. All right, so in the previous tutorial, we took care of the first step, to update the weights of the neural network of the discriminator. And now we're going to tackle the second step, updating the weights of the neural network of, this time, the generator. So it's going to be easier than the first big step. We broke down the error between the real error and a fake error to compute the total error. This time, there will only be one error, the error between the prediction of the discriminator, whether or not the image generated by the generator should be accepted, yes or no, and the target, which will be equal to one.

Why will this be equal to one? That's because this time we want the generator to have some weights that allow his brain to produce some images that look like real images. And therefore, we want to push the prediction close to a target of one. This time we are training the brain of the generator to be able to generate some images that look like real images. So that's another key point to understand. The target will be equal to one, even if this time the image that will be the input of the discriminator will be the fake image of the generator.

All right. So let's do this. It's going to be faster than previously. We're going to start by initializing the gradient of the generator with respect to the weights to zero. And let's do that efficiently. We simply need to take that line of code again, because that's the same thing we did for the gradient of the discriminator. So I am pasting in here and then replacing the D by, of course, G. We want to initialize the weight of the gradient of the generator this time, then next step.

Well, the next step would naturally be to get the input. But the thing is we already have the input. You know, the input is going to be this fake image or should I say this mini batch of fake images. There are going to be, again, the input of the discriminator. So we already have the input. We already have the fake images of the mini batch and therefore we're directly going to get the targets. And so this time, according to you, what is the target going to be?

Is it going to be a mini batch of zeros or of ones? Well, as I explained in the beginning of the tutorial, this time we want to push the predictions to one because we want discriminator to accept that the fake images are real images. So the targets for all the input, fake images of the mini batch should be all ones. And therefore, I'm taking this line of code, copying it and pasting it right here to get my targets of ones. Great. My target is already wrapped into a torch variable.

Perfect. I'm allowed to move on to the next step. So now what is the next step? Well, the next step is to get the output, the output of the discriminator when the input is our fake images. Therefore, I'm getting a new variable output and I'm taking my neural network of the discriminator. So netD, and I'm feeding this neural network of the discriminator with the mini batch of fake input images. And so for each of these fake images, I'm going to get the discrimination that is, I'm going to get the discriminating number between zero and one.

If this number is close to zero, the image will be rejected. And if this number is close to one, the image will be accepted. Now, something important. Remember that in the previous output we detached the gradient fake. This time we're not going to do it. Why is that? Because we want to keep the gradient of fake. We want to keep the gradient of fake because we're going to update the weight of the neural network and the generator. And to update this weight, we will actually need the gradient of fake.

So that's why it's important here not to detach it. All right. Next step, now that we have the output and the target, well, we ready to get the error of prediction. But this time this error of prediction is going to be the error related to the generator because we will back propagate this error back into the new network of the generator as opposed to before where we back propagated the total error back in to the discriminator. So that's important now to understand that this error is related to the generator.

And therefore, I'm going to call it errG. errG, then I'm going to get it from my criterion, That is going to compute the error between the output and the target, the output, which is the output of the discriminator when the input is the fake image and the target, which is the tensor full of ones. All right. So now that we have the error, we can back propagate it in the neural network of the generator. So I'm taking this error errG, then dot, and I'm applying the backward function, which, keep in mind, so far only computes the gradients, but then we are going to use the optimizer of the generator to make sure that this time it's going to be the weight, the generator that will be updated.

Therefore, I'm exactly going to take the optimizer of the generator, optimizerG, to update the weight of the neural network of the generator. And here we go. The second step is done. So congratulations. Now, basically, the difficult part of the training is done. Now it's time for fun. We're going to print the losses inside the loop. So we're going to stay in the loop. Then we're going to save the real images and also, of course, the fake images. And then eventually after the training, the fake images and the real image will appear in this results folder that will contain the final results.

So let's do all this fun stuff in the last tutorial of this module. I'm super excited to show you the results. It's going to be something it's going to be pure computer vision creation. So prepare yourself a good coffee or good tea. Sit comfortably in your chair and get ready for the final results. Until then, enjoy computer vision.

012 GANs - Step 12_en
=====================

Run the following code:

```
uv run python "71.Udemy-Deep-Learning-and-Computer-Vision-A-Z™-OpenCV,-SSD-&-GANs/Resources/Computer_Vision_A_Z_Template_Folder/Module 3 - GANs/Module 3 - GANs/dcgan_nocomment.py"
```

Hello and welcome to the final episode of this module, the episode we will get to see the final results. Not only we're going to see the training of our DCGANs, but also we're going to see what they're capable of in terms of art. We're going to see the generated images of our DCGANs in this folder, Results here that so far is empty. As you can see, this folder is empty. It's going to be populated with all the fake images of our DCGANs. We're going to check if it looks like something.

So if you're ready, we'll start by printing some interesting information that we would like to see during the training. And that is, for example, the epoch, how many epochs out of 25. And also it would be nice to see the steps reached, because there are actually a lot of steps in the dataloader mini batches. So let's print all this. And mostly what we need to do also is to save the images in this results folder. And then after all, this will be good to start the show.

So let's do this. Let's quickly do those print. So I'm going to put in quotes. Well, first, the epochs, in square brackets, so I'm going to add a percent D out of percent D because, you know, this first percentage will correspond to the epoch. The second percent d will correspond to 25. So, you know, we'll see like the epoch reached out of 25., then we're going to do something similar for the steps. So I'm adding another pair of square brackets, percent D out of percent D So this time percent D here will correspond to the step I and percent d will correspond to the number of elements in the dataloader, that is len(dataloader).

All right. And then after this that is for each step of each epoch we will print the loss of the discriminator, which will be here. Since it's a float, we're going to add some percent .4f to have a float with four decimals, then we're going to add the same for the loss of the generator. So I just need to replace D here by G. There we go. Almost over now. We need to get out of the quotes add some percent, and then in some parentheses we input the names of the variables that correspond to these values here, the percent d's and the percent .4f's.

All right. So the first value, corresponding to this first percent d is epoch. So here we have to input first epoch; then the second percentage here corresponds to twenty five, so we input twenty five, then the third percentage here corresponds to the step I so that's exactly I then the fourth percentage here corresponds to the number of mini batches, that is len(dataloader). So here I'm adding len(dataloader), and then finally we have to input the variable names for our two losses corresponding to .4f and .4f.

So the first one is the loss of the discriminator and [unclear] and the variable for that is of course errD. But then to get the value itself, we need to take the data attribute and then in some brackets we add zero. That will get us exactly what we want. That is the value of the error of the discriminator. Perfect. Almost done. We need to do the same for the generator. So comma, the same, and we replace D by G. Perfect. I think our print is ready.

Great. Now as you can see, I would like to save the real images and the generated images of the mini batch every 100 steps. So now as we're going to do is to make an if condition that will save the images every 100 steps. And the trick to do that is to do an if condition, and then i percent 100 equal equal zero. That's the rest of the division of i by 100. So if the rest of the division of i over 100 is zero, that means that i is divisible by 100. And so this way we get the step every 100 steps.

All right. Every 100 steps. What do we do? Well, first we're going to save the real images. So to do this, I'm going to take vutils, which is the shortcut name we gave to torchvision.utils, that allows us to save some images with torchvision, an advanced library of torch for computer vision. So vutils, and then we're going to use the save underscore image function to save the different images, that is the real images on which our model was trained and then the fake images.

So we're going to start with the real images. And therefore what we have to input here is our batch of real images that we called real. That's the first argument. And then for the second argument, we need to specify in quotes the name of the path leading to the location where we want to save the real images. And this path is going to be percent s, which is a string that will refer to the root, then results, because the results folder here is a subfolder of our repo, the root folder.

So percent s, then slash, and then after the slash we need to give the name to the PNG file that will contain these real images, and we're going to call them real underscore samples dot png. All right, and then some percent, and in some double quotes we need to specify the string attached to this percent s, and that is that slash results because the name of the folder where we want to save the images is our results folder. And this dot here corresponds to the root that is this working directory folder.

All right. And then we can add a third argument, which is just to normalize. And this argument is normalize, and we have to set it equal to True. Perfect. So we saved our batch of real images contained in real here. And now we're going to do the same for the fake images. So we're going to get these fake images by calling our netG network again, to which we feed the noise random vector. So we're just doing it again to get the fake images and now we can save them.

So I'm just going to copy this line. Pasted right below and now I just need to replace a few things first. This time we're not saving the real images, but fake.data. That's what contains the fake images. Then here we keep percent s for the name of the path leading to the folder where we save our images, but then we're not going to call them this time real samples, but fake underscore samples underscore epoch underscore. And here I'm going to put the number of the epoch when the fake images are saved.

And to do this, I'm going to specify here a number with three digits, so percent 03d, and then dot png. All right. And then since I added a new variable here with the percent 03d, then besides the path of the results in double quotes, I need to add the variable corresponding to 03d. And according to you, what is it? Well, that's, of course, the epoch so that we we'll get the fake images and we'll know from which epoch they are coming. All right. We will know in which epoch they were produced by the generator.

Perfect. And then I'm keeping normalize equals True. All right. And now we're ready to watch the final result. And so if you're ready now, it's time for the show. And there we go. I just executed I selected all the codes and pressed command or control plus enter and there we go. We have started the training. So as you can see, this is the first epoch and the first steps, with zero one, two, three, four. And for each of the steps in each epoch, we get indeed the loss of the discriminator and the loss of the generator.

So now it's going to take a while. It's actually going to take several hours on my computer. I'm going to let my computer do all this work for me. We're not going to watch the whole training. And at the end of the training, I'll see you back and we will see the fake images generated by our DCGANs and we'll see if it looks like something. So let's let this run and I'll see you at the end of the training. All right. The training is over. It actually took more time than I thought when I woke up after a long night of sleep.

Well, it was still not over, so I guess it took more than eight hours. And my computer, indeed, I don't sleep anymore. Three hours per day. I notice it was bad for life expectancy. And I still want to be able to make some courses for your children and grandchildren. But as long as we have the final results, that's all good. So I'm going to show them to you now and we'll see if we can call our deep convolutional GANs a great artist. All right. So before I show you the first fake samples, I would like to show you the real samples just to see on which images, real images, our

computer vision model learns to generate some fake images. So these are the images. All good. Now let's see what it was capable of creating. All right. So let's start with the first fake samples. Nothing special here. We cannot call it art at all. But then what about the second one? The second one is already better. The second one looks more like something. But still, it still looked like some kind of smoke, except for this one. Maybe that looks like a mountain, but I think we will get better than that.

Then samples number two, so the numbers here correspond to the epoch, so that was epoch zero, epoch one, two, three, until epoch 24, 25 epochs in total. And this one, this one is actually pretty good. We start to see something here. We still need a bit of imagination to figure out what's inside the image here. I assume, for example, to see some kind of a duck on a on the sea or the ocean. I don't know if you see the same thing. Well, maybe my imagination is playing me some tricks, but I can start to see something here.

Let's look at the third fake samples. So the fake images of the third epoch. All right. Definitely better here. Here we can see a human. I guess it's a human here. I think I see a squirrel. I don't know if you agree. OK, much better. Let's look at the other ones. Much better here as well. All right. Let's look at number six. Much better here. We can see it's better and better each time. I don't know if you agree, but to me, the fake images really start to look like some real images.

Even if it's not perfectly sharp, it's still a little bit blur. But still, we can see some objects here. All right. Let's look at the number 10, for example, to see if it's already much better. Yes, it looks pretty good. Let's have a look at number 15. Still very good, so perhaps you didn't need that many epochs. Perhaps you could try to do the training with five or up to 10 epochs, but definitely after a certain number of epochs we see some great results. And here it's even more visible than before, even more clear.

And these are pretty cool images. We can see some nice colors now. So I would dare calling this model an artist, maybe not Picasso, but definitely a better artist than me. So that's pretty cool. And that's actually the end of this module. Congratulations for having implemented the deep convolutional GANs. That was definitely not kid stuff. You coded almost 150 lines of code. So well done. Awesome job. You not only implemented the deep convolutional GANs, but also you smashed the three modules of this course where keep in mind, you implemented some cutting edge models.

I remind you, SSD is the state of the art model in object detection. It beats Faster R-CNN and YOLO, so at the time I'm speaking and I hope this course will last. But at the time I'm speaking, you did implement a state of the art model and computer vision and deep learning. So really, really, really, you can be proud of yourself, keep up that great work and great passion for the coming courses and some more modules. This adventure is definitely not over.

We will learn so much more. We are dedicated instructors, really happy to share our knowledge. So there will be more. And until then, enjoy machine learning, enjoy deep learning, enjoy AI, and mostly enjoy computer vision.

013 Special Thanks to Alexis Jacq_en
====================================

Hello and welcome to this new lecture in this quick tutorial, I would like to introduce you to a great member of the team, Alexis Jacq. The reason I want to introduce you to him is that he is not only a great contributor of the PyTorch community, but he's also a great contributor of this course; he's actually the one behind the virtual platform. And we gave him the responsibility to prepare the right models for you. So not only I'm happy to introduce you to him, but also I would like to thank him so much for making this course such a great course and besides, to bring so much improvement to this course thanks to the virtual platform.

So, Alexis, thank you so much. And now I would like to take advantage of this opportunity to show you his passion and his work so you can find Alexis actually on two websites. First, his own website, which you can find at https colon slash slash alexis dash jacq dot github dot io; that's his website. You can find a little bit of his passion, his research, also his publications. And in his research you'll see that he is actually a PhD student at EPFL, one of the best universities in the world.

He's actually doing a PhD in robotics about human robot interactions. So you can be convinced of his talent and his high skills in the machine learning and robotics world. And funny note, actually, before doing his PhD, he was actually doing the same master's research as me. And before that we actually did the same Bachelor of Mathematics. So there we go, a very similar background as mine. Then you can see some of his publications and then you can also see his GitHub page, where you will see that he is actually a very active member of the PyTorch community.

You can see actually some PyTorch tutorials he did for neural style transfer. It's actually the official PyTorch tutorial for style transfer. You can check that on the page. This page, you can find it at https colon slash slash github dot com slash alexis hyphen jacq. I highly recommend that you have a look. He's a great programmer, great machine learning scientist and also a great pedagogue. So Kirill and I were super happy to work with him. Thank you so much.

Again, check his pages and we'll see him soon, very probably for a new course.

014 THANK YOU bonus video_en
============================

Welcome back to this course, super excited, super pumped to have you back on board. Today, we're in Tasmania. This is Cradle Mountain; that over there, my friends, is Crater Lake. And what is this tutorial about? Well, this tutorial is all about you, because I wanted to say a huge congratulations on completing this course. I know it wasn't easy. It was possibly a very difficult journey. But you've gone through these complex tutorials. You've made the complex simple.

You got to the end and you learned all these things from this course. And I'm sure you learned a lot. And I really, truly hope that you enjoyed the journey along the way. So what are we going to do in this tutorial? We're going to throw in quite a few compilations from Tasmania. So if you've never been to this part of Australia, the island at the bottom of Australia, then you'll get a feel for what it's like here because it's beautiful. So just sit back, relax and enjoy Tasmania.

And one final thing I did want to ask you before you leave this tutorial and you leave this course, is that if you did enjoy this course, if you think that this is a five star course, then please rate it appropriately. We would love to see your rating and review and hear your feedback. But most importantly, that will help other people from around the world understand what the quality of this course is like and so that they can come and learn all these things from here as well.

And I really hope that you can help us out with that. And on that note, let's get started and [unclear]

## 10 - Annex 1 Artificial Neural Networks

001 What is Deep Learning_en
============================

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

Alison should know what is Internet anyway, Internet is that massive computer network, the one that's becoming really big now? What do you mean? That's how does. What do you write to it? Like mail. Now, a lot of people use it and communicate. I guess they can communicate with NBC writers and producers. Alison, can you explain what Internet is? How amazing is that just over 20 years ago, people didn't even know what the Internet was, and today we can't even imagine our lives without it.

Welcome to the Deep Learning A to Z course. My name is Kirill Eremenko, and along with co-instructor Hadelin de Ponteves, We're super excited to have you on board. And today we're going to give you a quick overview of what deep learning is and why it's picking up right now. So let's get started. Why did we have a look at that clip? And what is this photo over here? Well, that clip was from 1994. This is a photo of a computer from 1980. And the reason why are we kind of delving into history a little bit is because neural networks, along with deep learning, have been around for quite some time and they've only started picking up now and impacting the world right now.

But if you look back at the 80s, you'll see that even though they were invented in the 60s and 70s, they really caught on, or became a trend, in the 80s. So people started talking about them a lot. There was a lot of research in that area and everybody thought that deep learning or neural networks were this new thing that is going to impact the world, is going to change everything, is going to solve all the world problems. And then it kind of slowly died off over the next decade.

And so what happened? Why did why did the neural networks not survive and not change the world? Is the reason for that that they were just not good enough, that they're not that good at predicting things and not that good at modeling and basically just not a good invention. Or is there another reason? Well, actually, there is another reason. And the reason is in front of us, it's the fact that technology back then was not up to the right standard to facilitate neural networks in order for neural networks and deep learning to work properly.

You need two things. You need data and you need a lot of data and you need processing power. You need strong computers to process that data and facilitate the neural networks. So let's have a look at how. Data or storage of data has evolved over the years, and then we'll look at how technology has evolved. So here we've got three years, 1956, 1980, 2017. How did storage look back in 1956? Well, there is a hard drive and that hard drive is only a five megabyte hard drive.

That's five megabytes right there on the forklift, the size of a small room. That's a hard drive being transported to another location on a plane. And that is what storage looked like in the in 1956. You had to pay a company, had to pay two and a half thousand dollars of those days dollars to rent that hard drive to rent it, not buy it to rent it for one month. In 1980, the situation improved a little bit. So here we've got a 10 megabyte hard drive for three and a half thousand dollars is still very expensive and only 10 megabytes.

So that's like one photo these days. And today in twenty seventeen, we've got a 256 gigabyte SD card for one hundred and fifty dollars, which can fit on your finger. And if you're watching this video a year later or like in twenty nineteen or twenty twenty five, you probably laughing to yourself because by then you have even stronger storage capacity. But nevertheless the point stands. So if we compare these across the board without even taking price and size into consideration, just the capacity of whatever was trending at the time.

So from 1956 to 1980, capacity increased about double and then it increased about twenty five thousand six hundred times. And the you know, the length of the period is not that different from 1956 to 1980, 24 years from 1980 to 2017, 37 years. So not that much of an increase in time, but a huge jump in technological progress. And that stands to show that this is not a linear trend. This is an exponential growth in technology. And if we add to take into account price and size, it'll be in the millions of increase.

And here we actually have a chart on a logarithmic scale. So if we plot the hard drive cost per gigabyte, you'll see that looks something like this. We're very quickly approaching zero right now. You can get storage on Dropbox and Google Drive, which doesn't cost you anything, cloud storage. And that's going to continue. And in fact, over the years, this is going to go even further. Right now, scientists are really looking into using DNA for storage. And right now it's quite expensive.

It costs several thousand dollars to synthesize two megabytes of data and then another two thousand dollars to read it. But that kind of reminds you of this whole situation of the hard drive and the plane. You know that this is going to be mitigated very, very quickly with this exponential curve 10 years from now, 20 years from now, everybody is going to be using DNA storage if we go down this direction. And here are some stats around that so you can explore it further, maybe pause the video,

If you want to read a bit more about this, this is from Nature Dotcom. And basically you can store all of the world's data in just one kilo, one kilogram of DNA storage, or you can store about one billion terabytes of data in one gram of DNA storage. So that's just something to to show how quickly we're progressing and that this is why deep learning is picking up now that we are finally at the stage where we have enough data to train super cool, super sophisticated models.

Back then, in the 80s, when it was first initially invented, it was just wasn't the case. And the second thing we talked about is processing capacity. So here we've got an exponential curve. Again, on a log scale. It's not ideally portrayed here, but on the right because it's a log scale and this is how computers have been evolving. So, again, feel free to pause the slide. This is called Moore's Law. You've probably heard of it, how quickly the processing capacity of computers has been evolving.

Right now, we're somewhere over here where an average computer you can buy for a thousand bucks thinks at the speed of the brain of a rat, and by 2025 it will be the speed of a human, 2023. And then by 2050 or 2045, it'll surpass all of the humans combined. So basically we're entering the era of computers that are extremely powerful, that can process things way faster then than we than we can imagine. And that is what is facilitating deep learning.

So all of this brings us to the question, what is deep learning? What what is this whole neural network situation? What what is going on? What are we even talking about here? And you've probably seen a picture of something like this, so let's dive into it. What is deep learning? This gentleman over here, Geoffrey Hinton, is known as the godfather of deep learning. And he did research on deep learning in the 80s, and he's done lots and lots of work, lots of research papers he's published in deep learning. right now.

He works at Google. So a lot of the things that were going to be talking about actually come from Geoffrey Hinton. And you can see a lot. He's got quite a few YouTube videos. He explains things really well. So highly recommend checking them out. And so the idea behind deep learning is to look at the human brain. And this is going to be quite a bit of neuroscience coming up and in these tutorials. And what we're trying to do here is to mimic how the human brain operates.

And, you know, we don't know that much. You don't know everything about the human brain, but the little that we know, we want to mimic it and recreate it. And why is that? Well, because the human brain seems to be one of the most powerful tools on this planet for learning, for learning, adapting skills and then applying them. And if computers could copy that, then we could just leverage what natural selection has already decided for us. All of those kind of algorithms that it has decided are the best ways to go to leverage that.

Why reinvent the bicycle? Right. So let's see how this works here. We've got some neurons. So these neurons which have been smeared onto glass and then have been looked at under a microscope with some coloring. And this is you can see what they look like. So they have like a body, they have these branches and they have like tails and so on. So you can see that they have like a nucleus inside in the middle. And that's that's basically what a neuron looks like in the human brain.

There's approximately 100 billion neurons altogether. So these are individual neurons. These are actually motor neurons because they're bigger, they're easier to see. But nevertheless, there's a 100 billion neurons in the human brain and each neuron is connected to about a thousand of its neighbors. So to give you a picture, this is what it looks like. This is an actual section of the human brain. And this is the cerebellum, which is this part of your brain at the back.

It is responsible for motor skills, and for, you know, keeping balance and some language capabilities and stuff like that. So this is just to show how vast how many neurons there are, like billions and billions and billions of neurons, all connected. We're not talking about five or five hundred or a thousand or a million. This is billions of neurons in there. And yeah. So that's that's what we're going to be trying to recreate. So how do we recreate this in a computer?

Well, we create an artificial structure called an artificial neural net where we have nodes or neurons and we're going to have some neurons for input values. So these are values that you that you know about a certain situation. So, for instance, you're modeling something. You want to predict something. You always going to have some input, something to start your predictions off. And then that's called the input layer. Then you have the output. So that's value that you want to predict, whether it's a price, whether it's is somebody's going to leave the bank or stay in the bank.

Is is this a fraudulent transaction? It's a real transaction and so on. So that's going to be the output layer. And in between, we're going to have a hidden layer. So as you could see in your brain, you have so many neurons. So some information is coming in through your eyes, ears, nose. So you basically your senses and then it's it's not just going right away to the output where you have the result is going through all of these billions and billions and billions of neurons before you get to the output.

And this is the whole concept behind it that we're going to model the brain. So we need these hidden layers that are there before the output. So the input layer neurons are connected to a hidden layer, and the hidden layer neurons are connected to the output value. And so this is this is pretty cool. But what is this all about? Where is the deep learning? Why is it called deep learning? There's nothing deep in here. Well, this is kind of like an option which one might call shallow learning.

There isn't much indeed going on. But why is it called deep learning? Well, because then we take this to the next level. We separate it even further. And we have not just one hidden layer. We have lots and lots and lots of hidden layers. And then we connect everything, just like in the human brain, connect everything, interconnected everything. And that's how the input values are processed through all these hidden layers, just like in the human brain. Then we have an output value and now we're talking deep learning.

So that's what deep learning is all about on a very abstract level. In the further tutorials, we're going to dissect and dive deep into deep learning. And by the end of it, you will know what deep learning is all about and you will know how to apply it in your projects. Super excited about this kind of. Wait to get started, and I look forward to seeing you in the next tutorial. Until then, enjoy deep learning.

002 Plan of Attack_en
=====================

![313.png](./images/313.png)
![314.png](./images/314.png)

Hello and welcome to the intuition tutorials for the artificial neural networks, part of the course, super excited to get these things started. And today we're going to find out how we're going to tackle this section. So in this section, we will learn the following things. First of all, we'll talk about the neurons. So there'll be a little bit of neuroscience and we'll find out a bit about how the human brain works and why we're trying to replicate that.

And we'll also see what the main building block of a neural network of the neuron looks like. Then in the next tutorial, we'll talk about the activation function and we'll look at a couple of examples of activation functions that you could use in your neural networks. And we'll find out which ones of which one of them is the most commonly used one in neural networks and in which layers you would rather use, which functions. Then we'll talk about how neural networks work.

So in contrast to what you would expect and what it was probably conveyed in other courses and tutorials, we're not going to go into the learning. We're actually going to go into the working of the neural networks first, because that's way by seeing a neural network in action that will allow us to understand what we're aiming towards, what our goal is. So here we'll look at an example of a neural network. We're going to look at a a very simplified, a very simplified hypothetical example of a neural network working to predict housing prices are basically real estate prices.

And by looking at that example, will understand better exactly what we're aiming towards and what we want to achieve in the end. And then we will move on to understanding how neural networks learn, because that way will be more prepared for what's coming. Then we'll talk about gradient descent. This is also part of neural networks learning and we'll understand how that algorithm is better than just the brute force method that you might be intending or willing to take as a first resort, the first method that comes to mind.

So we'll find out what the advantages of gradient descent are. And then we'll talk about stochastic gradient descent. It's a it's a continuation of the gradient descent tutorial, but it's an even better and even stronger method. And we'll find out exactly how it works. And finally, we'll wrap things up by mentioning the important things about back propagation and summarizing everything in a step by step set of instructions for running your artificial neural networks.

I hope this all sounds very exciting to you because I am very excited myself and I can't wait to get started. I look forward to seeing you on the first tutorial and until then, enjoy deep learning.

003 The Neuron_en
=================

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

Hello and welcome back to the course on Deep Learning today, we're talking about the neuron, which is the basic building block of artificial neural networks. So let's get started. Previously, we saw an image which looked like this, and these are actual real life neurons which have been smeared onto glass and colored a little bit, and they are observed through a microscope. So this is what they look like. As you can see, quite an interesting structure body and then lots of different tails, kind of branches coming out of them.

And this is very interesting. But the question is, how can we recreate that in a machine? Because we really need to recreate that machine, since the whole purpose of deep learning is to mimic how the human brain works in the hope that by doing so, we're going to create something amazing. We're going to create an amazing infrastructure for machines to be able to learn. And why do we hope for that as well? Because the human brain is, well, just happens to be one of the most powerful learning, learning tools in on the planet or like learning mechanisms on the planet.

And we just hope that if we recreate that will have something as awesome as that. So our challenge right now, our very first step to creating artificial neural networks is to recreate a neuron. So how do we do that? Well, first of all, let's have a closer look at what it actually is. This image was first created by Spanish neuroscientist Santiago Ramón y Cajal in 1899. And what he did was he dyed neurons in actual brain tissue and look at them under a microscope.

And while he was looking at them, he actually drew what he saw. And this is what he saw. He saw two neurons or two large neurons over there at the top, which had all of these branches coming out of them towards their top parts. And then each one had this a rod or like thread coming out towards the bottom, very long one. And yeah, so that's what he saw. And now, you know, technology has advanced quite a lot and we have seen neurons much closer in more detail.

And now we can actually draw what it looks like diagrammatically. So let's have a look at that. Here's a neuron. This is what it looks like, very similar to what Santiago Ramon drew over here and here and this neuron. What we can see is that it's got a body. Well, that's the main part of the neuron. And then he's got some branches at the top, which are called dendrites. And it's also got an axon, which is that long tail of the neuron. And so what are these dendrites and axons for?

Well, the key point to understand here is that neurons by themselves are pretty much useless. It's like is like an ant, right? An ant on its own can't do much like five ants together. Maybe they can pick something up. But again, they they don't they can't build an anthill or they can't establish a colony. They can't work together as a as a huge organism. But at the same time, when you have lots and lots of ants, like you have a million ants, they can build a whole colony, they can build an anthill.

Same thing with neurons by itself. It's not that strong. But when you have a lot of neurons together, they work together to do magic. And how do they work together? That's the question. Well, that's what the dendrites and axons for. So the dendrites are kind of the receivers of the signal for the neuron. And axon is the transmitter of the signal for the neuron. And here's an image of how it all works conceptually. So at the top, you've got a neuron and you can see that it's dendrites are connected to axons of other neurons that are like even further away above it.

And then the signal from this neuron travels down its axon and connects or passes onto the dendrites of the next neuron. And that's how they're connected. And in that small image over there, you can see that the axon doesn't actually touch the dendrites. A lot of machine learning or like a few machine learning scientists are very adamant about the fact that it doesn't touch it like it doesn't. It has been proven that there is no physical connection there.

But the point that we're interested in is that that connection between them, that the whole concept of the signal being passed, that's called the synapse. You can see over there in that little image, that figure bracket is a synapse, and that's the term we're going to be using. So instead of calling our artificial neurons the lines that we're going to have or the connectors for artificial neurons, we're not going to call them axons or dendrites because then the question is, whose connection is this?

Is that neurons or is this neurons we're just going to call them synapses. And that's kind of just answers all questions right away. That's just basically where the signal pass doesn't matter who that element belongs to. That's just a representation of the signal being passed. And we'll see that just now. So basically, that's how a neuron works. And yeah. So let's move on to how are we going to represent. Neurons are hoping to create neurons in machines, so we're moving away now, we're moving away from neuroscience and moving into technology.

And here we go. So here is our neuron, also sometimes called the node. The neuron gets some input signals and it has an output signal. So dendrites and axons remember. But again, we're going to call these synapses, and then the these input signals. We're going to represent them as other neurons as well. So in this specific case, you can see that this neuron, this green neuron is getting signals from yellow neurons. And in this course, we're going to try and stick to a certain color coding regime where yellow means an input layer.

So basically, all of the neurons that are on the outer layer or in the first front of where are the signals coming in? And by signal, it might be like a bit of an over overkill to call this a signal. It's just basically input value. So so you know how even like in a simple linear regression, you have input values and then you have a predicted value. Same thing here. So you have input values and there they are, the yellow ones. And then on the right, we you'll see just now it'll be red.

It'll be the output value. The thing that I wanted to point out here is that in this specific example, we're looking at a neuron which is getting its signals from the input layer neurons. So there are also neurons, but their input, their neurons, sometimes you'll have neurons which get their signal from other hidden layer neurons. So from other green neurons. And the concept is going to be exactly the same. Just in this case, we for simplicity's sake, we're portraying this example.

And in terms of the input layer, the way to think about it is in the in the analogy of the human brain, the input layer is your senses. Right? So whatever you can see hear, feel, touch or smell. And of course, it's like there's there's a lot of things you can see. There's a lot of information coming in. But those are your that's what your brain is limited to, is pretty much a like is pretty much lives in a box made out of bones. And it's only just it's a mind blowing concept to think about that your brain is just locked in a black box and the only thing like it can't see, you can't hear.

The only thing is getting is electrical impulses coming from these organs that you have, which are called your ears and those eyes, you know, your sense of touch and whatever, and you and your and your taste. Right. So it's just getting signals. But it basically lives in this dark black box and it's making making sense of the world through your senses. It's it's phenomenal. And so, yeah. So you have these inputs that are coming in in terms of human brain.

Those are your five senses. And in terms of machine learning or deep learning, that is basically your input values. So your independent variables. And we'll get that in a second. So your input values, they the signal is passed through synapses to the neuron and then your neuron has an output value that it passes it further on down the chain. In this specific case, in terms of color coding, again, yellow means input layer. So we're kind of simplifying everything here.

We're saying we're only going to have like the input layer and then we're going to have one hidden layer with the green, which is the hidden layer, and then we're going to have the output there right away. So just so that we can get used to these colors for now. And so there we go. That's the basic structure. So now let's look in a bit more detail at these different elements that we have. So we've got the input layer. And what do we have here? Well, we have these inputs, which are, in fact, independent variable one, independent variable two, independent variable m.

And the important thing to remember here is that these independent variables are all for one single observation. So think of it as just one row in your database, one observation. You just take all of the independent variables. You know, maybe it's the age of the person there, the amount of money in the bank account, and then how how do they drive or walk to work? What method of transportation do they use? So but that's all descriptors of one specific person that you are, either your training, your model on or you're performing some prediction on.

And the other thing you need to know about these variables is that you need to standardize them. So you need to either standardize them, which means make sure that they have a mean of zero and variance one. Or you can also sometimes and Hadelin will point out these situations in a bit more detail, perhaps in the practical tutorials. You might come across these. Sometimes you might want to not standardize, you might want to normalize them, meaning that instead of making sure the mean is zero and variance is one, you just take, you know, to subtract the minimum value and then you divide by the maximum minus, minimum sum by the range of your values.

And therefore, you get values between zero and one. And it depends on the scenario. You might want to do one or the other. But basically you want all of these variables to be quite similar in the in about the same. A range of values and why why is that? Well, all of these values are going to go into a neural network where, as we'll see just now, they'll be added up and multiplied by weights, added up, and so on. And just going to be is going to be easier for the neural network to process them if they're all about the same.

And and, in fact, you know, that's that's just how it is going to be able to work properly. And if you want to read more about standardization, normalization and other things that you can do if you and what variables are a good additional reading paper is called Efficient BackProp, by Yann LeCun, 1998. Link's over there. So Yann LeCun. We're actually going to talk more about this phenomenal person in the space of deep learning. In the part of the course, we were talking about convolutional neural networks.

And you'll you'll see that this is definitely a person who knows what he's talking about. He's a close friend of Geoffrey Hinton, who we've already seen, who we've already mentioned. So in this paper, you'll learn more about standardization and normalization, but also you can pick up lots of other different tips and tricks. And he'll be a good a good source for additional reading as you go through the course. So, yeah, check it out if you're interested in some additional reading.

And there we go. So that's what we need to do if the variables and here we've got the output value. So what can our output value be? Well, we've got a couple of options. Output value can be it can be continuous, like, for instance, price, it can be binary. For instance, a person will exit or will stay or it can be a categorical variable. The important thing to remember here is that in that case, your output value won't be just one.

It'll be several output values, because these will be dummy variables, which will be representing your categories and that just this how it works. And just important to remember that in that case, that's how you're going to be getting your categories out of the artificial neural network. But let's go back to a simple case of one output value. And now let's one more point or kind of like the point I've already made. I just wanted to reiterate this point.

On the left, you've got a single observation. So one of your from your dataset and on the right you have a single observation as well. And that is the same observation. So important to remember that, like, whatever inputs you're putting in, that's for one row and then the output you get that is for that same exact row. Or if you're training your neural network, then you know, you're putting the inputs in for that one row. You're putting the output in for that one row.

So, like, if you want to simplify the complexity, think of it as a like a simple linear regression or a multivariate linear regression. So you're putting in your values. You have the output. There's like there's no question about it when we're talking about things like regression because we're so used to it. Same thing here. It's nothing too complex. We're just putting in values. We're getting output. But just remember that every time it's one row you're dealing with so you don't get confused and start putting in, like, thinking that these are different rows that you're putting into your artificial neural network or something.

This is all just values in that one row. So different observations, different characteristics of or attributes relating to that one observation every single time. OK, so next thing that we want to talk about here is the synapses. Here we've got synapses, and they all actually get assigned weights. weights. We're going to talk more about weights further down. But in short, weights are crucial to artificial neural network networks functioning because weights are how neural networks learn.

By adjusting the weights, the neural network decides in every single case what single signal is important, what signal is not important to certain neuron, what signal gets passed along and what signal doesn't get passed along, or to what strength, to what extent signals get passed along. So weights are crucial. They are and they are the things that get adjusted through the process of learning. Like when when you're training on artificial neural network, you're basically adjusting all of the weights in all of the synapses across this whole neural network.

And that's where gradient descent and back propagation come into play. And those are concepts that we'll also discuss. And so basically, those are the weights. That's all we need to know for now. And here we've got the neuron. So signals go into the neuron and what happens in the neuron. So this is the interesting part, like we're talking about the neuron today, what happens inside the neuron. So a few things happen first thing. And the first step is that all of these values that is getting gets added up.

So it takes the weighted sum of all of the input values that it's getting. Very simple, right? It's very, very straightforward. Just multiply by the weights, add them up, and then it applies and activation function. Now we're going to talk more about activation function. further down; it's basically a function that is assigned to this neuron or to this whole layer, and it is applied to this weighted sum, and then from that, the neuron understands if it needs to pass on a signal, that's the signal that it passes on, that the function applied to the weighted sum.

But basically, depending on the function, the neuron will either pass on a signal or it won't pass that signal on. And that's exactly what happened here. In step three, the neuron passes on that signal to the next neuron down the line. And that's what we're going to talk about in the next tutorial, because it is quite an important topic. We want to delve deeper into the activation function, but hopefully for now, everything is should be pretty clear how, you know, you've got input values, you've got weights, you've got the synapses, you've got something that, you know, happens in the neuron.

You've got the weighted sum, an activation function applied and then that is passed down the line and that is just repeated throughout the whole neural network on and on and on and on, you know, thousands, hundreds of thousands of times, depending on how big, how many neurons you have, how many synapses you have in your neural network. So there we go. Hope you enjoyed today's tutorial. Can't wait to see you next time. And until then, enjoy deep learning.

004 The Activation Function_en
==============================

![338.png](./images/338.png)
![339.png](./images/339.png)
![340.png](./images/340.png)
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
![351.png](./images/351.png)
![352.png](./images/352.png)

Hello and welcome back to the course on Deep Learning. All right, today we're talking about the activation function. Let's get straight into it. So this is where we left off previously. We talked about the structure of one neuron. So there it is in the middle. We know that it has some inputs, values coming in. It's got some weights. Then it adds up the weight, calculates the weight at some of those inputs and then applies the activation function in step three.

It passes on the signal to the next neuron. And that's what we're talking about today. We're talking about the value that is going to be passed over. So we're talking about the activation function that's being applied. So what options do we have for the activation function? Well, we're going to look at four different types of activation functions that you can choose from. Of course, there are more different types of activation functions, but these are the predominant ones that you'll be hearing about and that will be using in this course.

So here is the threshold function. This is what it looks like. So on the X axis, you have the weighted sum of inputs on the Y axis, you have just, you know, the values from zero to one. And basically the threshold function is a very simple type of function where if the value is less than zero, then the threshold function passes on zero. If the value is more than zero or equal to zero, then the threshold function passes on a one. So it's basically kind of like, yes, no type of function, very, very straightforward, very kind of like rigid type of function either yes or no, no other options.

So there you go. That's how it works. Very simple function. Let's move on to something a bit more complex now. The sigmoid function, very interesting formula that we have here. You'll see just now there is one divided by one plus E to the power of minus X, whereas in this case, of course, X is the value of the sum of the weighted sums. And so, yeah, so this is what the sigmoid looks like. It's a function which is used in the logistic regression, if you recall, from the machine learning course.

So what is good about this function is that it is smooth, unlike the threshold function. This one doesn't have those kinks in its curve and therefore it's just nice and smooth, gradual progression. So anything below zero, it just drops off above zero, it approximates towards one. And this sigmoid function is very useful in the final layer, in the output layer, especially when you're trying to predict probabilities. And we'll see that throughout this course.

And then we've got the rectifier function. Rectifier function, even though it has a kink, is one of the most popular functions for artificial neural networks. So it goes all the way to zero. It is zero. And then from there it gradually progresses as the input value increases as well. And we'll see that throughout the course. We'll see that in other intuition tutorials. And we also see that how we use this function in the practical side of the course. And I will comment on this a bit more in a few slides from now.

So just remember that a rectifier function is one of the most used functions in artificial neural networks. And finally, we've got one more function that you will probably hear about. It's the hyperbolic tangent function. It's very similar to the sigmoid function. But here the the hyperbolic tangent function goes below zero. So the values go from zero to one or approximately to one and go from zero to minus one on the other side. And that can be useful in some applications.

So we're not going to go into too much depth on each one of these functions. I just wanted to acquaint you with them so that you know what they look like and what they're called. If you like to get some additional reading, then check out this paper by Xavier Glorot and others, called Deep Sparse Rectifier Neural Networks, 2011 paper. And there you will find out exactly why the rectifier function is such a valuable function, why it's so popular to use.

But nevertheless, for now, you don't really need to know all of those things. For now, we just need to start applying them. We just start using them more and more and more. And so when you feel comfortable with the practical side of things, then you can go and refer to this paper and then you'll be able to soak in that knowledge much quicker and it'll make much more sense. But just keep this in mind that when you're ready, when you feel that you're ready, then you can go and refer to this paper and get some valuable knowledge from there.

So just to quickly recap, we have the threshold activation function, which looks like this, the sigmoid activation function, which looks like this. We have the rectifier function and we have the hyperbolic tangent. And now to finish off this tutorial, let's quickly do a few exercises, so we'll just do two quick exercises to help that knowledge sink in. So first one is we've got an example here of a neural network with just one neuron and then right away the output layer.

And the question is, assuming that your dependent variable is binary, so it's either zero one, which threshold function would you use? So out of the ones that we've discussed, we have the threshold function, the sigmoid function, the rectifier function, and we've got the hyperbolic tangent function in its in their raw forms. Which ones would you be able to use for a binary variable. OK, so the answers here are there's two options that we can approach this with.

So number one is the threshold activation function because we know that it's between zero and one and it gives you a zero under certain values, and otherwise it gives you a one. It only can give you two values. It fits perfectly, fits this requirement perfectly, and therefore you could just say Y equals the threshold function of your weighted sum, and that's it. And in the second case, which you could use is the sigmoid activation function. It is actually also between zero and one, just what we need.

But at the same time we want just zero or one, right? So this is not exactly what we need, but in this case, what you could use it as is the probability of Y being yes or no. So we want Y to be zero one, but instead will say that the sigmoid function, the sigmoid activation function tells us the probability of Y being equal to one. So basically, the closer you get to the top, the more likely it is that this is indeed a one or a yes rather than a no.

And yeah. So that's very similar to the logistic regression approach. And that's those are just two examples. And if you have a binary variable and now let's have a look at another practical application, let's have a look at how all this would play out if we had a neural network like this. So in the first input layer, we have some inputs. They're sent off to our first hidden layer and then an activation function is applied. And usually what you would apply here and what you'll see throughout this course is we would apply a rectifier activation function.

So it would look something like that. We apply the rectifier activation function and then from there the signals would be passed on to the output layer where the sigmoid activation function would be applied, and that would be our final output and that could predict a probability, for instance. So this combination is going to be quite common. We're in the hidden layers. We apply the rectifier function and then in the output there, we apply the sigmoid function.

So there we go. Hope you enjoyed today's tutorial. Now you are quite well versed in the four different types of activation functions and you will get some hands on practical experience with them throughout. This course will be using them all over the place. So you'll get to know them quite intimately and you should be quite comfortable with them. But for now, this is the knowledge that you need to progress and understand what is going to be happening further down in this course.

And on that note, I will look forward to seeing you next time. Until then, enjoy deep learning.

005 How do Neural Networks work_en
==================================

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

All right, exciting tutorial ahead. Welcome back to the course on Deep Learning. Today, we're talking about how do neural networks work now? We've laid a lot of groundwork. We've talked about how neural networks are structured, what elements they consist of and even their functionality. And today, we're going to look at a real example of how a neural network can be applied. And we're actually going to work step by step through the process of its application so we know what's going on.

So let's have a look what example are going to be talking about. We're going to be looking at property valuation. So we're going to look at a neural network that takes in some parameters of a property and values it. And the thing here, there's a small caveat for today's tutorial, and that is we're not actually going to train the network. So a very important part in neural networks is training them up. And we're going to look at that in the next tutorials in this section.

For now, we're going to focus on the actual application. We're going to work with a neural network that we're going to pretend is already trained up? And that will allow us to focus on the application side of things and not get bogged down in the training aspect and then we'll cover off the training when we already know the end goal we're working towards. Sound good? All right. Let's jump straight into it. So let's say we have some input parameters, right?

So let's say we have four parameters about the property. We have area in squared feet. We have the number of bedrooms, the distance to the city in miles, the nearest city and the age of the property. And all of those four are going to comprise our input layer. Now, of course, they're probably way more parameters that define the price of a property. But for simplicity's sake, we're going to look at just these. For now, in its very basic form, a neural network only has an input layer and an output layer, so no hidden layers and our output layer is the price that we're predicting.

So in this form, what these inputs variables would do is they would just be weighted up by the synapses, and then the output layer would be calculated. Basically the price would be calculated and we get a price. And for instance, the price could be calculated as simple as the weighted sum of all of the inputs. And again, here, you could use pretty much any function. You could use what we're using now. You could use any of the activation functions we had previously.

You could use a logistic regression, you could use a squared function you could use pretty much anything here. But the point is that you get a certain output. And and moreover, most of the machine learning algorithms that exist can be represented in this form. And this is basically a diagrammatic representation of how you deal with the variable by changing the weights, the formulas. You can accomplish quite a lot of the machine learning algorithms that we've talked about before and put them into this form.

And that just stands to show how powerful neural networks are,. Even without the hidden layers. We already have a representation that works for most other machine learning algorithms. But in neural networks, what we do have is an advantage that gives us lots of flexibility and power, which is where that increase in accuracy comes from and that power is the hidden layers. And there we go. That's our hidden layer. We've added it in and now we're going to understand how that hidden layer gives us that extra power.

And in fact, to do that, we're going to walk through an example. So as we agreed, this neural network has already been trained up and now we're just going to plug in and we're going to imagine we're plugging in a property, and we're going to walk step by step through how the neural network will deal with the input variables and calculate the hidden layer and then calculate the output layer. So let's go through. This is going to be exciting. All right.

We've got all four variables on the left. And we're going to first start with a top neuron on the hidden layer. Now, as we previously saw in the tutorials, all of the neurons from the input layer, they have synapses connecting it to each one of them to the top neuron in a hidden layer. And those synapses have weights. Now, let's agree that some weights will have a non-zero value. Some weights will have a zero value because basically not all inputs will be valid, or not

all inputs will be important for every single neuron. Sometimes inputs will not be important. And here we can see two examples: x1 and x3, the area and the distance to the city in miles, are important for that neuron, whereas bedrooms and age are not. Like, let's think about this for a second. Why? How would that be the case? Like why would a certain neuron be linked to the area and the distance? What does that, what could that mean? Well, that could mean that normally the further away you get from the city, the cheaper real estate becomes and therefore the space in square feet of properties becomes larger.

So for the same price, you can get a larger property the further away you go from the city, that's normal, that that makes sense and probably what this neuron is doing is it is looking specifically, it's like like a sniper. It's looking for area, properties which are not so far from the city but have a large area. So for their distance from the city, they have an abnormal square foot area. Right. So something that's abnormal is higher than average.

So they're quite close to the city, but they're still large as opposed to the other ones at the same distance. And so that neuron, again, we're speculating here, but that neuron might be laser-picking out those specific properties, and it will activate and hence the activation function. It will fire up only when the certain criteria is met, that, you know, the distance and the area of the property [unclear].

And it performs its own calculations inside itself. And it combines those two. And as soon as certain criteria are met, it fires up, and that contributes to the price in the output layer. And therefore, this neuron doesn't really care about bedrooms and age of the property because it's focused on that specific thing. That's where the power of the neural network comes from, because you have many of these neurons and we'll see just now how the other ones work.

So but what I want to agree on here is that let's not even draw these lines for the synapses that are not in place so that we don't clutter up our image. That's the only reason we're not going to draw them. So let's just get rid of those two. And that way we will know. Exactly. OK, so this neuron is focused on area and distance to the city. All right. So as long as we agree on that, let's move on to the next one. Let's take the one in the middle here. We've got three parameters feeding into this neuron.

So we've got the area, the bedrooms and the age of the property. So what could be the reason here? Let's again, let's try to understand the intuition, the thinking of this neuron. How is this neuron thinking? Why is it picking these three parameters? What could it be? What could it have found in the data? Right. So we've already established this is a trained-up neural network. The training has happened a long time ago, maybe like a day ago or somebody already trained up this.

And now we're just applying. And we know that this neuron, through all of the thousands of examples of properties, has found out that the area plus the bedrooms plus the age combination of those parameters is important. Why could that be the case? Well, for instance, maybe in that specific city, in those suburbs that this neural network has been trained up in, perhaps there's a lot of families with kids with two or more children who are looking for large properties with lots of bedrooms, but which are new, right, which are not old properties, because maybe in that in that area, almost no properties are kind of like big properties are usually old, but there's lots of modern families.

And, you know, maybe there has been a socio-demographic shift, and or maybe there's been like a lot of like some growth in terms of employment and jobs for the younger population. Maybe just, you know, the like the population demographics have changed. And now younger couples or younger families are looking for properties, but they prefer newer properties. So they want the age of the property to be lower. And hence from the training that this neural network has undergone.

It knows that when there's a property with a large area and with lots of bedrooms, at least at least three bedrooms for the parents, for the first child, for the second child, so at least three bedrooms, maybe a guest room. A new property with a high area and lots of bedrooms that is valued that in that market, that is valuable. So that neuron has picked that up. It knows that. OK, so this is what I'm going to be looking for. I don't care about the distance of the city in miles, wherever it is, as long as it has high area, lots of bedrooms.

As soon as that criteria's met, the neuron fires up. And the combination of these two parameters and this is again, this is where the power of the neural network is coming from because it combines these three parameters into a brand new parameter. It's a brand new attribute that helps with the evaluation of the helps with the valuation of the property. It combines them into a new attribute and therefore it's more precise. So there we go. That's how that neuron works.

And let's look at another one. Let's look at the very bottom one. For instance, this neuron could be could even have picked up just one parameter. It could have just picked up age and not any of the other ones. And how could that be the case? Well, this is a classic example of when age could mean like as we all know, the older a property is, usually it's less valuable, because it's worn out. Probably the building is old, probably, you know, things are falling apart, more maintenance is required.

So the price drops in terms of the price of the real estate, whereas a brand new building, it would be more expensive because it's brand new, but perhaps. If a property is over a certain age, that could indicate that it's a historic property, for instance, if a property is under 100 years old, then the older it is, the less valuable it is. But as soon as it jumps over 100 years old, all of a sudden it becomes a historic property because this is a property where people used to live hundreds of years ago.

It tells a story. It's got all this history behind it. And some people like that. Some people value that. In fact, a lot of people would like that and would be proud to live in a property and especially in the higher socio economic classes. They would they would show off to their friends or things like that. And therefore, properties that are over 100 years old could be deemed as historic. And therefore, this neuron, as soon as it sees a property over 100 years old, will fire up and contribute to the overall price.

And otherwise, if it's under 100 years old, then it won't even work. And this is a good example of the rectifier function being applied. So here you've got like a very like a zero until a certain point and then let's say 100 years old. And then after a hundred years old, the older it gets, the higher the the higher the contribution of this neuron to the overall price. And that's just a wonderful example of a very simple example of this rectifier function in action.

So there we go. That could be this neuron. And moreover, the neural network could have even picked up things that we wouldn't have thought of ourselves. Right. For instance, bedrooms plus distance to the city; maybe that's in combination somehow contributes to the price. Maybe it's not as strong as the other neurons and it contributes, but it still contributes. Or maybe it detracts from the price that could also be the case or other things like that. And maybe a neuron picked up all four, a combination of all four of these parameters.

And as you can see, the that these neurons, this whole hidden layer situation allows you to increase the flexibility of your neural network and allows you to really allows the neural network to look for very specific things. And then in combination, that's where the power comes from. It's like that example for ants: an ant by itself cannot build an anthill. But when you have like a thousand or one hundred thousand ants, they can build an anthill together.

Right. And that's that's the situation. You know, each one of these neurons by itself cannot predict the price, but together they have super powers and they predict the price and they can do quite an accurate job if trained properly, if set up properly. And that's what this whole course is about, understanding how to utilise them. There we go. So that is a step by step example and walkthrough of how neural networks actually work. I hope you enjoyed today's tutorial, and I can't wait to see you next time.

Until then, enjoy deep learning.

006 How do Neural Networks learn_en
===================================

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
![400.png](./images/400.png)
![401.png](./images/401.png)
![402.png](./images/402.png)
![403.png](./images/403.png)
![404.png](./images/404.png)
![405.png](./images/405.png)
![406.png](./images/406.png)


Hello and welcome back to the course on deep learning. Now that we've seen neural networks in action, it's time for us to find out how they learn. So let's get right into it. There are two fundamentally different approaches to getting a program to do what you want it to do. One is hard-coded coding, where you actually tell the program specific rules and what outcomes you want and you just guide it throughout the whole way and you account for all the possible options that the program has to deal with.

On the other hand, you have neural networks where you create a facility for the program to be able to understand what it needs to do on its own to basically create this neural network where you provide it inputs, you tell it what you want as outputs, and then you let it figure everything out on its own. Two fundamentally different approaches. And that is something to keep in mind as we go through these tutorials. Our goal is to create this network, which then learns on its own.

We're going to avoid trying to put in the rules. And a good example that I can give you right now is this will come further in the course. But it's just a very visual example. For instance, how do you distinguish between a dog and a cat? On the left side, on the approach that's depicted on the left? You would program things in like the cat's ears have to be like this. Look out for whiskers, look out for this type of nose. Look out for this type of shape of face and look out for these colors.

You kind of you describe all of these things and you'd have conditions like if if the ears are pointy, then cat if the ears are sloping down, then possibly dog and so on. On the other hand, for a neural network, you just code the neural network, you code the architecture, and then you point the neural network at a folder of all these cats and dogs with images of cats and dogs which are already categorized. And you tell it, OK, I've got you. I've got some images of cats and dogs.

Go and learn what a cat is. Go and learn what a dog is. And the neural network will on its own understand everything it is to understand and then further down once it's trained up, when you give it a new image of a cat or a dog, it'll be able to understand what it was. So they're there. They are. Those are the two fundamentally different approaches. And today we're going to slowly start getting into how that second approach works. All right. So let's get straight to it here.

We have a very basic neural network with one layer. This is called a single-layer feedforward neural network. And it is also called a Perceptron. Now, before we proceed, one thing that we do need to adjust is that output value. Right now, you can see that it's just y. We need to put a y hat in there. And the reason for that is usually Y stands for the actual value, and that's what we're going to be using. So y is going to be the actual value which we see in reality?

Output value is the predicted value by the algorithm, by the neural network. y hat is the output value;, basically that's the denomination for the output value. And the Perceptron was first invented in 1957 by Frank Rosenblatt, and his whole idea was to create something that can actually learn and adjust itself. And this is what we're going to be looking at now. So we've got our Perceptron. Let's see how Perceptron learns. So let's say we have some input values that have been supplied to the Perceptron and or basically to our neural network.

Then the activation function is applied. We have an output and now we're going to plot the output on a chart. So there it is, our output y hat. Now, what we need to do is in order to be able to learn, we need to compare the output value to the actual value that we want the neural network to get. Right. And that is the value y. And so if we plot it here, you'll see that there's a bit of a difference. Now we're going to calculate a function called the cost function is calculated as one half of the squared difference between the actual value and output value.

Now there there are many ways you can come up with a cost function. There are many different cost functions that you can use. This is probably the most commonly used cost function and why it is specifically this function that we use. We'll find out further down when we're talking about a gradient descent. But for now, let's just agree that this is the cost function and basically what the cost function is telling us is what is the error that you have in your prediction?

And our goal is to minimize the cost function, because the the lower the cost function, the closer y hat is to y. OK, so as long as we agree on that, let's proceed. So basically from here what happens is there is a cost function and from here what happens is now we're going to once we've compared now we're going to feed this information back into the neural network. So there we go. There's the information going back into the neural network and it goes to the weights and the weights get updated.

Basically, the only thing that we have control of in this very simple neural network, the weights, w1, w2, all the way to wm, and our goal is to minimize the cost function so all we can do is update the weight. So we update the weights and tweak them a little bit and how exactly we'll find out further down. But for now we agree that we have. The weights and then we continue. So but here I've put up this screenshot of the data just to make some one point very clear, that right now, throughout this whole experiment, everything we're doing right now, we're dealing with just the one row.

So we're dealing with a dataset of one row, where, we have for instance, we're dealing with how long you study. Like, the variable we're predicting is what results you're going to get on an exam. And the dependent, independent variables that we have is how many hours did you study for? How many hours did you sleep and what did you get on the quiz in the mid semester? So in the middle of the semester, there's a quiz. What percentage did you get there?

So based on those variables, we're trying to predict what score you'll get for the exam and in the exam, 93 percent, that's the actual value. So that's y. So so we feed these three values into our neural network again for the second time now. And then we're going to be comparing the results to why. So let's see how this works. We feed these values into the neural network. Everything gets adjusted and weights get adjust. So as you can see, this is, again, we're going to feed the values again.

The point here is that we're feeding in these same values. So we only have one row. We're trying to we're training on one row. This is because this is just a very simple, basic example. Then we'll see what happens when there's more. So, again, we feed these rows in; our cost function gets adjusted. As you can see, everything happens along those lines again. So as you can see, every time our y hat is changing, because we've tweaked the weights. Our y hat is changing,

Our cost function is changing. Let's have a look again. So we feed those in. y hat is changing, the cost function is changing. We get information back, feed back to the weights so that the weights get adjusted again. We feed in the same values every time everything gets adjusted, goes back to the weights and one more time feed in, OK, and another time. So we've adjusted weight, adjusted the weights we feed in the information. Aha. And there we go. So now this time y hat is equal to y; cost function is zero.

Usually you won't get cost function equal to zero. But this is a very simple example. So hopefully all that made sense every time we feed in exactly that same row, because just in this case we're just dealing with that one row into our neural network where then the weights get the values get multiplied by the weights, the activation function is applied, we get y hat, y hat is compared to y, then we see how the cost function has changed. We feed that information back into the neural network and it adjusts the weights again, and then we repeat the same process again with the same exact row.

We're trying to minimize that cost function. So up until now we've been dealing with just that one row. Let's see what happens when you have multiple rows. So here's the full dataset. We have eight rows of how many hours you slept or maybe these are different students taking the same exam, how many hours they studied, how many hours they sleep before the exam, what they got on the quiz, and their final result on the test. And as you can see here on the left, I've got eight of these perceptrons.

Actually, they are all the same perceptron. So this is also important to understand. I just multiplied it or like duplicated eight times just so that we can conceptualize that. But the important thing here is the same neural network. We're going to be feeding these into one same neural network. So let's go. Let's get started. So one epoch, as you'll hear Hadelin mentioning, one epoch is when we go through our whole dataset and we train our neural network on all of these rows.

So let's go. Let's get started. So there's our first row and there's y hat for the first row. There's a second row, there's y hat for the second row. So, again, it's been fed into the same neural network every time. I've just copied them several times so we can visually see how this is happening. Then again, it's happening again. That's third row. Fourth row. There's our y hat for the fourth row, and so on. Basically, then we get the same values for the remaining four rows as well.

So every time we just feed in a row into our neural network, we get a value. Then we compare to the actual value. So there are the actual values. So for every single row, we have an actual value. And now based on all of these differences between y hat and y we can calculate the cost function, which is the sum of all of those squared differences between y hats and y, and all of that is halved. And there's our cost function. And basically now what we do after we have the full cost function, we go back and we update the weights, we update w1, w2, w3.

And the important thing to remember here is that all of these perceptrons, all of these neural networks is actually one neural network. So there's not eight of them. There's just one. And when we update the weights, we're going to update the weights in that one neural network. So basically the weights are going to be the same for all of the rows. So it's not the case that every row has its own weights? No, all the rows share the weights. And so that's why we looked at the cost function, which is the sum of the square differences.

And then we updated the weights. And now from here, that was just one iteration. Next, we're going to run this whole thing again. We're going to feed every single row into the neural network, find out our cost function and do this whole process again. So just as we saw previously where we had just one row and we were doing everything again and again, again, again. Same thing here. But now we're going to be doing it for eight or 800 or eight thousand rows, however many rows you have in your dataset, you do this process and then you calculate the cost function.

And the goal here is to minimize the cost function and to get as soon as you've found the minimum of the cost function, that is your final neural network. That means your weights have been adjusted and you have found the optimal weights for this dataset that you're training on, and you're ready to proceed to the testing phase or to the application phase. And this whole process is called back propagation, so some additional reading that you might want to do for the cost function, and I know we just talked about one and there are many different ones.

A good article is located on Cross Validated. It's called a list of cost functions used in neural networks alongside applications. So the URLs there. But you can just Google for that exact search term or a search phrase and you will see that this one will be the first one that pops up. It's actually got some good examples and application or use cases for different cost function. So if you're interested to learn more about cost functions, check out this article.

And on that note, I hope you enjoyed today's tutorial. I look forward to see you next time. Until then, enjoy deep learning.

007 Gradient Descent_en
=======================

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
![434.png](./images/434.png)
![435.png](./images/435.png)
![436.png](./images/436.png)
![437.png](./images/437.png)
![438.png](./images/438.png)
![439.png](./images/439.png)
![440.png](./images/440.png)
![441.png](./images/441.png)
![442.png](./images/442.png)

Hello and welcome back to the course on Deep Learning in today's tutorial, we're talking about gradient descent. What we learned previously was that in order for a neural network to learn, what needs to happen is back propagation. And that is when the error, the difference or the sum of squared differences between Y hat and Y is back propagated through the neural network and the weights are adjusted accordingly. So we saw that and today we're going to learn exactly how these weights are adjusted.

So let's have a look. This is our very simple version of neural network, a perceptron, or a single-layer feedforward neural network. And what we can see here is this whole process in action where we've got some input value. Then we've got a weight. Then an activation function is applied. We get y hat, and then we compare it to the actual value. We calculate the cost function. So how can we minimize the cost function? What can we do about it? Well, one approach to do it is a brute force approach where we just take all lots of different possible weights and look at them and see which one works best.

And what we do is, for instance, would try out, let's say, for example, a thousand weights, and we'd try them out; we'd get something like this for the cost function. And this is a chart of on the Y axis, you have the cost function, vertical axis. On the horizontal axis, you have y hat. And because, you can see, the formula is y hat minus y squared, this is what the cost function would look like, something like that. And basically, you'd find the best one is over here.

So very simple, very intuitive approach, why not do this brute force method? Why not just try out a thousand different parameters or inputs for weights and see which one works the best? You'll find the best one that way. Well, if you have just one weight to optimize, this might work. But as you increase the number of weights, increase the number of synapses in your network, you have to face the curse of dimensionality. And so what is the curse of dimensionality?

The best way to describe this or explain it is to just look at a practical example. So remember this example we had when we were talking about how neural networks actually work, where we were building or running a neural network for property valuation. So this is what it looked like when it was trained up already. Well, when it's not trained, before it's trained, before we know what the weights are, The actual neural network looks like this because we have all these different possible synapses and we still have to train up the weights.

And here we have a total of 25 weights. So four times five at the start, plus five more from the hidden layer to the output layer. Twenty-five weights total. And let's see how we could possibly brute force twenty-five weights, which is a very simple neural network right here. Very simple, just one hidden layer. And how could we brute force our way through a neural network of this size. Well there's some simple mathematical calculations. We have 25 weights. So that means if we have a thousand combinations that we're going to test out for every weight, the total number of combinations is a thousand to the power of twenty five or a thousand or ten to the power of seventy-five different combinations.

Now let's see how Sunway TaihuLight, the world's fastest supercomputer as of June 2016. What how would it approach this problem? Right. So Sunway TaihuLight. It looks like this; is a whole huge building pretty much for this one supercomputer. And it got the Guinness World Record for being the fastest supercomputer. Right now it is the fastest supercomputer in the world and Sunway TaihuLight can operate at a speed of 93 petaflops. A flop stands for floating point operation per second, so it can do ninety-three times 10 to the power of 15 floating operations per second.

That's how quick it is in comparison. Average computers right now, they do like just over several giga flops and so on. So like kind of those ranges way less than Sunway TaihuLight. So Sunway TaihuLight is at the forefront of technology. And let's say hypothetically that it can do one one test, one combination for our neural network in one flop, one floating operation. That is not possible. That is not practical, because you need multiple floating operations to test out a single weight in your neural network.

But even let's let's give it a head start. Let's say that it can do it in a ideal world. It can do that in one floating operation. It can do one test per one floating operation. That means it will still require 10 to the power of seventy-five, divided by ninety-three times 10 to the power of 15, seconds to come to run all of those tests to brute force through that network. So that means one or approximate ten to the power of 58 seconds. And that is the same as ten to the power of 50 years.

That is a huge number, that is longer than the universe has existed. And that is definitely not going to work; this number is so huge. It's just definitely not going to work for us at all in our optimization. So there we go. This is a no no, even on the world's fastest supercomputer, Sunway TaihuLight. So we have to come up with a different approach. How are we going to find the optimal weight? By the way, this our neural network was very simple. What about if the neural networks looks like something like this or even greater than that, then yeah, it's just not going to happen at all, ever.

So the method we're going to be looking at is called gradient descent. And you may have heard of it already. If not, we will find out what it is right now. So there's our cost function and now we're going to see how we can find a faster way to find the

best option, so let's say we start somewhere, you've got to start somewhere, so we start over there and from that point in the top left, what are we going to do is we're going to look at the angle of our cost function at that point.

So we're just going to basically that's what's called gradient, because you have to differentiate. We're not going to look at the mathematical equations. We will provide some tips on additional reading at the end of the next lecture. But basically, you just need to differentiate, find out what the slope is in that specific point and find out if the slope is positive or negative. If the if the slope is negative, like in this case means that you're going downhill.

So to the right is downhill, to the left is uphill. And from there it means you need to go. Right. Basically, you need to go downhill. And that's what we're going to do. We take a step right. The ball rolls down again. Same thing. You calculate the slope. This time the slope is positive, meaning right is uphill, left is downhill, and you need to go left and you roll the ball down and again, you calculate the slope and you roll the ball Right. There you go.

So that's how you find in simple terms, that's how you find the best weights, the best situation that minimizes the cost function. Of course, it's not going to be like a ball rolling is going to be a very zigzaggy type of approach. But it's easier to remember or kind of it's it's more fun to look at it as a ball rolling. But in reality, yes, it's going to be like a step by step approach, is going to be a zigzaggy type of method. Yeah. And also there's there's lots of other elements to it.

There's things like, for instance, why like why does it go down, why does it not like go way over the line. So it could have jumped out of this gone upwards instead of downwards and things like that. So there are parameters that you can tweak. And again, we will mention where you can find out more on that. And plus, we'll have this in the practical application. But in the simplest intuitive approach, this is what is happening. We are getting to the bottom by just understanding which way we need to go.

Instead of brute forcing through thousands and thousands and millions and billions and quadrillions of combinations, we can just simply every time have a look at where is where, which way is it sloping. So like you imagine you're standing on a hill. Which way does it feel that it's going downwards? And whichever way it is going down and you just keep walking that way you like you take fifty steps away and then you start up again. OK, which way is it going downwards.

This way. OK, now take fifty steps or less. Take 40 steps that way so it gets less and less and less as you get closer. So here's an example of gradient descent applied in a two dimensional space. So that was a one dimensional example. Here we have a two dimensional space for the gradient descent. As you can see, it's getting closer to the minimum and this is also called gradient descent because you're descending into the minimum of the cost function. And finally, here's a gradient descent applied in three dimensions.

This is what it looks like. If you projected onto two dimensions, you can see it's zigzagging its way into the minimum. So there we go. That was gradient descent In the next tutorial, we'll talk about stochastic gradient descent is the continuation of this tutorial. And I look forward to seeing you there until next time. Enjoy deep learning.

008 Stochastic Gradient Descent_en
==================================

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
![458.png](./images/458.png)
![459.png](./images/459.png)
![460.png](./images/460.png)
![461.png](./images/461.png)

Hello and welcome back to the course on deep learning. today, we're talking about stochastic gradient descent. Previously we learned about gradient descent and we found out that it is a very efficient method to solve our optimization problem where we are trying to minimize the cost function. It basically takes us from 10 to the power of 57 years to solving a problem within minutes or hours or within a day or so. And it really helps speed things up because we can see which way is downhill and we can just go in that direction and take steps and get to the minimum faster.

But the thing with gradient descent is that this method requires for the cost function to be convex. And as you can see here, we've specifically chosen a convex cost function. Basically, convex means that the function looks similar to what we are seeing now, that it's just convex into one direction and that it in essence has one global minimum. And that's the one that we're going to find. But what if our function is not convex? What if our cost function is not convex?

What if it looks something like this? Well, first of all, how could that happen? Well, that could happen because if we, first of all, choose a cost function, which is not the squared difference between y hats and y, or if we do choose the cost function, which is like that, but then in a multidimensional space, it can actually turn into something that is not convex. And so what would happen in this case if we just tried to apply our normal gradient descent method?

Something like this could happen. We could find a local minimum of the cost function rather than the global one. So this one was the best one and we found the wrong one. And therefore, we don't have the correct weights. We don't have an optimized neural network. We have a subpar neural network. And so what do we do in this case? Well, the answer here is stochastic gradient descent. And it turns out stochastic gradient descent doesn't require for the cost function to be convex.

So let's have a look at the two differences between the normal gradient descent that we talked about and the stochastic gradients. So normal gradient descent is when we take all of our rows, we plug them into our neural network. And once again, here we've got the neural network copied over several times, but the rows are being plugged into that same neural network every time. So there's only one neural network, and this is just for visualization purposes. And then once we've plugged them in, we've calculated our cost function based on the formula on the right and looking at the chart on the at the bottom, and then we adjust the weights.

Then this is called the gradient descent method, or it's also the proper term is the batch gradient descent method. So we take the whole batch of from our sample, we apply it and then we run that. The stochastic gradient descent method is a bit different here. We take the rows one by one. So we take this row, we run our neural network, and then we adjust the weights. Then we move on to the second row, we take the second row, we run our neural network. We look at the cost function and then we adjust the weights again.

And then we take row three, we run our neural network, we look at the cost function, we adjust. So basically we're looking at how we're adjusting the weights after every single row rather than doing everything together and then adjusting weights. Two different approaches. And now we're going to just compare the two side by side. So here they are. This is how to visually remember them. So you've got the batch gradient descent where you are adjusting the weights after you've run them, after you've run all of the rows in your neural network, and then basically you adjust the weights and you run the whole thing again, iteration, iteration, iteration in the stochastic gradient descent method, you run one row at a time and you adjust the weights, you know, adjust the weights, and then you do everything again and again.

And that is called the stochastic gradient descent method. The main two differences are that the stochastic gradient descent method helps you avoid the problem where you find those local extremes or local minimums rather than the overall overall global minimum. And the reason for that in simple terms is that the SGD, or the stochastic gradient descent method has much higher fluctuations because it can afford them. It's doing one iteration or one row at a time, and therefore the fluctuations are much higher and it is much more likely to find the global minimum rather than just the local minimum.

And the other thing about the stochastic gradient descent, compared to the batch gradient descent, is that it's faster. Like the first impression that you might have is because it's doing every single one at a time, it is slower, but actually in fact, it is faster because it is it doesn't have to load up all the data into memory and run and wait until all of those rows are run all together. You can just run them one by one. So it's a much lighter algorithm is much faster in that sense.

So it has way more. And that's in those senses. It has more advantages over the batch gradient descent method. The main advantage of or the main kind of pro for the batch gradient descent method is that it is a deterministic algorithm rather than stochastic gradient descent being a stochastic algorithm, meaning it's random and with the batch gradient descent method, as long as you have the same starting weights for your neural network, every time you run the batch gradient descent method, you will get the same iterations, the same results for you, for the way your weights are being updated to have for the stochastic gradient descent method.

You won't get that because it is a stochastic method. You're picking your rows possibly at random, and you are updating your neural network in a stochastic manner. And therefore, every single time you run the stochastic gradient descent method, even if you have the same weights at the start, you're going to have a different process, a different iterations to get there. So that's in a nutshell, what stochastic gradient descent is. Also, there's a method in between the two called the mini batch gradient descent method where you combine the two and you basically run rather than running a whole batch or running one at a time, you run batches of rows, maybe five, 10, 100.

However many rows you decide to set, you run those that number of rows at a time. Then you update your weights, and so on. And that's called the mini batch gradient descent method. If you'd like to learn more about gradient descent, there's a great article which you can have a look at. It's called A Neural Network in 13 Layers of Python Part two Gradient Descent by Andrew Trask, and the link's below. It's a 2015 article on GitHub. Very well written, very in very simple terms.

It's got some interesting philosophical or just interesting thoughts on how to apply gradient descent, what are the advantages and disadvantages and how to be how to do things in certain situations. So he's got some very cool tips, tricks and hacks, very easy read. So definitely check that out. And another one a bit more heavier read. For those of you who are into mathematics, who want to get to the bottom of the mathematics of why gradient descent works, in that specific, what are the formulas that are driving gradient descent, and how is it calculated and so on.

Check out the article or actually the book. It's a free online book called Neural Networks and Deep Learning by Michael Nielsen 2015 book. It's just basically it's all online. You can go ahead and check it out there and there. Again, very soft introduction to the mathematics, but then further on the mathematics are pretty heavy as you go along, as you read through the article. But at the same time, it gets you into into that. I think he has like a warm up chapter where you first warm up for the maths and then you jump into them.

So interested in math. Then this is the article to go to and there we go. So that's in a nutshell, the difference between gradient descent and stochastic gradient descent and how the two work. And on that note, we're going to wrap up today's tutorial. I look forward to seeing you on the next one. And until then, enjoy deep learning.

009 Backpropagation_en
======================

![462.png](./images/462.png)
![463.png](./images/463.png)
![464.png](./images/464.png)
![465.png](./images/465.png)
![466.png](./images/466.png)
![467.png](./images/467.png)
![468.png](./images/468.png)

Hello and welcome back to the course on Deep Learning today, we're going to wrap up with back propagation. All right. So we already know pretty much everything we need to know about what happens in the neural network. We know that there's a process called forward propagation where information is entered into the input layer and then it's propagated forward to get our y hats, our output values, and then we compare those to the actual values that we have in our training set.

And then we calculate the errors. Then the errors are back propagated through the network in the opposite direction, and that allows us to train the network by adjusting the weights. So the one key important thing to remember here is that back propagation is an advanced algorithm driven by very interesting and sophisticated mathematics, which allows us to adjust the weights, all of them at the same time, all the way to adjust it simultaneously. So if we were doing this manually or if we are coming up with a different type of algorithm, then even if we calculated the error and then we were trying to understand what effect each of the weights has on the error, we'd have to somehow adjust each of the weights independently or individually.

The huge advantage of back propagation and this is a key thing to remember, is that during the process of back propagation, simply because of the way the algorithm is structured. You are able to adjust all the weight at the same time, so you basically know which part of the error each of your weights in the neural network is responsible for. Now, that is the key, fundamental underlying principle of back propagation. And this was why it picked up so rapidly in the 1980s.

And this was the major breakthrough. And if you'd like to learn more about that and how exactly the mathematics works in the background, then a good article, which we've already mentioned is the Neural Networks and Deep Learning is actually a book by Michael Nielsen, the You'll Find the Mathematics written out and it'll help you understand how exactly this is possible. But for now, for our purposes, from an intuition point of view, the important part is to remember that that's what back propagation does.

It adjusts all of the weights at the same time. And now we're going to just wrap everything up with a step by step walkthrough of what happens in the training of a neural network. All right. So step one, we randomly initialize the weights to small numbers close to zero, but not zero. We didn't really focus on the initialization of weights during the intuition tutorials, but the weights have to start somewhere and they're initialized with random values near zero.

And from there, through the process of forward propagation and back propagation, these weights are adjusted until the error is minimized, until the cost function is minimized, Step two: input the first observation of your dataset, the first row, into the input layer. Each feature is one input. So basically take the columns and put them into the input nodes Step three: forward propagation from left to right. The neurons are activated in a way that the input of neurons activation is limited by the weights.

The way to basically determine how important each neurons activation is, then propagate the activation until getting the prediction result. Why hat in this case? So basically you propagate from left to right. You go all the way until you get to the end. You get your y hat. Step four: compare the results to the actual result, measure the generated error and Step five: then you do the back propagation from right to left. The error is back propagated. Update the weights according to how much they're responsible for the error.

Again, you are able to calculate that because of the way the back propagation algorithm is structured. the learning rate decides by how much we update the weights. Learning rate is parameter you can control in your neural network. Step six, repeat steps one to five and update the weights after each observation. That is called reinforcement learning, And in our case that was stochastic gradient descent or repeat steps one to five. But it's only after a batch of observations or batch learning, it's either full gradient descent, or batch gradient descent, or mini batch gradient descent.

And step seven, when the whole training set passed through the artificial neural network, that makes an epoch redo more epochs. So basically, you just keep doing that and doing that and doing that and to allow your neural network to train better and better and better and constantly adjust itself as you minimize the cost function. So there we go. Those are the steps you need to take to build your artificial neural networks and train it. And these are the steps that you will be taking together with Hadelin in the practical tutorials.

Wish you the best of luck and I look forward to seeing you next time. Until then, enjoy deep learning.

## 11 - Annex 2 Convolutional Neural Networks

001 Plan of Attack_en
=====================

![469.png](./images/469.png)
![470.png](./images/470.png)

Hello and welcome to the section on Convolutional Neural Networks, super excited that you're joining us for this section as well. And today we're going to cover off the plan of attack. How are we going to learn everything in this section? There's so much to learn. Let's see, how are we going to approach this? All right. What we'll learn in the section, first of all, we'll talk about what convolutional networks actually are. Very important to understand the end goal that you're working towards before you actually start working towards it.

So we'll look at features, we'll have a look at a few little examples. We'll compare the human brain to artificial neural networks in terms of image recognition. So it'll be a fun light tutorial to get us started for this whole section. Then we'll talk about step one, diving straight into it, convolution operations. So this part of the course contains several steps that we need to go through in order to build a convolutional neural network. And that's how these tutorials are going to be broken up.

So this one is going to be step one. The convolution operation. We'll learn everything about feature detectors we'll talk about, which are also filters. We'll talk about feature maps. And, you know, how what are the different parameters there, what they mean. And we'll have a look at some visual examples as well. Then we'll talk about step one. Part B, the ReLU layer, which is the rectified linear unit. And we'll talk about why linearity is not good and how we want more non-linearity in our network for image recognition.

Then we'll talk about step two pooling and we'll understand how pooling works. We'll talk specifically about max pooling. And we'll also mention a couple of things about mean pooling, or sum, and other approaches that you can take to the process of pooling. Also in this lecture will have a really cool example. So there will be a very visual, interactive tool that we're going to look at. So make sure to stick around to the end of that lecture, because that's going to add a lot of value to your learning process.

What we're going to discuss at the end there, step three flattening. So here we will. It's going to be a quick tutorial on how to proceed from your pooled layers to your flattened layer. And then we're going to talk about full connections. This is the very meaty tutorial that puts everything together and puts everything into perspective and actually shows you how everything works at the end of the day and how those final neurons understand how to classify image very, very important tutorial.

And hopefully that will summarize or kind of put everything together for you. And finally, we'll have a summary which will summarize everything we've talked about. And as an extra little feature, I've included a tutorial on softmax and cross entropy. So you don't have to take this at all. But I thought it'd be a great addition of knowledge because these are terms that you will come across when dealing with kind of convolutional neural networks. So maybe, maybe take it right away.

Maybe when you come across these terms, you will always know you can come back to this course and take this tutorial to understand better what softmax and cross entropy are. And also, as always, throughout these tutorials, there will be lots of recommended reading for you to further up skill and get more knowledge. And on that note, I can't wait to see you on the first tutorial. This is going to be a very fun and exciting section and until next time, enjoy deep learning.

002 What are convolutional neural networks_en
=============================================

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
![483.png](./images/483.png)
![484.png](./images/484.png)
![485.png](./images/485.png)
![486.png](./images/486.png)
![487.png](./images/487.png)
![488.png](./images/488.png)
![489.png](./images/489.png)
![490.png](./images/490.png)
![491.png](./images/491.png)
![492.png](./images/492.png)
![493.png](./images/493.png)
![494.png](./images/494.png)
![495.png](./images/495.png)

Hello and welcome back to the course on Deep Learning. Today, we're kicking off convolutional neural networks is going to be exciting. Let's dive straight into it. We're going to start off with an image. What do you see when you look at this image? Do you see a person looking at you or do you see a person looking to the right? You can see that your brain is is struggling, is struggling to adjust. If you look to the right side of the image, just look at the right border of the image.

You'll see a person looking to the right. If you look at the left border of the image, you'll see a person looking at you. And this just proves that what our brain is looking for when we see things is features depending on the features that it sees, depending on the features that you process, you categorize things in certain ways. So when you look on the right side of the image, you see certain features of a person looking to the right because they're closer to your center of focus and therefore your brain classifies that as a person looking to the right.

When you look to the left side of the image, you see more features of a person looking at you and therefore your brain classifies it as such. So let's have a look at another one. This is a very famous image. You probably have already seen it, but what do you see here? So some people will say that they see a young lady wearing a dress looking away. Some people say they see an old lady wearing a scarf on her head looking down. So I'm going to point these features out and you'll see that will become very obvious.

So this is the face of the young lady looking away. She's looking into the distance. That's her coat. That's her hair. That's her feather in her hair. And on the other hand, this is the head of the old lady looking down This is her nose. That's her mouth. That's her chin. That's the scarf on her head. And she's looking down. So as you can see, two in one. And depending on which features your brain picks up, it will switch between classifying each image as one or the other.

The oldest one of these illusions recorded in the printed work is this one. It's the duck or the rabbit. So is this a duck or is this a rabbit? Another example. And now to show an image which will just for a second, just look at it and see what what what emotions or what kind of experience visual experience you go through. So what do you see? Does do you feel like a bit not dizzy, but a bit bedazzled, like your brain is trying to try and understand what it is, what it is like.

It's trying to is jumping between her eyes, the up and down eyes? And this is a classic example of when there are certain features where it could be this it could be that your brain cannot decide. And because both seem plausible. And yeah. So basically all these examples illustrate to us how the brain works, that it processes certain features on an image or on whatever you see in real life, and it classifies that as such. And you've probably been in situations when you look over your shoulder quickly and you see something and you think it's I don't know if it's like a a a ball, but it turns out to be a cat or you think it's a it's a car, but it turns out to be a shadow and things like that because you don't have enough time to process those features or you don't have enough features to classify things as such.

And this is for me, this is very interesting because what we're going to be doing with neural networks, with convolutional neural networks is very similar. And you'll find that the way that computers are going to be processing images is going to be extremely similar to the way we are processing images. So this is very valuable to understand and just kind of remember these things that this is how we do it. And I'm going to take this lady off your screens because she's probably already freaking you out by now.

So here's something different. Here's an experiment, an experiment done on computers, on convolutional neural network. So we're slowly moving now from humans to computers. And this slide is from a talk by Geoffrey Hinton. And here you have basically describes an experiment that he had done on some convolutional neural networks that he had trained up. So here you see three images and we're going to go through them. We'll have to wait and see how you would classify them and then see how the computer classify them.

So on the left, what do you think this is? You probably said cheetah, and you will be right. And this is what the computer said. So and the right away, right off the bat, we're going to learn how to read these images, because if you're going to go deep into convolutional neural networks, no pun intended, if you're going to start learning more and more about them and using them, you'll see a lot of these. So and I've actually seen people read them incorrectly.

So here at the top, cheetah is what it actually is; that's the actual correct label of the image, that's what the label of the images, regardless of any processing and computer vision. And then here are the guesses. The top four or five sometimes guesses of the algorithm and they're given the probability. So the computer said or the neural network said cheetah, leopard, snow leopard or Egyptian cat can be one of the four. And cheetah has the highest vote.

And throughout this part of the course, you will understand what these votes mean and how they are derived. But for now, it's pretty intuitive, right? So it's a cheetah in reality. And the neural network got it right. It said with a high probability, about like 95, 99 percent. It's a cheetah. Then the second one. What do you think? Is it that is that is a bullet train. And the neural network was able to distinguish between bullet train, passenger car, subway train, electric locomotive.

Those are the top choices. Of course, it had many more options. These neural networks learn to distinguish from not just four categories, from dozens, thousands of categories at the same time. So those are the four options that it picked. And so that's a bullet train, and it's a bullet train. So what do you think the last one is? Very, very there are a couple of options or it's not very clear what is it could be a frying pan, could be a magnifying glass. It could be even maybe a pair of scissors, some might say.

Well, the neural network said it was a pair of scissors, but you can see how you can go wrong here. First of all, it's not a very clear image. And also you can see that the probabilities are not as clear here. So the neural network was a bit confused, a bit indecisive, just as we are. So it said scissors with the highest probability, but then it had hand glass, which it actually was, not so far away in second place, and frying pan stethoscope. So basically here you can see that scissors was its first guess, but the correct option was number two, and that's why it's highlighted in red.

So there we go. Those that's what neural networks are already capable of. And this is actually quite an old slide. This was several years ago. Now they're even better. And you will see that from the practical application that you'll be coding together with Hadelin. But now let's try to understand a bit better what convnets, or convolutional neural networks actually are and why are they gaining so much popularity and they actually are gaining popularity. So you can see here a Google Trends comparison I did just yesterday.

Here you can see that convolutional neural networks are even taking over artificial neural networks. So a massive increase. And this is going to keep going that way because it is a very important field that that is where all the things happen, such as like self-driving cars. How do they recognize people on the road, how to recognize stop signs and things like that? How do how does Facebook how's Facebook able to tag images or people in images? And not only just like remember previously, years ago, you had to tag people yourself; then it would recognize faces.

You had to manually add the names, and now it just recognizes the faces and ads and names at the same time. Well, that is what convolutional neural networks are capable of. Speaking of Facebook, if Geoffrey Hinton is the godfather of artificial neural networks and deep learning, then Yann LeCun is the grandfather of convolutional neural networks. Yann LeCun is a student of Geoffrey Hinton's. And in fact, here you can see them together. And Geoffrey Hinton now is pioneering deep learning at Google.

Yann LeCun is the director of Facebook Artificial Intelligence Research and also a professor at NYU. So we're slowly aware. I love this part of the course. Slowly we're building up this name. These names are this kind of picture of the profiles of the people who are driving this field. And next in the next couple of parts, we'll get to know about a few more and we'll have this whole mafia, as they call themselves, or you can call them mafia, or conspiracy, of deep learning.

And you'll learn a bit more about how this whole field developed. And, yeah, it's just these are just some great, great people. And so Yann LeCun back in the 80s and the 90s made significant contributions to the field of convolutional neural networks. And as you'll see throughout this course, has been able to develop or help the world develop something so extremely powerful, so moving onto how convolutional neural networks work. You have an input.

It's very simple. It's very straightforward. So you have an input image. It goes through the convolutional neural network and you have an output label. So it classifies that image as something like as a cheetah or a bullet train or something else, now kind of like going into a bit more detail. For instance, you can after a neural network has been trained up on certain images, on certain classified images or categorized images that have been categorized prior.

After that, you can give it, let's say a neural network has been trained up to recognize facial expressions, emotions. You can give it a face of a smiling person, not just a face, like a drawing of a face like this, but actual face of a person smiling. And it'll tell you that that person is happy and you can give it a face of a person that's frowning. It will tell you that the person is sad. You can recognize these emotions. And as you can see, that's already very powerful in terms of so many different applications.

Just this one example you can think of right away and and in both cases will give you a probability. So it won't say, you know, if we're 100 percent the person's happy or sad, it'll be 99 or 98 or maybe 80 percent when it's unclear of what's going on. And just like we are right, sometimes we can mistake things for what they're not or sometimes we can. Sometimes it's just not clear if the person is smiling or frowning or if it's if it's a dog or a cat or if it's a train or a bullet train, right?

Sometimes we don't have we haven't seen enough features and all goes down to features because that's how we process visual information, as we saw from the start of this tutorial. So but how does a neural network, how does a neural network able to recognize these features? Well, it all starts at the very basic level. You have let's say you have an image, you have two images. One is a black and white image of two by two pixels, and one is a color image of two by two pixels.

Well, neural networks leverage the fact that the black and white image is a two dimensional array. So the way we see it right now on the left is just the visual representation. So some kind of picture and for simplicity's sake is just a two by two picture. But in computer terms, it's actually a two dimensional array with every single one of those pixels having a value between zero and 255. So that's eight bits of information; two to the power of eight is 256.

So therefore the values are from zero to 255. And that's intensity of the color and in this case, the color white. So zero will be a completely black pixel, 255 will be a completely white pixel. And between them you have the grayscale range of possible options for this pixel. And based on that information, computers are able to then work off the image. And that's kind of like the starting point that any image is actually has a digital representation, has a digital form.

And those are just basically ones and zeros that form a number zero to 255 for every single pixel. That's what the computer works for. If it doesn't actually work with, you know, the colors or anything works with the ones and zeros, at the end of the day, that's that's kind of like the foundation of it all. And in a color image is actually a three dimensional array. You've got blue pixel, you've got a blue layer, a green layer and a red layer. And that's where RGB comes from: red, green, blue.

And each one of those colors has its own intensity. So basically a pixel has three three values assigned to it. Each one of them is between zero and 256, 255. And therefore you can find out what's this image, what color exactly this pixel is by combining those three values. And again, computers are going to be working with that. So that's the foundation of it all. That's the Red Channel, the Green Channel, the Blue Channel. And finally, let's have a look at, for instance, an example, a very trivial example of a smiling face in in computer terms.

If we just really simplify things instead of having from zero to 255, instead of having those values just so that we can understand things better and really grasp the concepts, we're going to say zero is is white, one is black. Right. So we're just going to simplify things to to the extreme. And you will see that that image can be represented like that. So the reason why we've brought this up is because we're going through all of our intuition tutorials.

We get to structure on images like this, which are very simple. But at the same time, then all of those concepts can translate back to the zero to 256 range of values. And everything applies the same way there. And the steps that we're going to be going through of these images are step number one convolution step number two, max pooling. Step number three, flattening and step number four, full connection. And I can imagine that probably none of these words mean much to you at the moment, but by the end of this section of the course, you will understand them in great detail and exactly what they're doing.

So we'll get started in the next tutorial. For now, the additional reading that you might want to look into is Yann LeCun's original paper that gave the rise to convolutional neural networks. It's called gradient based learning applied to document recognition. You may have seen this image before floating around the Internet. It is from that paper. So if you want to go back to the very beginnings of how it all happened, where it all came from, this is the paper to look into and I look forward to seeing on the next tutorial.

Until then, enjoy deep learning.

003 Step 1 - Convolution Operation_en
=====================================

![496.png](./images/496.png)
![497.png](./images/497.png)
![498.png](./images/498.png)
![499.png](./images/499.png)
![500.png](./images/500.png)
![501.png](./images/501.png)
![502.png](./images/502.png)
![503.png](./images/503.png)
![504.png](./images/504.png)
![505.png](./images/505.png)
![506.png](./images/506.png)
![507.png](./images/507.png)
![508.png](./images/508.png)
![509.png](./images/509.png)
![510.png](./images/510.png)
![511.png](./images/511.png)
![512.png](./images/512.png)
![513.png](./images/513.png)
![514.png](./images/514.png)
![515.png](./images/515.png)
![516.png](./images/516.png)

Hello and welcome back to the course on Deep Learning. In the previous tutorial, we found out what convolutional neural networks are all about. And today we're going to dive into step one convolution. So this is the convolution function. I know we try to stay away from mathematics and keep things intuitive, but I couldn't help but share this formula for you because it is so simple. A convolution is basically a combined integration of two functions and it shows you how one function modifies the other or modifies the shape of the other.

And if you've done any signal processing or electrical engineering or a profession where signal processing is required, you would have inevitably come across a convolution function. It is quite popular. Now, once again, we're going to keep the mathematics light or keep them separate. And if you'd like to get into the math behind the convolutional neural networks, a great additional read is Introduction to Convolutional Neural Networks by Jianxin Wu, who is a professor at the Nanjing University in China.

This paper was published literally days ago, like five or six days ago, and it is oriented specifically at people who are starting out at beginners who are getting to know convolutional neural networks. So the mathematics there should be accessible. I actually emailed Professor Jianxin Wu, and he said his whole goal is to make the complex things down so that people who are new to this field can understand. And also, he mentioned that he's got some materials available on his home page.

So if, in the URL, you just remove the last two parts and you just go to the wujx part, that's his home page. And you'll be able to find more additional tutorials and materials which haven't been published as papers. But he uses them in his tutorials. So you might find those useful. So browse around there if you'd like to get an introduction into the mathematics behind convolutional neural networks and kind of build a solid base around that area.

But we're going to move on and we're going to talk about convolution. So what is a convolution in intuitive terms? Here on the left? We've got an input image, as we discussed. That's how we're going to look at images, just ones and zeros to simplify things. And you can see the smiley face there. There we've got a feature detector. So feature detector is a three by three matrix. Does it have to be three by three? No, it doesn't. AlexNet, I think, uses seven by seven.

And then some other one of those other famous ones uses like five by five feature detectors. They can be different, but usually you'll see that there are three by three and they are reasons to make them three by three. So we're going to stick to the convention of having a three by three feature detector. Also, the feature detectors called these are important terms because you might come across them. There are many different terms for the feature detector, but the most common ones are feature detector.

Or you might hear it being called kernel, or you might hear it being called filter. So in this course, we're going to be using either filter or a feature detector interchangeably. But just bear in mind that it has those names. And a convolution operation is signified by an X in a circle, just as you saw in the formulas before. And here what happens is on an intuitive level, all or just to think of it in terms of what is actually happening in the background rather than the mathematics.

Well, you take this feature detector or filter and you put it on your image like you see on the left. So you cover the for instance, in this case, the top left corner, the nine pixels in the top left corner, and you basically multiply each value by each value. So respective values. So the top zero by the top left value by the top left value, then basically it's position number one one by a position number one position by a number or zero one one zero one zero two by zero two and so on.

So just it's element-wise multiplication of these matrices and then you add up the result. So in this case, nothing matches up. So it's always either a zero by zero zero by one. So the result is zero. Here you can see that one of them matched up, the one on the left matched up. And therefore, we've got a one here. Nothing matched up, nothing matched up, nothing matched up there. We move on to the next row. So and the step at which we're moving, this whole filter is called the stride.

So here we have a stride of one pixel. So here you can see again something matched up the bottom right corner, matched up again, stride; the bottom one in the middle matched up; here, top right one matched up; then nothing matches. The stride is one. You can change the stride. You can make it one, two. You can make it three, whatever you like. Usually, the one that works well is two. So that's what people stick to and we'll we'll talk about what the stride is towards the end of the tutorial.

So here we've got we're matching up. So we just keep going here. You can see we've got a two because two of them matched up and so on and so on. So on. There we go. There's another one that matched up. There we go. And they were done, so what what have we created, right. A couple of important things here. The image on the right is called a feature map, also has several terms. It also can be called sometimes a convolved feature. So when you apply a convolution operator to something, it doesn't become convoluted.

It becomes convolved. And sometimes I say it to myself in the wrong way. But the correct term is convolved. It's a convolved feature, or it can also be called the activation map. But we're going to be calling it a feature map in this course so it can be called in any one of those things. And what have we done here? Well, as you can see, we've reduced the size of the image. That's number one. And that's the important thing I wanted to mention about your input image and the feature detector and the stride.

If you have a stride of one, you can see the image reduced a bit. But if you have a stride of two, the image is going to reduce more. So the feature map is going to be even smaller. And that's a very important function of the feature detector, of this whole convolution step, is to make that image smaller because that will be it'll be easier to process it and it'll be just faster, overall. It'll be just faster because imagine, like here we've got a what, a seven by seven image, but imagine if you have a proper photo, right?

Or you have like a 256 by 256 pixel image. That's it's a huge number of pixels, 256 squared or like let's say you have a 300 by 300 pixels. So so we don't get confused with the RGB 256. Let's just say we have a 300 by 300 image in terms of size and pixels. Then you have three hundred square number of pixels. That's a huge number. And therefore a feature detectors will reduce the size of the image and therefore a stride of two is actually beneficial. But then the question is, do we lose information?

Are we losing information when we're applying the feature detector? Well, some information we are losing, of course, because we have less values in our resulting matrix. But at the same time, the purpose of the feature detector is to detect certain features, certain parts of the image that are integral. And so, for instance, if you think about it this way, like the feature detector has a certain pattern on it. The highest number in your feature map is when that pattern matches up.

In fact, the highest number you can get is in a real simplified example is when the feature matches exactly. And you can see that number four we have in our feature map. That's exactly. So if you look over here, that's exactly where this feature detector, because there's only four ones in it, matched perfectly. So you can see this this part over here. So the feature was detected here and as we discussed at the very start of this section. That features is how we see things, is how we recognize things, we don't look at every single pixel, so to speak, in what we see on an image or in real life.

We don't look at every single thing. We look at features. We look at the the nose, the hat, the the feather, the the eyes or the little black marks under the cheetah's eyes to distinguish between a cheetah and a leopard or the shape of the train. to distinguish between a bullet train, a normal train and so on. So we don't look at everything, we look at features and that's what we're preserving. And that's what the feature map helps us preserve.

Actually, that's what it allows us to bring forward and get rid of all of the unnecessary things that even as humans, we don't process. So much information going into your eyes at any given time, like gigabytes of information. If you look at every single dot, if not terabytes of information going into your eyes per second, and still we're able to process because we get rid of what what is unnecessary, we only focus on the important features. Features are important to us and that is exactly what the feature map does.

So now moving on, this is our input image. And you we create a feature map. So the front one, let's say the front one is the one we just created. But then how come there are many of them? Because we create multiple feature maps because we use different filters. Right. And that's another way that we preserve lots of the information. So we don't just have one feature map. We look for certain features and then or basically the network decides through its training. And this is something we'll discuss towards the end of the section.

Through its training, it decides which features are important for certain types or certain categories, and it looks for them and therefore will have different filters. And we'll talk about filters just now. But basically you'll apply these filters. So to get this feature map, it applied a filter like the one we saw. But then to get this feature map and apply a different filter to get this feature, maybe apply a different filter and so on. And so basically it just creates these feature maps.

And actually that's why personally, I think the term feature detector is better than filter. So remember, over here we have this filter, which we also can call a feature detector. Well, actually, the word feature detector, I think is better suited. And the reason for that is that's what the purpose is. Right? We don't want to just we don't want to just filter our image. But that's the same, just a question of terminology.

But basically, we want to detect features. All right. In this layer, in this feature map, we've detected where certain features are in the image. In this feature map we've detected where certain other features are, where a certain specific feature is OK. And this feature map we've detected were a certain other feature is located on the image. So that's that's what we are doing. And let's have a look at a couple of examples. So here we're using and this is from GIMP, their documentation.

It's a free like a kind of tool like paint. And you can use it to adjust your images or work with your images. But basically they have some valuable examples in their documentation. And here they have a picture of the Taj Mahal and you can choose which filter you want to apply. So if you download this program and you upload a photo into it and then you can actually start a convolution matrix and apply filters and you will see that these things, these feature detectors are actually applied in image processing and design and so on.

So let's have a look at what we get, what we get. So so if we apply this filter five in the middle of minus one, minus one, minus one, minus one, you can see that it sharpens the image. And yeah. So this is it's quite intuitive if you think of it. So five is the pixel, the main pixel like in the middle of the of the filter or the feature detector and then minus one minus one, minus one just you kind of like reduces the pixels around it. The inner in an intuitive sense.

Then blur. So it basically takes equal significance, gives equal significance to all of the pixels around the one in the center, and therefore it combines them together and you get a blur. Edge enhance. So here you can see that minus one and one and then you get zeros, right. So you delete, remove the pixels around the main one in the middle. And you only keep this one at a minus one and it gives you an edge. And this one's a bit harder to understand how it works, like probably harder just to think of it intuitively.

Edge detect. Right. So this one probably makes more sense, right. You take the middle one, you reduce the middle one. The probably like the strength of the middle pixel. And then you look for the ones you look for these ones, you increase the strength of the ones around them. So you have the ones there. Yeah. So that's that gives you like an edge detection and you can see what you get there emboss, another one. So the key here is that it's asymmetrical and you can see the image becomes asymmetrical as well.

So you got like that kind of feeling that it's standing out towards you and that's what you get when you have, like minuses here. And plus here again, this is very this is getting a bit technical now, but at least we can get some kind of intuitive understand. Let's go quickly through them again. So there is sharpen, there's blur, there's edge enhance, there's edge detect, there's emboss. So as you can see, These are great examples of the same image.

But we're getting feature maps, so we use different feature detectors to get different feature maps of the same image. And therefore, now we have lots of the lots of versions of this image where in each one we've tried to detect certain things. These terms, they're not applicable to us. They're looking like emboss is probably not applicable to us in terms of convolutional neural networks, but detect that's important. We want to detect the edges edge enhance, probably not; blur, sharpen.

So certain things like edge detect are probably the most important one for our type of work. And in terms of understanding like computers, they will decide for themselves. Our neural network will decide for itself what's important and what's not. And it probably won't be even recognizable to the human eye. You won't be able to understand what those features mean, but the computer will decide. And that's the beauty that of neural networks, that they can process so many different things and understand without even having that intuition, without having that explanation why they will understand which features are important to them, whether we have a name for them or not, that that's a whole that's an irrelevant question for the artificial neural network.

And my favorite one, here's an image of Geoffrey Hinton, a filtered Geoffrey Hinton, passed through one one of these filters. All right. So that brings us to the end of today's tutorial. I hope you enjoyed learning about convolution. The key takeaway is that the primary purpose of a convolution is to find features in your image using the feature detector, put them into a feature map, and by having them in a feature map, it still preserves the spatial relationships between pixels, which is very important for us to, you know, because if they are completely jumbled up, then we've we've lost the pattern.

And at the same time, it's important to understand that most of the time the features a neural network will detect and use to recognize certain images and classes will mean nothing to humans, but nevertheless, they work. And that's what Convolution is. And I look forward to seeing you in the next tutorial. Until then, enjoy deep learning.

004 Step 1(b) - ReLU Layer_en
=============================

![517.png](./images/517.png)
![518.png](./images/518.png)
![519.png](./images/519.png)
![520.png](./images/520.png)
![521.png](./images/521.png)
![522.png](./images/522.png)
![523.png](./images/523.png)
![524.png](./images/524.png)
![525.png](./images/525.png)
![526.png](./images/526.png)

Hello and welcome back to the course on Deep Learning today, we're talking about ReLU, which is rectified linear units, and this is an additional step on top of our convolution step. So it's not a separate big step. It's a small step. Step one, B, basically. And what is going on here? Well, we have our input image. We have our convolutional layer, which we've discussed. And then on top of that, we're going to apply wait for it. Our favorite rectifier function.

And you're familiar with the rectifier function from the previous section on artificial neural networks. And sometimes other authors or instructors separate the convolution and the rectifier as two separate steps. In our examples, we're just going to consider them as just one big step: for the convolution, then the rectifier. And the reason why we're applying the rectifier is because we want to increase non-linearity in our image or in our network in our convolutional neural network, and the rectifier acts as that filter, or acts as that function, which breaks up linearity.

And the reason why we want to increase non-linearity in our network is because images themselves are highly nonlinear, especially if you're recognizing different objects next to each other just on background and stuff like that. Like the image is going to have lots of nonlinear elements and the transition between pixels, adjacent pixels is often going to be non-linear. That's because there's borders, there's different colors, there's different elements in your images.

And but at the same time, when we're applying a mathematical operations such as convolution and running this feature detection to create our feature maps, we risk that we might create something linear and therefore we need to break up the linearity. So let's have a look at an example. Here is a image, an original image. Now, when we apply a feature detection detector to this image, we get something like this. So you can see here that black is negative, white is positive values.

Well, when you apply a feature detector to a like a proper image, which has not just zeros and ones, but has lots of different values, and you apply, as we saw previously, feature detectors can have negative values in themselves. Sometimes you'll get negative values. And here are black ones are negative, white ones are positive. And what a rectified linear unit function does is it removes all the black; anything below zero turns into zero. And so from this it turns into this.

Right. And so it's it's pretty hard to see what exactly is the benefit in terms of for in terms of breaking up linearity. I'll try to explain. I'll try to like show an example on this image. But at the end of the day, it's this is a very mathematical concept and we would have to go into a lot of math to really explain what is going on. But let's let's try let's have a look. So, for instance, let's look at this this building here. Right. So this is a building on its own.

Then you can see this shadow, this black part, this shadow over here. Well, you can see that it's white, the reflection of the light, and then it's a gray and then it gets darker and then it gets darker again. So and when we take it out, we take out that black part. So think of it in terms of linearity. Right. So it looks like when you go from white to gray, the next step would be black, right? The next step would be black. It's it's a linear progression from bright to dark.

And therefore, this is kind of like a linear situation. When you take out the black, you break up the linearity. Let's try another one. Let's have a look here. And at the same time, it's still that same building, right? It's not it's not like you are. You're like it's not like you're blending two buildings into each other. But that is secondary. The main point is breaking up the linearity. So let's have a look here. Same thing. So you see white, gray, black, gray, white.

And when you break it up, you don't have that anymore, right? You don't have that progression, a gradual progression that you just have like an abrupt change and that helps introduce non-linearity into your image. So it's a very rough explanation, very kind of like on on the fingers explanation rather than technical. But hopefully it kind of helps you understand a bit better what we're talking about here. So here again, you can see white gray is a better example, even see bright, darker, darker, darker, darker, darker and darker.

So this part looks like it's linear. Then you break it up like that. Again, so this is a very rough explanation, is not absolutely perfect, but at least it gives you some idea of what's going on. But if you'd like to learn more, there's a good paper, as always, is always a paper. This one is by C.-C. Jay Kuo from the University of Southern California. And it's called Understanding Convolutional Neural Networks with a Mathematical Model. And basically there he answers two questions.

And you need to just look at the first one. And the question is why a nonlinear activation function is essential at the filter output of all intermediate layers. So that kind of explains it in a bit more detail, both in terms of intuition and mostly in terms of mathematics. So that's an interesting paper where you can get some more additional information on this topic. And if you really want to dig in and explore some some cool stuff here, then there's another paper that you might be interested in.

It's called Delving Deep into Rectifiers: Surpassing Human-Level Performance on ImageNet Classification. And here the authors, Kaiming He and others from Microsoft Research, propose a different type of rectified linear unit function, the parametric, rectified linear function, which you see here on the right. And they argue that it delivers better results without sacrificing performance. So interesting read if you'd like to get a bit more into this topic.

And that's all for today. The ReLU layer is pretty simple, breezy, just applying the rectifier function. And I look forward to seeing you next time. Until then, enjoy deep learning.

005 Step 2 - Pooling_en
=======================

![527.png](./images/527.png)
![528.png](./images/528.png)
![529.png](./images/529.png)
![530.png](./images/530.png)
![531.png](./images/531.png)
![532.png](./images/532.png)
![533.png](./images/533.png)
![534.png](./images/534.png)
![535.png](./images/535.png)
![536.png](./images/536.png)
![537.png](./images/537.png)
![538.png](./images/538.png)
![539.png](./images/539.png)
![540.png](./images/540.png)
![541.png](./images/541.png)
![542.png](./images/542.png)
![543.png](./images/543.png)
![544.png](./images/544.png)
![545.png](./images/545.png)

Hello and welcome back to the course on Deep Learning today, we're talking about max pooling and we've got some very exciting slides coming up ahead and even a special surprise at the very end of the tutorial. So let's get started. The first question is, what is pooling and why do we need it? Well, to answer that question, let's have a look at these images on these three images. We've got a cheetah. In fact, it is the same exact cheetah on the first image.

The image is positioned properly and the cheetah is looking straight at you on the second image. It's a bit rotated and the third image is a bit squashed. And the thing here is that we want the neural network to be able to recognize the cheetah in every single one of these images. In fact, this is just one cheetah. What if we have lots of different cheetahs? Here's a cheetah. Here's another cheetah, here's a cheetah, here's a cheetah, and here's a cheetah. And we want the neural network to recognize all of these as cheetahs.

And how can it do that if they're all looking in different directions? They're all in different parts of the image. They're like their faces are positioned in different parts of the image. Somebody on the right hand side, somebody in the left corner, somebody in the middle, they're all a bit different. The texture is a little bit different. The lighting is a bit different. There's lots of little differences. And so if the neural network looks for exactly a certain feature, for instance, a distinctive feature of the cheetah is the tears that are on its face going from the eyes, or the shadows that look like tears, the texture of the pattern that is going from its eyes down.

It's on the sides of its nose. It looks like tears. That's a distinctive feature of the cheetah. But if it's looking for that feature, which it learn from certain cheetahs in an exact location or an exact shape or form or texture, it will never find these other cheetahs. So we have to make sure that our neural network has a property called spatial invariance, meaning that it doesn't care where the features are. Not not so much as in which part of the image, because we we've kind of taken that into consideration with our convolutional layer.

But it doesn't have to care if the features are a bit tilted, if the features are a bit different in texture, if the features are a bit closer, features are a bit further apart relative to relative to each other. So if the feature itself is a bit distorted, our neural network has to have some level of flexibility to be able to still find that feature. And that is what pooling is all about. So let's have a look at how pooling works. Here's our feature map.

So we've already done our convolution and we've completed that part and now we're working with the convolutional layer. Now we're going to apply pooling. So how does it work? We're going to be applying max pooling. There's several different types of pooling: mean pooling, max pooling, sum pooling. And we'll comment on those towards the end of the tutorial. But for now, we're just applying max pooling. So we take a box of two by two pixels like that.

And again, it doesn't have to be two by two. You can choose any size of box. And again, we'll comment on that towards the end of the tutorial. And you place it in the top left hand corner and you find the maximum value in that box. And then you record only that value and you disregard the other three. So in your box you have four values. You disregard three, you only keep one the maximum, which is one in this case. Then you move your box to the right by a stride. You select the stride once again.

So here we select a stride of two, and that's what you normally select. You can select a stride of one, so there are overlapping boxes. You can select any kind of stride that you like, even three if you want. But we're selecting a stride of two here, and that's what is commonly used. And then you repeat the repeat the process. You recorded the maximum here. If you cross over and doesn't matter, you just continue doing what you're doing. So you still record the maximum here.

Zero here. The maximum was four here. The maximum was two here. The maximum was one zero one zero two and then one. So as you can see, a few things happened. First of all, we still were able to preserve the features right. To the maximum numbers they represent because we know how the convolutional layer works. We know that the maximum or the large numbers in your feature map, they represent where you actually found the closest similarity to a feature. But by then pooling these features, we are, first of all getting rid of 75 percent of the information.

That is not the feature, which is which is not the important things that we're looking out for because we are disregarding three pixels out of four. So we're only keeping twenty five percent. And then also because we are taking the maximum of the pixels that we or the values that we. We are therefore accounting for any distortion. So, for instance, two images in which, for example, the cheetah's tears on the eyes are in one image there, a bit to the left or a bit rotated to the left and another one, they're a bit and there are how they're supposed to be or how we like if we take one as the bases and then the other one, they're rotated to the left,

The pooled feature will be exactly the same. So you can see here, if we are talking about the cheetah's tears, then let's say this is the four and this is where it was here, then if it was a bit rotated. So for instance, the four ended up over here. Then when we're doing the pooling, we're still going to get the same pooled feature map. And that's kind of the principle behind it. It's a very rough explanation. Again, intuitive explanation, but that's the point of pooling, that we're still being able to preserve the features and moreover account for their possible spatial or textural or other kind of distortions.

And in addition to all of that, we are reducing the size. So there's another benefit. So we've got we're preserving the features. We're introducing spatial invariance. We're reducing the size by 75 percent, which is huge, which is really going to help us in terms of processing. And moreover, another benefit of pooling is we are reducing the number of parameters. So we're reducing again by 75 percent. We reduce the number of parameters that are going to go into our final layers of the neural network and therefore we're preventing overfitting.

It is a very important benefit of pooling that we're removing information and that is a good thing. That is a good thing because that way our model won't be able to overfit onto that information because especially because that information is not. And remember, like at the very start we were talking about, even for humans as humans, it's important to see exactly the features rather than all this other noise that is coming into our eyes. Well, same thing for neural networks by disregarding the unnecessary, not important information we're helping with preventing of overfitting.

So there we go. That is what pooling is about. And the question here is, of course, why max pooling? Right. There's lots of different types of pooling. And, you know, why a stride of two? Why a size of two by two pixels, lots of all these things. And on that note, I'd like to introduce you to this lovely research paper called Evaluation of Pooling Operations in Convolutional Architectures for Object Recognition by Dominik Scherer from the University of Bonn.

There's the link. And the beauty about this paper is that it's very, very simple, very straightforward. So if you've never read a research paper before, and you'd like to give it a go, this is a great place to start. It's very short. Only 10 pages, very easy to read. And plus, the extra benefit is that now that we've discussed convolution and pooling, you will be totally comfortable with everything that they're talking about in this paper. And you this is a great way to actually reinforce your knowledge.

So I highly recommend checking this paper out. I'll take 20 minutes to read it and you can even skip part two, which is called related work. If it feels a bit far fetched or alienating, just don't read that part; go straight from part one to part three. And the one thing that you do need to know about this paper, they talk about a concept called sub sampling. Well, subsampling is basically average pooling. So remember how here we were talking, we were taking the maximum.

So in our square we were taking the maximum value. There's a concept called mean pooling or sum pooling. Sum pooling is you just sum these values up; average pooling or mean pooling. You take the average value out of all of these and subsamples is kind of like a generalization of mean pooling. It's it's a more kind of generalized approach to taking the average of of these values. And you can read a bit more about in the paper, but otherwise, just think of it as average pooling when you're reading that paper.

And so that's where you can get some additional information on this topic. And now kind of let's recap where how we got into it. So there's our input image. Then we applied the convolution operation and we got the convolutional layer. And now to each of those feature maps that we get, we've applied the pooling layer. So we've got we've done these two steps, convolution and pooling. And now we're going to do something very fun, something exciting. We're going to experiment with this.

So this is a screenshot I took from a tool created by Adam Harley from way back when he was at Ryerson University of Computer Science. And now he's at Carnegie Mellon, I think, doing his Ph.D. and great tool. So let's open up let's have a look so you can find it. You can't actually find it through Google. You have to know the URL. It's just hard to find in Google, because there's no text here. See, it's just this URL, scs.ryerson.ca, and then this stuff in there, and basically this is exactly what we're doing.

But visualize. So here you need to draw a number. So let's say I draw number four and this tool will put the number four here. That's your image in our first step. Then this is the convolution step. Right. And this is the pooling step. And pooling, by the way, is also called downsampling. So pooling and downsampling are the same thing, so you can see it's applied convolution, then it's applied pooling and you can see how it exactly works. So you can see what kind of convolutions it has applied or what kind of filters it applied, what they look like.

You can see what features is looking out for and then it's applying, pooling. So it's reducing the size. And you can see here that this is important. Right? So you can see that this is the convolved image and this is the pooled image. And you can still see the same features. It's just less information, but the same features. Right. The features are preserved. That's the important part. And moreover, if, you know, if our four was a bit, kind of like, rotated a bit to the side, it would still be able to pick up very similar pooled layers.

And then after that, it's got more layers. We haven't talked about that yet. So then it's got another convolutional layer here, which we actually won't have. And then it has another pool layer, but is basically just repeating that same process. And then after that, this is what we're going to be talking further down in the course is got the fully connected layers and so on. But you can definitely play around with that. So if I delete that you like if I draw a seven, you'll see that it actually tells you the guesses.

It guesses that this is a seven. And the second guess, the second likelihood is a three. So you can draw it some some challenging things and see if it can pick them up. So let's say if I draw something that looks like a zero, but it's not a finished zero, will it pick it up? No, this time didn't pick it up. It looks like a nine to it. What if I kind of like finish it like that? It now thinks it's a zero or a nine. And you can see over there what's lighting up the zero or the nine.

But we'll talk about that part further down. There's one more, let's say, eight. I think it's pretty hard for this. No, it picked up an eight. So you can see that goes into an eight. And then like after that, it stops being recognizable, it stops making sense to us humans. Right. These features that it's working with. But at the same time, it is correctly recognizing that it's an eight. Yeah. So definitely play around with that. You can draw a smiley face, see what happens then.

Looks like a three to this to this tool, because the tool is obviously trained up only on digits from zero to nine, so it has to recognize something out of those, and it recognizes a three is like in life when you when you see something like a type of fruit that you've never seen before, like a custard apple or something. And you think that it's like it's it's a pear because you've never actually seen one before. You don't know what to classify it as.

Same thing here. So it hasn't actually trained on the smiley faces. And that's why it thinks it's a three. So there you go. It's a very powerful, powerful tool. It'll be helpful for you to play around with it. Actually, when you put your mouse over a pixel pixel, it shows you where the feature detector was to pick up that pixel so you can see where there's this pixels coming from. And also so you can see how the filter was kind of like going through the image.

Exactly how we talked about it, of course. And here you can see you can see the pooling. You can see that the pooling is done with a little square, size of two by two. And you can see that it's it's a stride of two as well, just as we discussed in today's tutorial. So there you go. Have a play around with that. And I hope you enjoyed today's session. I look forward to seeing you next time. And until then, enjoy deep learning.

006 Step 3 - Flattening_en
==========================

![546.png](./images/546.png)
![547.png](./images/547.png)
![548.png](./images/548.png)
![549.png](./images/549.png)
![550.png](./images/550.png)
![551.png](./images/551.png)

Hello and welcome back to the course on Deep Learning, I hope you're tracking along with these intuition tutorials just fine and that you had a chance to play around with everything we've learned so far. And today we're talking about flattening. And the good news is that this is a very simple step and this tutorial is going to be very quick, and then we'll be able to move on to the next interesting things. All right. So we so far we've got the pooled layer, pooled feature map, and that is after we apply the convolution operation to our image and then we apply pooling to the result of the convolution, to the convolved image.

And so what are we going to do with this pooled feature map? Well, we're going to take it and we're going to flatten it into a column. So basically, just take the numbers row by row and put them into this one long column. And the reason for that is because we want to later input this into an artificial neural network for further processing. So this is what it looks like when you have many pooling layers or you have the pooling layers with many pooled feature maps, and then you flatten them.

So you put them into this one long column sequentially, one after the other, and you get one huge vector of inputs for an artificial neural network. And so to sum all of this up, we've got an input image. We apply a convolution layer and let's not forget the ReLU or rectified rectified linear units function that we apply after the convolutional layer as well. And then we apply pooling and then we flatten everything into a long vector, which will be our input layer for an artificial neural network and exactly how that works.

We'll find out in the next tutorial. Hope you enjoyed today's session. And I look forward to seeing you next time. Until then, enjoy deep learning.

007 Step 4 - Full Connection_en
===============================

![552.png](./images/552.png)
![553.png](./images/553.png)
![554.png](./images/554.png)
![555.png](./images/555.png)
![556.png](./images/556.png)
![557.png](./images/557.png)
![558.png](./images/558.png)
![559.png](./images/559.png)
![560.png](./images/560.png)
![561.png](./images/561.png)
![562.png](./images/562.png)
![563.png](./images/563.png)
![564.png](./images/564.png)
![565.png](./images/565.png)
![566.png](./images/566.png)
![567.png](./images/567.png)
![568.png](./images/568.png)

Hello and welcome back to the course on Deep Learning today, we're finally at step number four, full connection. So what is this step all about? Well, in this step, we're adding a whole artificial neural network to our convolutional neural network. So to all of the things that we've done so far, which are convolution pooling and flattening, now we're adding a whole new ANN on the back of that. How intense is that? That is just that is something that is definitely something.

And so here we've got the input layer. We've got a fully connected layer and an output layer. And by the way, the fully connected layer in artificial neural networks, we used to call them hidden layers and here we call them fully connected layers because they are hidden layers. But at the same time they're a more specific type of hidden layers. There are fully connected layer in artificial neural networks. Hidden layers don't have to be fully connected, whereas in convolutional neural networks, we're going to be using fully connected layers.

And that's why they're generally called fully connected layers. And so basically that whole column or vector of outputs that we have after the flattening, we're passing it into the input layer here. We've got a very simplified example just for illustration purposes and what the main purpose of the artificial neural network is, is to combine our features into more attributes that predict the classes even better. So we already in our vector of outputs, in the flattened result from what we've already done,

We have some features encoded in the numbers in that vector and they can already do probably a pretty good job at predicting what class we're looking at, whether it's a dog or a cat or whether it's a tumor or not, a tumor and so on. But at the same time, we know that we have this structure called artificial neural network, which is designed, which which has a purpose of dealing with attributes and coming up or dealing with features and coming up with new attributes and combining attributes together to even better predict things that we're trying to predict.

And we know that from the previous parts. So why not leverage that? And that's exactly what the plan here is. So how about we pass on those values into an artificial neural network and let it even further optimize everything that we're doing? And so that's what we're going to be doing. But let's look at a more realistic example, because this one is a bit too simple. So here we've got a better looking artificial neural network where we have five attributes on the inputs then we have the first fully connected layer, where we have six neurons, in the second fully connected layer, we have eight neurons and then we have two outputs, one for dog and one for cat.

And so an important thing to talk of for us to talk about here is that why do we have two outputs? We are kind of used to having only one output in our artificial neural networks. Well, one output is for when you're predicting a numerical value, when you're when you're running a regression type of problem, but when you're doing classification, you need an output per class, except for the exception is when you have just two classes, like we have two classes here, a dog and cat.

And we could have just done one output and made it a binary output and said one is a dog and zero is a cat. And that would have worked totally fine. And actually, in fact, you'll see Hadelin do that in the practical tutorials and that's how they'll be structured. But at the same time, if you have more than two categories, for instance, dogs, cats and birds, then you have to have a neuron per every category. And that's why we're going to practice with two categories in this example so that we know what to expect if we ever have more than two categories and so what's going to be happening here?

So we've already done all the groundwork. We've done the convolution, we've done the pooling and the flattening. And now the information is going to go through the artificial neural network. So let's have a look at how that all happens. There is information going through from the very start, from the moment when the image is processed and convolved, then pooled, flattened, and then through artificial neural networks, all four steps. And then a prediction is made.

And we'll see how this happens in a moment. We'll be very, very interesting. But for now, let's just say a prediction is made and for instance, 80 percent that it's a dog, but it turns out to be a cat and then an error is calculated. A well, what we used to call a cost function in a artificial neural network. And we use the means squared error there and in convolutional neural networks it's called a loss function. And we use a cross entropy function for that.

And we'll talk about cross entropy and squared errors. In a separate tutorial and how all that happens, but for now, let's just say we have a loss type of function which tells us how well our network is performing and we're trying to optimize, or minimize, that function to optimize our network. So we the errors calculated and then it's back propagated through the network, just like we had in artificial neural networks, is back propagated. And some things are adjusted in the network to help optimize the performance and the things that are adjusted are, as usual, the weights in the artificial neural network, parts of the blue lines that you see here, the synapses.

Then also another thing that is adjusted is the feature detectors. So we know that we're looking for features, but what if we're looking for the wrong features? What if this didn't work out because the features are incorrect? And so the feature detectors, those remember those little matrices that we had? That's the three by three matrices. They are adjusted so that maybe next time it'll be better and let's see what happens type of thing. And but of course, it's all done with a lot of science in the background of a lot of math.

And it's all done through gradient descent with back propagation. So it's all it's all not just random perturbations. It's actually very thought through how it's done. But nevertheless, the feature detectors are adjusted, the weights are adjusted, and this whole process happens again and then again, the errors, back propagation. And this keeps going on and on and on. And that's how our network is optimized. That's how our network trains on the data.

So the an important, important thing here is that the data goes through the whole network from the very start to the very end. Then the errors compared, the errors calculated, and then it's back propagated. So same story as with artificial neural networks just a bit longer because of the first three steps that we already had. And now let's have a look at the the really interesting part. How do these two classes work because or how do these two output neurons work?

Because before we've always kind of had one output neuron. What happens when we have two? How does how does a situation of classification of images play out? Well, let's start with the top neuron. First, we're going to start with the dog. The main purpose, what we need to do first is we need to understand what weights to assign to all of these synapses that connect to the dog so that we know which of the previous neurons are actually important for the dog.

And let's see how that is done. So let's say hypothetically, we've got these numbers in our previous layer in the final fully connected layer. And again, these numbers can be absolutely anything. They don't have to be that they can be any numbers. But just for argument's sake, we're going to agree that we are looking specifically at numbers between zero and one. So it's easier for us to argue these things and understand. And one means that that neuron was very confident that it found a certain feature.

And zero is going to mean that that neuron didn't find a feature is looking for. So because at the end of the day, these neurons are like anything else on this left side is just looking at features at an image. This is already very, very processed. But still it's detecting a certain feature, a combination of features on the image. Right before we in the convolve step, we had kind of recognizable features; in the pool step They're less recognizable.

Then they become even less recognizable, visible in the flattened image, and then they get combined and so on. But nevertheless, this we're talking about here, certain features that are present in the image, or their combinations. And one, which has been passed, and this is important, has been passed to both the dog and the cat at the same time, to both the output neurons. So one means that for us, for our argument, it means that this neuron is firing up, it's really rapidly detecting that feature that, you know, might be an eyebrow.

It might be detecting this eyebrow for again, for simplicity's sake is detecting this eyebrow and is communicating that to the dog neuron, to the cat neuron saying I can see an eyebrow, I can see an eyebrow, and then it's up to the dog and the cat neuron to understand what that means for them. Right. And so in this case, which neurons are firing up? These three neurons are firing up the eyebrow. And let's say the nose is saying, I can see I can see a big nose and I can see floppy ears.

So and it's saying that to the dog and to the cat and then what? The dog. And then what happens is we know that this is a dog. So the dog neuron knows that. The answer is it is actually a dog, because at the end we're comparing to the picture or to the label on the picture and we know the dog. So basically the dog neurons are going to say, aha, so I should be triggered in this case. So these are my neurons; this signal that they're sending to both, to me, the dog, and the cat, is actually an indication for me that it is a dog.

And throughout these lots and lots and lots of iterations of this happens, many times the dog will learn that these neurons do indeed fire up when the feature belongs to a dog. On the other hand, the cat neuron will know that it's not a cat and it will know that this feature is firing up, and this neuron is telling me it can see floppy ears, floppy ears, floppy ears, but at the same time, it's not a cat. So basically, to me, that's a signal that I should ignore this neuron like.

And the more that happens, the more the cat neuron is going to ignore this neuron about the floppy ears. And so basically that's how, through lots and lots of iterations if this happens often. So this is just one example. But if this happens often, it'll be a one, maybe zero point eight, zero point nine, maybe sometimes it won't fire. But overall, on average, this neuron is lighting up very often when it is indeed a dog. The dog neuron will start attributing higher importance to this neuron.

And so there we go. That's that's how we're going to signify it. We're going to say that these three neurons, through this iterative process with with many, many, many, many samples and many, many epochs, remember, a sample is a row in your dataset. An epoch is when you go through your whole dataset again and again and again. There are lots and lots of iterations. This dog neuron learned that this eyebrow neuron and this big nose neuron and this floppy ear neuron, they all seem to really contribute very well to the classification of what it's looking for and which is a dog.

So that's how it works. And again, these ears and nose and eyebrows, those are very, very approximate or very far fetched examples, because by this stage in this whole convolution convolutional neural network, it is a completely unrecognizable what they're looking for. But at the same time, it is something in the features of dogs or cats or whatever you're classifying. And then so let's move on to the next one. Now we're going to look at the cat neuron.

But these we're going to remember that these weights are you know, they have we've sorted out the dog. So the dog is kind of like pretty much ignoring all these other neurons, one, two, three, four or five. But it's really paying attention to what these three neurons are saying now. What is the cat listening to? Well, whenever it is actually a cat, right. This is this is an example of a situation when it's actually a cat. So you'll see that this these neurons, zero point nine zero point nine and one, they're saying something.

They're saying something to both the dog and the cats. And this is, again, important to remember. So this output signal goes both ways. It's the same, right? It's it's saying one to the dog saying one, to the cat. But then it's up to the dog and the cat to decide to whether to take into account that signal and learn from it or not. And both the dog and the cat can see that this is a photo. I should have put a photo of a cat here, but basically imagine a photo of a cat.

Both the dog and the cat can see that this is actually a cat. So basically the dog is like, oh, OK. So these whiskers and these pointy triangle ears and this small size, I guess, or I don't know. Oh, maybe these this time, you know how cats have these things in their eyes. Their eyes are like little. They're not circles, they're lines or something like cat eyes. Basically these cat eyes, they're definitely not working for me. They're not helping me out predict because every time these neurons light up, the prediction is not what I'm looking for.

On the other hand, the cat is like, hmm, that's interesting. Every time these this one lights up it or most of the time it lights up. It matches my expectation. It matches what I'm looking for. OK, I'm going to listen to this guy more than this one, this one same thing. Every time it lights up or most of the times it lights up. I happen to get a good I happen to be rewarded for my prediction because I get it right. It's a cat. OK, so I'm going to listen to him more.

You know, this one useless to me because he's not actually, you know, like he's he's not even lighting up. It's a cat, but it's he's not lighting up. So the opposite is happening. And this one as well, it's a cat, but he's not lighting up. So I'm not going to listen to him. But this one, when he when what is this? The eyes, the cat eyes light up. We can see I can see that it's a cat. It matches most of the time. So I'm going to learn from that. And I'm going to listen to these three guys more often than not.

And so basically, the cat is listening to these three and it's ignoring the other five. And that is how these final neurons learn which neurons in the final fully connected layer to listen to. So the output neurons learn which of the fully or which of the final fully connected. They're neuron's to listen to, and that's how they understand basically that's how the features are propagated through the network and conveyed to the output. And so even though these features, of course, don't have that much meaning to them, like floppy ears or whiskers, at the same time, they do have some distinctive they are a distinctive feature of that specific class.

And that's how the network is trained, because we also during remember, during the back propagation process, we also adjust the feature detectors. So if a feature is useless to the output, is going to is going to probably be disregarded because this doesn't happen over one or two iterations. This happens through thousands and thousands of iterations. So with time, a feature that is useless to the network is going to be disregarded and replaced with features useful.

And so at the end of the day, in this final layer of neurons, you are likely to have lots of features or combinations of features from the image that are indeed representative or descriptive of dogs and cats. And so then once your network is trained up, then this is how it's applied. So this is the next step, like we've already trained up our network. What happens when this network is applied? So let's say we pass on an image of a dog.

The values are propagated through a network. We get certain values. And so this time the dog and the cat neurons don't know. They don't have the image of the dog here. They don't know that it's a dog or a cat. They have no idea what it is. But they have learned to listen to what is being shown here. They have learned to listen to the dog and listens to these three neurons. The cat neuron listens to these three. And so the dog neuron looks at one, two, three and says, oh, these are pretty high.

So my probability is going to be high that it's the dog. The cat neuron looks at these three and says, OK, these this one is pretty high, but these are pretty low. Interesting. So my probability is going to be zero point zero five and and then and that's and that's where you get your prediction. So then your first choice for this neural network is a dog. Second choice is cat. And that's pretty much it. So the answer is dog. And same thing happens when you pass an image of a cat, you get new values and you can see that even though this one is higher, these ones are low.

And for the cat, this one's higher, this one's higher, and this one's a bit low. So the probability here might not be as great as previously. But still, you can see that it's a cat of 79 percent. And so therefore the neural network is going to vote that it's a cat. And so basically all the neural network is going to conclude that it's a cat. Voting is a term that is used for these guys. So these neurons in the final fully connected layer, they get to vote and these are their votes.

And again, we are just for argument's sake, putting values between zero and one here. These could be any values, but they get to vote and then these weights are the importance of their vote. So this is these these purple weights are how the dog neuron views their votes, how much importance it assigns to these neurons and to those votes. And this is how much importance the cat neuron assigns to these votes, are the votes of these neurons. And so these neurons vote the dog in the cats based on their learned weights.

They decide who to listen to and then they make their predictions and then the whole neural network concludes that this is, in this case, a cat. And then that's and then that's your conclusion. And that's how you get images like this where you have a cheetah and then you have a cheetah class with, you know, like a high probability. So this is, you know, the probability that the network has predicted, and these are low, but they still exist, because there's still kind of like a small chance; other neurons are also listening to their voters.

And they're saying, oh, maybe it's actually a leopard and the bullet train, very, very probable. Here, scissors. You know, this one, hand glass, was a very close second, and then frying pan, stethoscope, because you could see, like, these guys, this neuron, the scissors neuron, the output scissors neuron, listened to its voters, and it had the predominant vote overall, but then the hand glass had a good outcome as well. So there we go. That's how the full connection works and how this is all how this all plays out together.

I hope you enjoyed today's tutorial. We're going to summarize all of this in the summary as well. And I'll see you next time. Until then, enjoy deep learning.

008 Summary_en
==============

![569.png](./images/569.png)
![570.png](./images/570.png)
![571.png](./images/571.png)

Hello and welcome back to the course on a deep learning, so we've learned quite a lot in this section of the course. Let's summarize what we've talked about. All right. So here we go. We started with an input image to which we applied multiple different feature detectors or also called filters to create these feature maps. And this comprises our convolutional layer. Then on top of that layer, we applied the ReLU, or rectified linear unit, to remove any linearity or increase non-linearity in our images.

Then we applied a pooling layer to our convolutional layer. So from every single feature map, we created a pooled feature map and basically the pooling layer has lots of advantages. The main purpose of the pooling layer is to make sure that we have spatial invariance in our images. So basically, if something tilts or twists or is a bit different to the ideal scenario, then we can still pick up that feature. Plus, pooling significantly reduces the size of our images.

Also, pooling helps with avoiding any kind of overfitting of our data or of our model to the data because it just simply gets rid of a lot of that data. But at the same time, pooling preserves the main features that we are after. Just because the way it's structured and the pooling we used was max pooling, then we flattened all of the pooled images into one long vector or column of all of these values, and we input that into an artificial neural network.

And that was step three flattening. And step four is the fully connected artificial neural network where all of these features are processed through a network. And then we have this final fully connected layer, which performs the voting towards the classes that we're after. And then all of this is trained through a forward propagation and back propagation process and lots of lots of iterations and epochs. And in the end, we have a very well defined neural network.

And the important another important thing is not only the weights are trained in artificial neural network part, but also the feature detectors are trained and adjusted in that same gradient descent process. And that allows us to come up with the best feature maps. And in the end we get a fully trained, convolutional neural network which can recognize images and classify them. So there we go. That's how convolutional neural networks work. And now you should be totally comfortable with this concept and ready to proceed to the practical applications.

If you'd like to do some additional reading, then there's a great blog by Adit Deshpande from 2016. You can see the link over there at the bottom. So the blog is called The 9 Deep Learning Papers You Need to Know About (Understanding CNNs Part 3). And this blog actually gives you a short overview of nine different CNNs that have been created by people like Yann LeCun and others, which you can then go ahead and study further. So there will be a lot of new things that will be totally new to you and that you will have to get your head around.

But just keep this blog in mind or these nine papers in mind. And even if you're not ready to go through them right now, maybe after the practical tutorials, maybe after you do some additional training in the space of deep learning, slowly, you can then reference these works. And ideally, I think you will get a lot of value through looking through other people's neural networks and how they structured their convolutional nets. And that will help you understand what are the best practices and why people did certain things in a certain way.

And that will help you with your architecture of neural networks, because neural networks and convolutional neural networks are not an exception. They are like an architecture challenge. You have to come up with a idea and then structure it and then adjusted and tweak it to get the best possible design and the best possible and optimal performance. So there we go. That's us for today. I hope you enjoyed today's tutorial and this whole section. And I look forward to seeing you next time.

Until then, enjoy deep learning.

009 Softmax & Cross-Entropy_en
==============================

![572.png](./images/572.png)
![573.png](./images/573.png)
![574.png](./images/574.png)
![575.png](./images/575.png)
![576.png](./images/576.png)
![577.png](./images/577.png)
![578.png](./images/578.png)
![579.png](./images/579.png)
![580.png](./images/580.png)
![581.png](./images/581.png)
![582.png](./images/582.png)
![583.png](./images/583.png)
![584.png](./images/584.png)
![585.png](./images/585.png)
![586.png](./images/586.png)
![587.png](./images/587.png)
![588.png](./images/588.png)
![589.png](./images/589.png)

Hello and welcome back to the course on Deep Learning. This is an additional tutorial to talk about the softmax and cross entropy functions. It is not 100 percent necessary in order for you to go through all of the parts that we've been through in the main part of this section where we're talking about the convolutional neural networks. But at the same time, I thought it would be a good addition to your bag of knowledge and skill set. So let's go ahead and dig into these functions.

So to start off with, what we have here is the convolutional neural network that we built in the main part of the section. And then at the end, it pops out some probabilities for zero point ninety five for a dog and zero point zero five or five percent for a cat, given that photo in the left as an input. This is after the training has been conducted. This is actually it's running and it's classifying a certain image. And so the question here is how come these two values add up to one?

Because as far as we know, from everything I've learned about artificial neural networks, there is nothing to say that these two final neurons are connected between each other. So how would they know what the value of the how to each one of them know what the value of the other one is and how would they know to add their values up to one? Well, the answer is they wouldn't in the classic version of artificial neural network. And the only way that they do is because we introduce a special function called the softmax function in order to help us out of the situation.

So normally what would happen is the dog and cat neurons would have any kind of real values that they don't have to be they don't have to add up to one. But then we would apply the softmax function, which is written up over there at the top, and that would bring these values to be between zero and one, and it would make them add up to one. And to quote Wikipedia, the softmax function or the normalized exponential function is a generalization of the logistic function that quote unquote squashes a K-dimensional vector of arbitrary real values to a K dimensional vector of real values in the range of zero to one that add up to one.

So basically it does exactly what we want. It brings these values to be between zero and one and makes sure that they add up to one. And the way it works is that the way that is this is possible is that because at the bottom over here you can see that there's a summation. So it takes the exponent and puts it to the power of z and adds it up across all of your classes, all of these values. And so that's your normalization happening right there.

So that's how the softmax function works. And it makes sense to introduce the softmax function into convolutional neural networks, because how strange would it be if you had a possible class of a dog and a cat and for the dog class you had probability of 80 percent, and for the cat class, you had a probability of 45 percent. It just doesn't make sense like that. And therefore, it's much better when you introduce the softmax function and that's what you'll find happening most of the time in convolutional neural networks.

Now, the other thing is that the softmax function comes hand in hand with something called the cross entropy function, and it's a very handy thing for us. So let's first look at the formula. This is what the cross entropy function looks like. We're actually going to be using a different calculation are going to be using this representation of the cross entropy. But the results are basically the same. This is just easier to calculate. And what I know, this might sound very unrelated to anything right now, just formulas on your screen, but there will be some additional recommended reading at the end of this section.

So don't worry if you're not picking up on the math, like if if we haven't explained the math right now. But the point here is that what is cross entropy? Well, cross entropy function: Remember how we previously in artificial neural networks, we had a function called the mean squared error function, which we used as the cost function for assessing our network performance. And our goal was to minimize the MSE in order to optimize our network performance.

Well, that was our cost function then. They're there and in convolutional neural networks we can still use MSE. But a better option in convolutional neural networks after you apply the softmax function turns out to be the cross entropy function. And in convolutional neural networks, when you apply the cross entropy function, it's not called the cost function anymore. It's called the loss function. And they're very similar. They're just little terminological differences and like little a bit different and what they mean.

But for our purposes, it's pretty much the same thing and. What happens is the loss function is, again, something that we want to minimize in order to maximize the performance of our network. So let's have a look at a quick example on how of how this function can be applied. So let's say we've put an image of a dog into the network, the predicted value for dog zero point nine. And this is during the training. So we know that. We know the label that is a dog.

So the predictive value, zero point nine, the predictive value for cat is zero point one. Then here we have the label so we know it's a dog because this is training and one for dog, zero for cat. And so in this case, you need to use. You need to plug these numbers into your formula for the cross entropy. So how you do it is the values on the left going to the variable q, the one that is under the logarithm, in the on the right side and the values from the right would go into P.

And so it's important to remember which one goes there where, because if you get them wrong, you don't want to be taking a logarithm from a from a zero value and [unclear] So you just want to plug them in, make sure you plug them into the correct places and then you basically add that up. So that's how the cross entropy works. And we'll look at a actually right now, which is going to look at a specific Step-By-Step example of applying this function in real life.

And it'll kind of make make more sense what cross entropy is. And it'll be less like my goal in this tutorial is to make you more comfortable with cross entropy because it can sound very convoluted and no pun intended. It can like convolutional neural networks and it can sound very complex and scary, but it's not that's that's the point. So let's go ahead and apply it just so we know that it's not scary. So here's neural net. And also this will explain why we're doing this, why we're looking at different loss functions.

So neural network like neural network to let's say we have two neural networks and then we pass an image of a dog and we know that this is a dog and not a cat. And then we have another image of a cat, this time, and it's a cat, not a dog. And here we have a weird looking animal, which is in fact a dog, not a cat, if you look very closely. So we want to see what our neural networks will predict. In the first case, neural network one 90 percent.

Dog 10 percent cats. Correct. Neural network number two, 60 percent dog 40 percent cat still correct. Worse, but correct. Second option, first neural network 10 percent cat dog 90 percent cats. Correct. Neural network number two 30 percent dog 70 percent cat worse but still correct. And then finally, neural network one in an image three neural network one 40 percent dog 60 percent cat incorrect neural network number two 10 percent dog 90 percent cat incorrect and worse.

So the key here is that even though both networks got it wrong in the last one, through all three images, neural network one was outperforming neural network two. So even in the last case, it was very it had a it gave dog like a 40 percent chance as opposed to neural network two, which only gave dog a 10 percent chance. No neural network one is outperforming across the board when compared to neural network two. And so now we're going to look at the functions that they can measure, performance that we've kind of talked about already.

So let's put these into a table. So there's a neural network, one, you have the wrong number. So that's the image number. And then for image one, you have what it predicted, 90 percent dog, 10 percent cat. So there's the hat variables and then you have the actual values. So dog. Correct, cat incorrect. Same thing for image number two and same thing for image number three and same for neural network. Number two, so dogs 60 percent. Cats 40 percent in the first image.

That's what it predicted. The correct answer is dog, not a cat and so on. And so now let's see what errors we can actually get. So what errors we can calculate to estimate the performance and monitor the performance of our networks. So one type of error is called the classification error. And that is basically just asking you, did you get it right or not, regardless of the probabilities, is just did you get it right or did you not get it right? So in both cases, for both neural networks, each of them, they got one or so.

This is how many they got wrong. So they got one out of three wrong. So a 33 percent error rate for neural network one and 33 percent error rate for neural network two. Basically, from this standpoint, both neural networks perform at the same level. But we know that's not true. We know that neural network one is outperforming neural network two. That's why a classification error is not a good measure, especially for the purposes of back propagation, mean squared error different.

And by the way, I did these calculations in Excel. I just didn't want to bore you with them. But you can totally just sit down and do them on a paper or in Excel. These are very straightforward calculations. Just basically take the sum of squared errors and then just take the average across your across your observations, and that's pretty much it. So for neural network one you get twenty five percent for neural network. Two, you get seventy one percent.

Error rate. So, as you can see, this one is more accurate, it's telling us that neural net one has a much lower error rate than neural network two and then cross entropy again. We've seen the formula. You can also calculate this. This is actually even easier to calculate than the mean squared error. Cross entropy gives you 38 percent for neural network one and one point zero six for neural network two. So you can see the results are a bit different when you look at them like that.

When you look at, you know, the mean squared error and cross entropy, the question of why would you use cross entropy over mean squared error isn't just about the kind of like the numbers at this, but this these calculations were just to show you that this is all it's all doable. You can just do it on a paper. It's it's not it is a not very intense mathematics. These are pretty simple, straightforward things. But the question of why would you use cross entropy over mean squared error?

It's a very, very good question to ask. I'm glad you asked that. The answer to that, like there's several advantages of cross entropy over mean squared error, which are not obvious. And so I'll I'll mention a couple, but then I'll I'll let you know where you can find out more. So one of them is that if if, for instance, you're at the very start of your back propagation, your output value is very, very, very, very tiny, very tiny. So it's much smaller than the actual value that you want.

Then at the very start, the gradient in your gradient descent will be very, very low. And you it won't be enough. It'll be very hard for the neural network to actually start doing something and start moving around and start adjusting those weights and start moving, start actually moving in the right direction. Whereas when you use something like the cross entropy because it's got that logarithm in it, it actually helps the network assess even a small error like that and do something about it.

Here's how to think about it. So let's say in again, this is very and in very intuitive approach. There's there's there's going to be a link to the mathematics and you can derive these things through the mathematics in more detail. But a very intuitive approach. Let's say your like your outcome that you want is is one. And right now you are at one one millionth of one to zero point zero zero zero zero zero one. And then you improve next time you improve your outcome from from one millionth to one thousandth.

And in terms of if you calculate the squared error, you just subtracting one from the other or basically in each case your in the square, and you'll see that the squared errors when you compare one case versus other, it didn't change that much. You didn't improve your network that much when you're looking at the mean squared error. But if you're looking at the cross entropy, because you're taking a logarithm and then you're comparing the two dividing one by the other, you will see that you have actually improved your network significantly.

So you that that jump from one millionth to one thousandth in mean squared error terms will be very low. It will be insignificant and it won't it won't guide your gradient descent process or your back propagation in the right direction. It will it will guide it in the right direction, but it'll be like a very slow guidance. It won't have enough power. Whereas if you do cross entropy, cross entropy will understand that even though these are very small adjustments that are just, you know, making a tiny change in absolute terms, in relative terms, it's a huge improvement.

And we are definitely going in the right direction. Let's keep going that way. So cross entropy will help your neural network get to the right, gets to the optimal state. It's a better way for the neural network to get to get it to an optimal state. But bear in mind that this only works cross entropy is the preferred method only for classification. So if you're talking about things like regression, like which we had in artificial neural networks, then you would rather go with mean squared error, whereas cross entropy is better for classification.

And again, it has to do with the fact that we're using softmax function. So that's a kind of intuitive explanation of that. A good place to learn a bit more about that. If you're really interested in, you know, why are we using cross entropy versus mean squared error? Google a video by Geoffrey Hinton called the softmax output function, and he explains that. Very well, and, you know, being the godfather of deep learning, who can explain it better anyway.

And by the way, any video by Geoffrey Hinton is golden. He's just got a huge talent for explaining things anyway. So that's that's softmax and cross entropy. And I hope that gives you kind of like an intuitive understanding of what's going on here, but more importantly, that you're not put off by the term cross entropy because Hadelin will mention it in the practical tutorials. And I wanted to make sure that you're prepared for that. And it's it's just another way of calculating your loss function and another way of optimizing your network, which is specifically tailored to classification problems and therefore convolutional neural networks, and comes hand in hand with the softmax function.

So additional reading, if you'd like a light introduction into cross entropy, if you're interested in cross entropy a bit more. A good article to check out is called A Friendly Introduction to Cross Entropy Loss by Rob DiPietro, 2016. Here's the link below. Very, very nice. Very soft. Nothing. No super complex math. Good analogies, good examples using analogies of cars. And you look at cars and talks about information and bits and [unclear], and, you know, how would you record this?

How would you know that? It's it's a good article to have a look at and will give you a good overview of cross entropy. Like from an introductory standpoint, if you want to dig into the heavy math, like what you see here, then check out an article, or a blog, called How to Implement a Neural Network, Intermezzo 2. So intermezzo is like an intermediate thing, like an intermission in, you know, like when you go to a theater and you have like a break between the first part and the second part.

So because he's like going through all these steps and then he's like and then he says, I got to explain this first. And yeah. So that's why it's called intermezzo, as far as I understand. The article is by Peter Roelants, 2016 as well. So both are quite recent. And, you know, check out this if you would like to dig into the mathematics behind cross entropy, behind a softmax and cross entropy in this article, actually. So there we go. That's all there is to these two.

Hopefully I was able to add some additional clarity and good luck with that. It's it's going to be fun and enjoy the practical tutorials. I'll see you next time. Until then, enjoy deep learning.
