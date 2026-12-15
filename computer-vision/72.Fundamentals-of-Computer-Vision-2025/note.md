## 1 - Introduction

1 -Introduction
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

Hello, everybody. Hello and welcome to this course on Fundamentals of Computer Vision. In this course, we'll be looking at different types of logical, different types of digital image processing methods, such as arithmetic operations, under which we'll see digital image addition, digital image multiplication, and division, as well as addition. You'll get to know when to use all those operations. And then we'll go ahead and see logical operations, detailed image logical operations, and at this we'll see, we'll get to learn AND, OR, NOT, and XOR logical operations.

These logical operations are really helpful when you are combining two images and trying to get a resulting image, which can only be obtained through logical operations. And after doing logical operations, we'll go ahead and look at color thresholding, Color Segmentation, or color thresholding. We'll be looking at MATLAB's Color Thresholder app based on which we can use different types of color spaces such as RGB, HSV, and LAB color spaces to segment a specific color such as this orange as I have shown just now.

Then we'll also see how to convert from RGB to HSV, HSV to LAB, and we'll get the color profile of the image through a straight time to get the values of different colors based on which we can do the color segmentation. Apart from that, we'll also see how to deal with those images where you have lots of different colors and just want to specifically differentiate a single color with the great accuracy using RGB, HSV, and LAB color spaces. Finally, we'll get to know which one is more suitable for all the color segmentation tasks.

And then we'll look at edge detection. Under edge detection, we'll try to learn different algorithms that are used for edge detection, such as Sobel, Canny, Prewitt, LoG, and some of the other methods. As you can see, Sobel just shows the outline edge detection. It's just the outline edge detection of the specific shape, but Canny does the detailed edge detection of the shape. Likewise, sometimes it's not just enough to apply a specific algorithm, even though you are applying correct, even though you are applying a correct algorithm, but still you will not get the required edge detection.

You might not be able to remove the noise for using that method or you are not, your edges are not strong enough to see. So in such cases, we get the edge value based on which you are doing the detection and you will increase or decrease it. We'll get to learn how to do that as well in this course. That's really interesting. After doing edge detection methods, after doing edge detection, we'll move forward and we'll see linear and nonlinear filters. We'll see linear and nonlinear filters.

Under linear filters, we'll see Gaussian filter, average filter, and some of the other filters. Under nonlinear filters, we will see entropy filter, range filter, and standard deviation filter, and also Laplacian, which is a nonlinear filter. Alright, we will be using these filters sometimes to blur the image, and sometimes we will sharpen the edges of the image of the shapes. So it depends what you want to achieve and based on that you will select a specific filter.

Before learning about filters, we will look at convolution in detail. And then as discussed under nonlinear filters, we will be learning in detail about entropy and range filters. And right after that, we will look at histogram processing and log gamma transformations. Histogram processing is really useful and it's a very powerful tool to do the contrast enhancement and intensity distribution. So we'll do linear stretching of the histogram, we'll do histogram equalization and adaptive histogram equalization.

And then we'll look at log and gamma transformation. These are really useful if you are specifically dealing with X-ray images. And also sometimes it also works on specifically this, especially this gamma transformation really works well on any type of images and after, after learning about histogram processing and log gamma transformation, we'll also see as we have discussed already edge detection and we'll see as we have discussed, we'll see, we'll look at edge detection and object detection as well.

As I have already discussed, we'll use different kinds of methods, different kinds of algorithms, and logical as well as arithmetic operations to get the required result. Sometimes if we are doing edge detection, we need a different algorithm, and if we are doing object detection, we use a different method altogether. So we'll deep dive into those topics. Apart from that, we'll also learn basics of convolution and we'll also do texture segmentation using nonlinear filters.

As I've already said, that we'll be using entropy, range, and standard deviation filters. Those ones we'll be using for texture segmentation. Basically, so basically we are applying nonlinear filters. So basically we are applying nonlinear filters to do the texture segmentation, right? So we're also learning about the filters and also getting to know how to apply them. Right after that, we'll also learn about morphological operations such as dilation, erosion, opening and closing.

These are really powerful and really exciting to learn and it's fun to apply these on the images. We'll also learn how to remove noise by using lots of linear filters as well as nonlinear filters and then we'll also use morphological operations to remove the noise and the next thing we'll be looking at is Finding region, properties, and analysis. By learning this one, you'll be able to find out area, perimeter, centroid, bounding box, and lots of other properties of the connected components within the image.

This will take you to the next level, and I hope you'll be really enjoying these topics. So are you ready to take your skills to the next level? I hope you do, right? So enroll now to get started. Thank you.

## 2 - Arithmetic Operations

1 -Subtraction of Digital Images
================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/1.m')"`

![14.png](./images/14.png)
![15.png](./images/15.png)
![16.png](./images/16.png)

Hello, everybody. Welcome to this lecture on digital image subtraction. As you can see, I have used imread to read an image by providing the path of the image and then I've called it as image one. So once you get your image, let's see if you have successfully read the image by using imshow. If we can see the image properly then we have read it correctly. So let's go ahead and do imshow, image1, hit on run, close it. We have read the image1 successfully.

Now let's copy this image. Before that we have to convert this image to grayscale. We are converting this RGB image to RGB image to grayscale image and then we will display it again using imshow. Show, hit run. All right, we did it successfully. Now let's go ahead and copy this image. I'll call this image as image 2. The name of the copied image would be image 2. It will have the same dimensions, same size as that of the original image, image 1. Now we are trying to make some part of the image, all the pixels in the copied image would be the black pixels, black, the dark intensities, I mean the low intensities.

So what we are doing, trying to do, is we are selecting some area within the image to nothing but in the copied image and we are going to make it bright. That means we are going to make the intensity of this specific area equals to one. That means it's going to appear as white. OK, let's go ahead and see that using imshow. So in order to process this correctly, first of all, we have to convert this to double. As you can see there is a white square that has appeared in the top of the image.

I will try to analyze the pixels from which place to, from which point to which point we want the bright part, the white area using imtool. So if you see in this one you can see the intensity of the image and the XY coordinates. So the point where I'm pointing with my mouse arrow is 963, 1488. So it's almost like 1,000 on the X axis and 1,500 on the Y axis. So I'm just getting a rough idea that which specific area that I have to make it bright in the copied image.

So you'll get to understand why I'm making this bright square at the end of this lecture. Don't worry as of now. Just get to know how I'm making this specific square, the bright square in the copied image. These are the pixels that matter to me. That's why I'm making this as the bright square. Let's go ahead and run it. As you can see, this is what our bright square looks right now because last time it was on top of the image that it was a very small square.

Now we have got some idea how to make it using imtool. We have a rough estimation where it will appear if we use imtool. Alright, now comes the actual subtraction part of the digital images. So right now we have this copied image with the bright square in the middle of it. That is our image two. And we have the original image, image one. And we are subtracting both of these. We are subtracting image one. We are subtracting image two from image one. And let's see how the results will appear.

But before that we are going to do the subplot. So we'll display our original image first and then we'll display the subtracted image. Go ahead and give it a title. Image1, original image. I guess this is not our grayscale image. This is the original image. It should be a grayscale image I guess since we have converted it to grayscale. And we have also called it as image1 itself, right? So it should be a grayscale image. And our subplot 2 would be the copied image.

And we'll call it as modified image or modified, simply modified. And our third plot would show the difference between the images, the digital image subtraction. Let's just write the title, difference image. Let's go ahead and run it. Now, as expected, we haven't got our result. As you can see there, can you find out the reason, can you guess the reason why we haven't got any result? The difference image is simply a dark image, simply a blank image. We haven't got any output here.

Why that might have happened? Do you guys have any clue? It's just because we haven't done absolute difference. It was the direct difference. That's why we have received. Now you can see if you do absolute difference, you'll get the output like this. So that means by doing the digital image subtraction, if you have to select a region of interest, then you can create a white square or white area within the modified image and subtract it from the original image to get the region of interest which you want to process.

This might be very handy and useful when you have lots of noise in the image and you want to remove the noise from the image and you want to process only a specific part from the digital image, then these things will be very useful, this digital image subtraction will be very useful. Alright, thanks a lot for bearing with me in discussing this topic and I will see you in the next lecture. Thank you.

2 -Multiplication of Digital Images
===================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/2.m')"`


![17.png](./images/17.png)
![18.png](./images/18.png)
![19.png](./images/19.png)
![20.png](./images/20.png)
![21.png](./images/21.png)
![22.png](./images/22.png)
![23.png](./images/23.png)
![24.png](./images/24.png)
![25.png](./images/25.png)

Welcome back guys. This lecture will be discussing about multiplication for masking. For image multiplication as far as this image multiplication we use it to apply mask to images and then it also isolates the region of interest which in short we call it as ROI and generally we create a mask and then we have some original image with a mask. We multiply the image with mask to get the resulting image. Generally, multiplication is used in segmentation, region of interest extraction as we have talked about already, and then blending.

Segmentation, this topic will be, we'll see this in the upcoming lectures. But as of now, you should remember that multiplication is used for isolating region of interest in segmentation as well as in blending. Alright, you'll see some coding examples. As you can see here, I have done this but I just want to recreate this whole thing to explain you this concept. So basically just load an image from your system. I have this image. I'm just reading this image.

imread and then I'm converting it into a double data type double so that I can do the operations easily. Next, I'll create a mask, zeros. Okay, before that, I need to extract the size. So let's say rows, columns, channels equals to the size. This gives me the number of rows, number of columns and the channels information. Now I'm going to use this information to create my mask. Mask is equals to zeroes, rows, comma, columns. Now we can see both of these images.

So let's do imshow, in figure, imshow, mask. You can see that my first image is this one. Then I got this another image. This is my binary image with all zeros in it with the same size. As that of my cameraman image. Now we'll create a mask within that image. So let's say we are taking pixels from 50 all the way up to 150 and then pixels from 50 to some 200 and we'll equate it to 1. That means we are making this region as bright because we are equating it to one.

Now let's see it again. So we will see this image. Let's see. Now you can see that this is the cameraman image. This is my mask before I create this bright region within it. This is my actual mask. Now let's see what happens when we multiply these two images. This mask and then this image. So when I'm saying multiplication, we do the elementwise multiplication. So don't get confused. Let's give it a name for the result. For the multiplication image, let's call it as multiplication img equals to original image dot star because we are doing elementwise multiplication.

And then we will give our mask. Now again, figure, I'm sure. Sorry. Let's run this. Now you can see. So just now the thing that also we don't need that. Okay. So what we did just now is we have this image as an original image and then we have this next image as our mask. And then when we multiply these two images, we get only this specific part of this original image. So, this is called our region of interest. So, if you want to do some more operations on this specific area, then you can do it easily.

So, what we did just now by using multiplication is that we have done region of interest extraction. All right, I think it was easy to understand and it's pretty simple and direct. All right, and I'll see you in the next lecture. Thank you. If you remember in the starting of the lecture, we did this edge detection with two times of the threshold and we have got our result something like this where we are missing some of the edges. In order to overcome this, you can try reducing your threshold value.

So instead of doing two times, I'll do 1.5 times to show. See, now you are able to detect all of the edges. Since there is some little bit of noise, you can also reduce it by selecting the exact value. Like I did, my guess was 1.5. You can also try 1.4, 1.3 or 1.4, 1.5 or any other values. That will really help when getting rid of this noise. I hope this helped you a lot. Thank you.

3 -Addition of Digital Images
=============================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/3.m')"`


![26.png](./images/26.png)
![27.png](./images/27.png)
![28.png](./images/28.png)
![29.png](./images/29.png)

Hello everybody and welcome to this lecture on averaging of images as we have learnt some concept related to this topic in the previous lecture. Now we will be doing MATLAB coding to get much more, much better understanding of the concept. So let's try to do that in this one. First of all, we will read an image. We will call it as base image. All right. And then we'll also get to know the size of that image, you know, calculate or get the size. I won't say calculate, but because it's obvious that you just have to get it from the image.

So get the size. And then third thing is make some image where your addition of the two images is going to be stored. So we'll call it as some image. Alright. And then we have a loop. We're going to have a loop. And then we'll just do the average. Alright. So let's first declare read the base image original f of x comma y. Let's call it as original image and we will be reading it. Now it's always a good choice to convert this image into double. So I am into double.

That will help me a lot. And then to get the size, we should get rows, columns, and channels. So we will get the rows, columns, and channels. Now image size is equals to rows realize. That's what we will do now. Because when we add the noise, see, image with noise and then an original image without noise and we'll be storing it into some other variable and that variable we are calling it as some image. Alright. Some image is equals to zero size of now. We'll have the size same as the original image.

Before we move forward, let's comment this out. Otherwise we'll get an error. Before we move forward, we also have to declare total number of images. Let's call this time it as 10, right. N is equals to 10. K equals to 1 to 10. Now we can define noisy image as base image or original image plus 0.5 times generated image. This is generally called random Gaussian noise. So the more you have this coefficient, the more noise you will get. The lesser this coefficient, the lesser the noise you will get.

Alright, if you have any questions, please ask me. Now, this way we will utilize the sum image that we have defined before. Sum image is equal to sum image plus noisy image. And then we'll have an end here. So basically we are just calculating for each. Image, we will calculate the noisy image as well as sum. Now, we will do average image is equals to, so as we know already, average image will be sum divided by total number of images. We will do some plots, 1, 3, 1, because we will have 3 plots and that's why we are taking 1, 3.

And then I will show base image, I mean original image. We need some more plots. We'll just copy paste it down here. And we'll do the changes. 1, 3, 3, 2. imshow what we want to show this time. Noise image. Let's show noise image. Now we'll have another copy here. This will be 1, 3, 3. And then I will have imshow for, not for noise image, but for the sum or average image. The image, let me explain again. So we have just declared the total number of images and then original image, we read the user input using imread to get the original image and then we have calculated the rows, columns and channels for this image, original image 1 and then again image size is equals to rows and columns.

That's how we just calculated image size and then we are initializing the sum image with all zeros because it should not store any values and you should just get the addition of the original image plus the noise. So for that, we have this noisy image is equal to original image plus 0.5 times Gaussian random variable. Gaussian random noise. Next, we are just doing sum of the noisy image plus the empty sum image. Get the sum. Because this will be useful when we do the averaging.

So average image is equal to sum image divided by n. Now we are plotting here. So let's run this. Now here you can see we have this original image without any noise at all. And then here we have an original image along with lots of noise. It looks almost blurred. And then we have reduced just with 10 images. N equals to 10. We have reduced by doing the average by 10. We have reduced a lot of noise. And let's play around and see if we can reduce the entire noise or how far we can go.

So let's just make it to 50 and run again. Looks a little bit better but not exactly as the original image. Let's try to make it 100 and let's try it. It looks again better and the more you increase it, it gets better. That's all I had for image averaging because we have already gone through the theoretical part now after the coding using MATLAB. Let's go ahead and jump to the next one and I will see you there. Thank you.

## 3 - Logical operations on Digital Images

1 -Logical Operations on Digital Images
=======================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/4.m')"`

![30.png](./images/30.png)
![31.png](./images/31.png)
![32.png](./images/32.png)

We'll be learning about digital image, logical operations on digital images. So first of all, we'll take an image. Let's call it as image one. We'll create a synthetic image with all zeros. We'll have a size of 1000 to 1500. We'll have a second image with all ones with the same size, 1500. Alright, now we'll create a black spot on the white image and we'll create a dark spot and we'll create a white spot on the dark image and we'll create a dark spot on the white image.

Alright, so let's go ahead and do it. Image 1 and we'll have 100 to 200 to 200 and then we'll have 200 to 800. We'll equate it to 1. Next, we'll have an image 2. Let's say it starts from 100 to 800 and then 200 to 500. Let's say we'll equate it to 1. We'll equate it to 0 because in the second image, we have all 1s. That means the whole image is just a bright image, white. So we'll create a dark spot on it. To create a dark spot, we'll equate it to 0. Create a white spot, we'll equate it to 1.

Alright. Next, let's go ahead and see how imshow pair no I don't want to do imshow pair let's do figure imshow image one similarly we'll just copy this and paste it here just change your name run it you have two images figure one and figure two with this with the spots created so you can see this is my entire white image with the black spot created likewise I have this this whole image So this image is a black image. In that I have created a white spot, a white area, right?

Let's go ahead and do the logical operations. My white area in the dark spot was in the dark image was a little bit narrower. So let's try to do this. Now you can see that again. Run it. Now that looks good, right? Now I will do logical and operation. Operation is equals to image 1 and image 2. We have logical OR operation. Let's call it ROP image1, image2. Now we'll have the logical XOR operation. So let's call it as XOROP image1. For doing the logical XOR operation, we have to have this function, image1, image2.

We are using this XOR function for this one. Then we'll do the NOT operation, logical NOT for the first image. So we say NOT, logical NOT, time G1 is equals to image 1, NOT, time G2 is equals to image 2, then logical NOT. We'll view all of these images in montage and operation or operation XOR, NOT, time G1, G2. Alright, let's go ahead and run this. As you can see, we have got all the results here. This is our AND, logical AND, this is our logical OR. This is our logical XOR operation.

This is NOT for the image 1, logical NOT. This is logical NOT for the image 2. Alright, you want, you can view all of them individually as well. You'll understand it better. For example, let's go ahead and see in the command prompt type I'm show. You'll be able to see this. So take some, try to observe these images and see. How the resulting logical operation image changes as you change the logical operations. I think this was great. This was fun to learn.

I hope you are enjoying this lecture and I will see you in the next one. Thank you.

## 4 - Histogram Equalization

1 -Histogram equalization-1
===========================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/5.m')"`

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

Hello everybody. Welcome to this lecture on histogram equalization. In this lecture, we will be learning about histogram equalization. So first of all, let's get started with clc, clear all, and close all because it makes the workspace brand new. It will not have any variables coming from the previous executions. Right, now let's just read a new image using imread. Now, this is my image. You can run this now and show and g. Yeah, this is what is our image. We will be working on this to make the histogram equalization.

But first of all, let's plot histogram for this image without doing any histogram equalization. First of all, let's take two variables as hx and hy. And on the right side, just say hist. Now just do I double image and you'll have 256 points for the histogram, HY, HX, what color do you want? Green, two green. Let's just run this at this stage. This is what is our histogram. Now you can see it has low intensity, it's low intensity. Also it has some high intensity values.

They're not equally distributed and our image is not histogram equalized. This is a simple histogram. Now let's go ahead and do a normalized histogram because let me show you this again because you can see that you have this 10 power of 5 over here. This is simply kind of uncomfortable when you read this histogram. It should be very simple. So let's go ahead and do it. We are trying to make a normalized histogram. Normalized histogram. So for normalized histogram, we'll have height, width, and channels.

But we will divide, we will divide our image by the size by the height and width of the image. Get the normalized histogram. HY is equal to HY divided by H into W. Let's go ahead and plot it again. NHY, HX, let's say black, blue. Okay, let's say blue. Then run it. Guys, I did a small mistake here. Instead of doing this normalization on the HY, I need to do it on HX. And it should have this one over here. Let's go ahead and run it again. My bad. I need to change the variables.

Run it again. Now you can see that it's quite simple to read it and it doesn't have any 10 power 8 or something like that. It's very simple to read and very easy to understand. That was our normalized histogram. Now let's go ahead and do the histogram equalization. So let's call our histogram equalized image as IEQ. Now histEQ will do the histogram equalization of our image IMG. Now, now in order to get the histogram, what, just copy paste this whole thing instead after you copy paste the whole thing, you just have to change this image to IEQ and then change the variables.

Let's call it as, because this is a equalized image, let's call it as IEQ and then call it as HXE. Looks great. All right, let's go ahead and run it again. I think we got the histogram for the equalized image. This is the normalized histogram for the histogram equalization. Now let's go ahead and view our image. You can see it's equalized. Instead of seeing it like that, let's just see the difference between two images by showing both of them side by side.

You can see the clear difference between the two. Now you know how to do the histogram equalization and also how to plot the histogram, the custom histogram for any image and also you have also learned how to plot the normalized histogram of any image. I guess these things were very helpful to you. I hope you enjoyed this lecture and I'll see you in the next one with adaptive histogram equalization.

2 -Adaptive Histogram Equalization
==================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/6.m')"`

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

Hello, everybody. Welcome back to this lecture. In this lecture, we'll be learning about adaptive histogram equalization. We'll see how better it is and what's the difference between histogram equalization and adaptive histogram equalization. It is also called C-L-A-H-E. We'll see that when we do the Python version of this one. As of now, it leads to adaptive histogram equalization of MATLAB. Let's go ahead and read our image. imread. Read our NYC image.

Now, as we have done in the previous lecture, we'll do the same thing. We'll try to plot the histogram, simple histogram of this one. This is the way you will plot it. Let me comment it out here. Simple histogram of IMG. Now, let's go ahead and run it. We'll do the bar plot. YHXA. Run again. This is correct. We got the histogram for our image, simple histogram. But now we'll do the normalised histogram again. Normalised histogram. I don't think so. We need a normalised histogram right now.

But we'll do normalised histogram after we do the adaptive histogram. Alright. IADP, we'll call it as IADP for adaptive histogram equalisation of our image IMG. Once you do that, do the same simple histogram plot for So we are looking for adaptive histogram equalization. HX HYA is equal to histogram of M256. Now do bar plot, but we are also looking for histogram, we are also looking for normalized histogram of adaptive histogram equalized image. You need to know the size of this image and store the values in void hide channels.

Now hxa will be equals to hxa dot slash w into h bar plot of h by a hxa. Then let's go ahead and run this. There is some error in here. So before we do the histogram equalization of this image, This is the bar plot for the histogram. This is the normalized histogram for the adaptive equalized image. If you are also interested in comparing these images. So let's go ahead and see figure, figure, run. You should be able to see three histograms. So this is our first histogram, simple histogram, Without doing any histogram equalizations.

This is my histogram for adaptive equalized histogram. And this is my normalized adaptive equalized, adaptive histogram equalized image. This is normalized and this is just without doing normalization. So both will have the same plots, but instead of showing the y-axis in a difficult way, we are just making it very simple over here. Now you have got this. The next thing we might be interested in doing is do the comparison, show pair, MG, then IADP, then montage, run that.

Now you can see instead of comparing this with the colorful and then a grayscale image, what I will do is I will compare the two grayscale images and say that MG underscore create. Go ahead and run it. That integral semicolon there. Go ahead and run it. Now, if you observe it closely, you can see that these images have dark spots in here. The left side image has a dark spot over here and here and also here. But if you see on the right side image, it's much more better in terms of visualization, contrast, and brightness.

The actual difference between the adaptive histogram equalization and histogram equalization is that You will have the histogram equalization wherever it's needed. It will not do histogram equalization in each and every place. It's not ruining the view for the backward buildings as it has done if you simply do the histogram equalization. Let me show that as well in comparison. So for example, let me just copy this. Let me just copy this whole thing. So I'm not going to copy that.

What I'm trying to show you is I want to show you a histogram equalized image. Simple histogram equalized image. I'm not doing any adaptive equalization on that. So I want you to see the difference. My EQ. I don't need this. Let's do the montage. Go ahead and run it. You can see this is my actual grayscale image. The original image. This is my histogram equalized image. Hist EQ. Now this is my adaptive histogram equalized image. So which one is better? As you can see, in my second image, the view for the buildings behind in the last part of the image is totally like it's too much brightened.

You cannot see it properly. But if you see here in the adaptive histogram equalized image, it's clearly visible and it's not over brightened. It has done the equalization wherever it's needed. It's not done everywhere. Okay, I hope you understood the difference between the histogram equalization and adaptive histogram equalization. All right, I hope this lecture was fun for you and I'll see you in the next lecture. Thank you.

3 -Adaptive Histogram Equalization-CLAHE
========================================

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

All right, guys, welcome to this lecture. This lecture will be discussing histogram equalization, but this time we'll be looking at histogram equalization using Python. So let's see. Let's see how we can do that. First of all, let's import NumPy as np, then import cv2 as cv, import matplotlib.pyplot as plt. Now, we have to read our image. Let's call that image as img. CV.imread. Write the image path. Now, we are reading the image as a grayscale image. So, you have to write cv.IMREAD_GRAYSCALE for that.

That's important. You have to note on that. Now, we'll be plotting our histogram using this calcHist. We are calculating the histogram using calcHist. So, cv.calcHist. Pass in our image. Since our image is grayscale, that's why we are specifying 0, otherwise we can specify our color index, whatever, if it's RGB. We are not using any mask, that's why it's none. And if we need 256 bins, that's why 256. And our pixel range is 0 to 256. Alright, pixel range for our grayscale limit is 0 to 256.

Now, let's plot it using our matplotlib, plt.plot, list, let's specify a color, call it red, now plt.xlabel, pixelintensity.ylabel, frequency, c.title, grayscale, histogram, go, plt.show, this is what is responsible for showing the plot, I've got a histogram, like a lot of spaces. Let me get rid of this. There should be a comma here. Here we go. This is the, this is what is our grayscale histogram for this image. Let's see our image. plt.imshow. Oh my god.

So do wait key. Zero. As you can see, try to comment this out for a moment. It's being displayed since long back but just did not pop out so I was I was unable to see that, but it's right here, right? Oh, there's one more. Go back. So, if I do this, it's still there. Yes, still there. Now, I think I don't need this. I was just trying to show you which image I was talking about. Now, we'll do histogram equalization. So, for that, what we'll do is we'll write cv.equalizeHist, cv.equalizeHist, then for image, I have Img, we'll call it as histEQ, then let's display our equalized image, so equalized, wait, zero, cv.destroyAllWindows, and this is my equalized image, histogram equalized image, looks like something is fishy about this, windows, zero, spelling mistake, dash y, here you go, so as you have seen, this is my grayscale histogram, And I have my equalized image displayed this way.

So this is how you do in Python. Also, I'll be showing you how to do this using NumPy because you can plot your histogram for, alright, let's plot histogram equalized for cv.calcHist for my history equalized image. Basically everything else will be same. I'll just copy paste it. And then this will also be same. We just need to change our title and the color. Equalized. Now you can see this is the histogram. I need to change it here. That's why I'm getting the same histogram for both of the plots.

I just need to change my variable. So let's check it again. As you can see my histogram for this one. This is equalized histogram and this is my grayscale histogram for my the simple histogram plot and this is the histogram plot for my equalized image right now sometimes we do need to have okay let me just show you here as you can see you can see as we have already seen adaptive histogram in MATLAB by using that we were easily able to do The contrast adjustment over this area, instead of changing the brightness in the back of those buildings, we don't need any changes in the back here, in this region, so that's why we need to go for a different type of histogram, that is a different type of histogram equalization, that is adaptive histogram equalization.

So we call it contrast-limited-adaptive-histogram equalization, contrast-limited-adaptive-histogram equalization, right? For this one, we need to use the predefined function called cv.createCLAHE, that is contrast-limited-adaptive-histogram equalization, right? Let's do that. For this one again, we'll take a variable on the left side as "CLAHE", or you can take something else as well, "CLAHE", as I've been discussing about this before. So, what we are doing here is, we are just setting up clip limit as 2, tile grid size as 8x8, and then we are applying this "CLAHE", nothing but adaptive histogram equalization.

this image img that we have defined above as img here now we'll have to save it as a different so we'll say i'm right go ahead.jpg we're saving it as a different image okay let's see here as you can see we already have this image this is our output image after playing adaptive histogram as you can see here you can clearly see the buildings in the back and the The area in the front is also well-lit and is brightened. This is what adaptive histogram does.

There is a clear difference between adaptive histogram equalization and normally. See you guys in the next lecture.

## 5 - Linear Spatial Filters

1 -Convolution
==============

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/7.m')"`

![69.png](./images/69.png)
![70.png](./images/70.png)
![71.png](./images/71.png)
![72.png](./images/72.png)
![73.png](./images/73.png)
![74.png](./images/74.png)

Hello, everybody, and welcome to this lecture. We'll be learning about linear filters, actually, we have two types of filters under spatial filters. One is linear filters, linear spatial filters, and the second one is non-linear spatial filters. You'll be starting off with the linear spatial filters. Under this, we'll be discussing, first of all, we'll be discussing about convolution, and then we'll discuss this average filter, and then we'll be going forward with the next filter, that is Gaussian filter.

Alright, let's go ahead. So, average filter, before going along with this average filter, I just wanted to let you know that kernel size, generally there is a, okay, before even I say about kernel, I'll have to introduce you to this one. Let's say there is an image called F and it has these pixel values as 001 and 0000, four times zeros. I mean this is the image, the digital image F and this is our kernel W, 12428. For doing convolution we'll just rotate this kernel W by 180 degrees and it becomes 82421.

Alright, now we will start off with this position. Alignment as a first step of your convolution. And you will multiply by the elements to their respective pixel value, the digital image. For example, in here, you don't have any values for 8 and 2. So you have to consider it to be 0 and 0 here. So 8 into 0 plus 2 into 0 plus 4 into 0 plus 2 into 0 plus 1 into 0. So add all of them and write in the place of just above four. So when you add all of them, it still becomes zero.

So it will be zero. The next. So that's what I said just now is that in place for in order to multiply eight and two with the respective pixel values, there are no values. So you will be writing zeros instead of that. So that is what is called zero padding. That's what I've explained just now. So when you multiply that with all of these zeros, you have to multiply all of this kernel with the respective pixel values, the kernel 8 to 4 to 1 with the respective pixel values as 0, 0, 0, 0, 0, and then add them, you still get 0.

That's why you are getting a final result as zero as the first kernel value, first convolution value. Then the next position would be to just move right. So you will be placing four just below this second zero. That will be your second, I mean, first position. So it's the second position. Now you'll again do the multiplication and addition. Multiply the kernel by the respective pixel values and then add them. So we'll look at this whole thing in our MATLAB simulation, MATLAB programming.

But meanwhile, just try to understand this and do it on a piece of paper. You'll be able to understand it more clearly. If you don't understand or if you have any doubts, please let me know. Alright, so finally when you do the convolution, you will get this result 0, 1, 2, 4, 2, 8, 0, 0 and when you do the padding with, after you get the convolution result, when you do extended convolution result, you will just add zeros at the end, two zeros at the end, at both the ends, that is what is called full convolution.

All right, we'll see this in MATLAB. Let's go ahead and do this. We'll take exactly the same values. So let me just see what is my digital image value. Pixel value 0, 0, 0, 1 and then 0, 0, 0, 0. Likewise, my kernel value is 82421. All right, let's open MATLAB here and let me just, all right, if you go on to documentation, you will see that there are some examples over here. You can try them if you want. Or else just follow along with me. I'll be trying some of them.

So I will define my image as i and I'll write my pixel values as 0, 0, 0, 1 and then 0, 0, 0, 0, all right. And then my kernel would be, what was my kernel? Kernel was 82421 after it's been rotated. So I'm taking my kernel as the rotated kernel directly. Sorry, I should have to take my kernel as 1, 2, 4, 2, 8. It will do the rotation and everything by itself with the help of the predefined function in the conv2 in MATLAB. One, two, four, two, eight. One, two, four, eight.

Now, we'll do conv2 and then write I and then our kernel. We'll have to specify the method. We wanna do the full convolution. Let's not write semicolon so that we want to see the result. I meant conv2. My bad. If you compare this result, 0, 1, 2, 4, 2, 8, 0, 0. As you can see, we got exactly the same values. 0, 1, 2, 4, 2, 8, 0, 0. If you can check back in MATLAB the result we got with conv2 as well is the same result as we have seen just now but with the extra zeros this is what is zero padding now let's see what the different way for this one there are three ways to do convolution one is full and the other one is same and there is one more called valid so we'll go ahead with same now you can see that there are no extra zeros added It's just as it is after you get the result.

You can also check it over here. In here also you can see 0, 1, 2, 4, 2, 8, 0, 0. For the full way, for the full method of doing convolution, you'll get extra zero padding over here and here, which increases the size of the image as well. We'll do this operation on this convolution on the actual image and we'll observe that there will be increment in the size. Alright, so I just wanted to show you this one that if you specify the method as same then you will get the exact same result.

There won't be extra zeros added and there is one more method called valid then you will simply get the output. You can see even it has omitted some of the values like 01 over here and then 00 at the end. This reduces the size of the image as well. We'll see this. We'll do convolution for an actual image and we'll observe the size whether it gets reduced or not. All right. So far, I think you guys are clear about this. Methods of going convolution, different type of padding.

I'm sorry, we are not yet into the different types of padding. These are just different ways to do the convolution. These are all just zero padding. As you can see, we are only adding zeros at the end. There is no extra other type of padding like circular padding, replicate padding or symmetric padding. All right. Let's explore those type of paddings in the next lecture and I will see you there. Thank you for this one.

2 -Box filter or Average Filter
===============================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/8.m')"`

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

Let's get started with Average Filter. So, a filter that computes the average or integration of the neighborhood of pixels in the image blurs it, okay? And conversely, a filter that computes the local derivative of an image sharpens the image. So, if you do the derivative, then it sharpens the image and if you do integration or average of the image, then it blurs it, alright? Remember that. And this one we have already seen that convolution reduces the image size if no padding is used because the kernel cannot be centered on edge pixels.

As we have seen already in the examples in the MATLAB workspace, I have already shown you all of these methods and also the pad array methods using different padding, circular, symmetric, replicate. Alright, so the function that you will use to do, the convolution is, conv2, the first argument is to add image, is to input an image, and the second argument is to input the kernel, and the third argument is to input the padding shape, nothing but full, same, or valid methods.

Now, we'll do box filter, that is nothing but average filter, mean filter. So, box filter is nothing but, as you remember, we have seen last time that we did once, 11 by 11, then we did W is equal to W divided by sum of W, so the number that we are getting in the denominator is nothing but 121. If you had all the ones in 11, so since we have 11 rows and 11 columns, and we have all ones in that, then we'll get 121, alright. So using ones and dividing it by the sum of all rows and column elements is called boxfilter, alright, boxkernel.

We'll use, when you do convolution using boxkernel, it's called boxfilter. So, let's go ahead and do it. We'll take the same image, i, and we'll take a different kernel. This time, let's take 21 by 21 kernel. Once, 21 by 21. My bad. Let me add semicolon to that. W equals to w divided by sumof. Then, this one. Now, let's do conv. And before that, let's read our image. i equals to imread, cameraman.tif. Now, let's convolution, let's call it as j, conv2, or image input, or my kernel, and the method, let's say, full padding, I'm show j, let's see, as you can see, whenever you get this problem, you just have to view the image using full scale, that is, to do this, alright, you can see the image, it's totally blurred, and the black boundary added all across it.

This one is the box kernel and box filter and this is used for blurring the image but since it adds the further black border around the image it's not ideal and we don't go much for this but we rather go for Gaussian filter that is widely used and we'll learn that in the next lecture and I'll see you there. Thank you so much.

3 -Gaussian Filter - 1
======================

![86.png](./images/86.png)
![87.png](./images/87.png)
![88.png](./images/88.png)
![89.png](./images/89.png)

Welcome to this lecture. This lecture will be discussing about Gaussian filter. If you remember, we have discussed box filter or averaging filter in the previous lecture. Now, we will see some differences between the Gaussian filter and the box filter and then we will implement it. So Gaussian Filter is represented by g of r is equals to k e power minus r square by 2 sigma square. This is, sigma square is standard deviation and you have to specify the values for k and r if you are implementing Gaussian Filter using this formula.

But I'll be showing you how to implement Gaussian Filter in MATLAB in the upcoming lectures. Alright, let's see some differences between Gaussian Filter and the box filter. Kernel shape. Weighted bell shape to Gaussian distribution for the Gaussian filter, for the kernel, okay? And the kernel shape for the box filter will be uniform weights. All values will be equal, like 1, 1, 1, 1, like we have implemented last time, like 11 by 11 matrix of ones. Weighting, higher weight at center, lower at edges, equal weight for all pixels.

So if you see the kernel for box filter, it has all the equal values as we have implemented in the previous lecture. It has all ones or you can keep any equal value. Now for the Gaussian filter, you have at the center some higher values and lower values at the edges. Mathematical formula. As we have seen here, mathematical formula for Gaussian filter, this is the one that you can use. And this is just averaging for the box filter. You're just taking sum of all the values and then divide it by number of values.

Smoothness, number of pixels. Smoothness preserves edges better, smoother blur. So, it can blur properly by preserving the edges. Whereas, the box filter, it loses the edges. It creates blocky artifacts or some black borders at the edges. That's why box filter or averaging filter is not used too much. Instead, we prefer the Gaussian filter. It preserves the edges better and it blurs better. That means smoother blurring, ok. It's a standard way to use Gaussian blur filter for blurring the images because it can preserve the edges in a better way compared to the box filter.

Computational cost slightly higher due to exponential calculation. Very fast, it's just an average, alright. Let's go ahead and implement Gaussian filter.

4 -Gaussian Filter  - 2
=======================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/9.m')"`

![90.png](./images/90.png)
![91.png](./images/91.png)
![92.png](./images/92.png)

Let's implement Gaussian filter using MATLAB. To implement Gaussian filter using MATLAB, use two functions. One is fspecial and the other one is imfilter. If you go and take a look at fspecial, you will see that there are bunch of things that you can implement fspecial using fspecial. So one of them is you can do Gaussian filter as well. So for that you have to specify as Gaussian as an argument in the first input. First argument as a Gaussian and then H size.

Nothing but the kernel size I guess. And then the sigma value. Alright, let's go ahead and implement it. H is equals to fspecial Gaussian and then 21 by 21. That's the Gaussian filter kernel size. Now, I'll be specifying the Sigma value. Let's say it is 3. Now, I'll have to do imfilter. Let's see what it shows for imfilter. So, as you can see, we can use different type of padding when we're doing the filtering using imfilter. You can also see the list over here, the padding options for imfilter, Symmetric, Replicate, Circular, as you have seen before.

Same for conv2, right, so let's implement the filter is equals to imfilter. Okay, for this one, we need our image, right? So let's read our image as, and read, as you can store, and read cameraman.tif, that's our image, now let's do filter, blur is equal to, imfilter, I, edge, and then replicate, let's keep it same, and show pair, you can see that the edges are so smooth that there are no black artifacts or any black holes, you don't see any of that.

It's just blurring properly. It limits the human blurring and it's mostly used for blurring and instead of using box filter, it's better to use Gaussian filter for blurring as you already know the reason behind it. Now, let's try to see some different paddings for this one. If it has any effect on it, same as it is. Looks much better. Alright, thank you for being with me for this lecture and I'll see you in the next one. Thank you.

5 -Linear Filters-LHBB
======================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/10.m')"`

![93.png](./images/93.png)
![94.png](./images/94.png)
![95.png](./images/95.png)
![96.png](./images/96.png)
![97.png](./images/97.png)
![98.png](./images/98.png)

I hope you have understood the Gaussian filter that you have discussed in the previous lecture. Now, we will be using Gaussian filter to make the high pass, high pass filter, band pass, band reject filters. We are going to implement all of this. So, let's get started. So, I have a plate, I have an image already that's available here. I've created this image using MATLAB coding itself. So you don't need to worry about this, how I'm creating this specific image to plate.

You don't need to worry about how I'm creating this image. Just look at this image. This is called a zone plate image. And this is generally used to teach filters so that you can see the differences when you do high pass, low pass, band pass, and band reject filtering. Alright, let's get started. So, first of all, to implement a low-pass filter, we'll use a Gaussian filter. So, for that, as you know already, Gaussian for Gaussian filter, we write fspecial, and then we write Gaussian, and then we write our filter size, filter kernel size, let's say it's 11 by 11, and then we specify the sigma value, let's say it is 3, and then there is one more low-pass filter, We have fspecial Gaussian.

This time our kernel size would be 43 by 43. Let's say the sigma value would be 7. Now, a low pass filter is equal to imfilter, imfilter, by zone plate image, and then, zone plate image, and then IG1. Then I will be specified same method for this low pass filtering, for this low pass filtering. And then I will try to display this using I'm show, bear, play, camera, mount. You can see that there, it has omitted all the low frequency circles. And you can see the only the high frequency noise here.

All the circles having the low frequency has been removed. Only the higher frequency is visible over here. Now let's do high frequency, high pass filter. imfilter or not. High pass filter is simply nothing but from the actual image, zone plate. Just delete. We just subtract the low pass filter. Now you can see that pass filter, high pass filter and then mount. So first one is low pass filter and the second one is the high pass filter. As you can see in the second image only the lower frequencies are visible.

High frequencies are removed and the first one, this is the low pass filter. Since it is a low pass filter, All the low-pass frequencies has been removed. Only the lower frequency. Since this is the low-pass filter, lower frequencies has been removed. And you can only see the higher frequencies. All right. Next, we'll have to do band reject. Sorry, band pass. All right. Band pass filter. Band pass filter is equals to imfilter, zoneplate, minus, IG2, same. Let's see that.

imshowpair, high-pass filter. Band pass filter, montage. As you can see, we have obtained the band pass filter. In the high pass filter, all the higher frequencies has been removed. Only the lower frequency circles are visible. And in the band pass filter, you can see that a selected, specifically selected circles are visible. Some of them are lower frequencies and some of them are higher frequencies. All right, let's go ahead and do band reject filter. Band reject filter is simply nothing but subtract band pass filter from the actual image.

imshowpair pass filter comma band reject filter. As you can see that only those frequency circles are visible which are not there in the band pass filter. All right, we'll do a subplot and we'll compare all of these. images in a simple image let's do that all right so last time we have calculated low pass filter i mean after after calculating the pass filter high pass filter band pass filter band reject filter and band pass filter my bad low pass high pass band pass and band reject filters i'm going to show them using montage all of them are in order low pass high pass band pass and band All right.

LowPassFilter, HighPassFilter, BandPassFilter, RejectFilter, you can see these are our zone plate image, the original image, this is LowPassFilter, this is HighPassFilter, this is BandPassFilter and this is the BandRejectFilter. All right. I guess you guys have understood this properly. I'm looking forward to you in the next lecture. We'll be discussing non-linear filters. All right.

6 -Types of Padding-1
=====================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/11.m')"`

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

Hello, everybody. Welcome to this lecture. In this lecture, we'll see different types of padding. Let's go ahead and explore it. I hope you have understood convolution. If you have any doubts related to convolution, please let me know. And also, we are yet to explore, yet to see some more details, doing actual convolution on an image, on a proper image, instead of just taking some pixel values. After doing that, we'll go ahead with types of Padding. As we have seen here, there are different types of Padding, No Padding, Zero Padding, Full Padding, Mirror Padding, Replicate Padding, and Circular Padding.

So, we have seen that here. We can also do correlation, but we don't use it much over here while doing digital image processing, especially in this course. But you can just see a difference between them. For correlation, you don't do any flipping for your kernel. For the convolution, you do the flipping, 180 degrees flipping of your kernel. The purpose of correlation is to measure similarity. And the purpose of doing convolution is to, it just transforms the input.

And the purpose of doing, and the common uses of correlation is template matching and pattern recognition. The use cases for convolution are image filtering, convolution neural networks, signal processing. If you have already done convolution neural networks, you might have observed that there is a 2D function in Keras, I guess, in Python. That's where this convolution is also used. Alright, before even moving to filters, we'll do a bit more, we'll understand convolution in a better way.

Alright, so let's take an image, call it as i is equals to memory, I don't know, this is the image I've read, and let's specify our kernel, let's take a 3x3 kernel, this is one of the ways you can define your kernel, and define the kernel to be this one. Let's do 2D convolution. I'll take my image, my kernel, then I'll specify the method, for, my bi' and semicolon on it. Let's take a variable and store the values. Let's call it as j2i. Now, let's see the size of i.

256 by 256 image with these many bytes. This is a 8-bit image. Now let's find out the size of J. You can see that the size is increased. Instead of 256 by 256, it's 258 by 258. Also you can see the byte size. It has obviously increased. And you can see the data type as well. It's double. Now let's use a different width of it for doing the convolution. Let's use same this time. And instead of using J, let's call it as K. You can see the size remains, the width and height remains same.

At least it's not changing the image width and height. It's not adding extra padding or anything. That's why it's 256 by 256. Whereas for the full padding, you can see that there is extra padding added, extra zero padding added. That's why it's size increases. Now let's see L for the valid method. You can see size has been reduced because we have seen before that when you do the convolution using this valid method, we have observed that it omits the final result.

That's why the image size has been reduced over here. Alright, now as we have understood the difference between different types of methods in convolution, full, same, and valid. How it affects the size of the image and the padding. Now, when you do filtering using this padding, full, same, and valid methods, the problem is that it adds the black artifacts within the image at the borders. It adds extra dark pixels because of the zero padding which is not desired in most of the cases that's why we look for an alternative instead of just having a zero padding why don't we have some other types of padding those are nothing but the ones that we have seen in our first slide over here this one full mirror padding replicate padding and there's one more called circular padding and symmetric padding right those ones we can use let's see how we can how we can do that And, how it affects the final output.

Show you the padarray. If you go to the documentation over here, MATLAB documentation, you can see that, alright, you can see over here that these type of paddings are supported by padarray. We can try this type of padding. And first of all, let's explore how the output, what kind of output we'll get if we try using a pad array. Let's call a as 1234 and give the input. Here it is 2x2. My bad, there is something wrong with that. Let's look at the syntax for this one.

Oh, we haven't mentioned any type of padding. That's why we have got some random output. Let's use this one. As of now, you can see that symmetric padding. You can see that when you specify 2 and 2 and your A is 1, 2, 3, 4, it increases 2 more pixels within the image. It adds 2 more columns and it just writes the symmetric values. It goes writing the same numbers backwards. That's why it's called symmetric padding. And you can also see the same thing in here.

1, 1, 2, 2, 4, 4, 3, 3. It's adding two columns, two rows and two columns. I hope you understood. Let's try Replicate Padding. There is a difference here. It's not exactly the same. In the Replicate Padding, it will just replicate the last pixel value. It's adding two more columns as it's done over here because we have specified that two more columns and two more rows should be added. Alright, and then we have this circular padding. Let's look at circular padding.

In circular padding, you can see that it repeats from starting 1, 2, 1, 2. Again 1, 2, 1, 2. Alright, now you can just do this practice by yourself and you will understand more better. Now let's do this type of padding by using conv2. Let's take our cameraman image i and pass it to our padarray and let's call as irs4padded is equals to padarray and then pass our image i and then let's say by 2 then let's say circular post now to conv2 equals to conv2.

And specify our image, i_pad, and then our kernel, let's say we're using the same kernel W, then we have the method as full, let's visualize this image, I'm sure i and i_pad, mypad, underscore pad, you can see that this image is slightly blurred, likewise you can try doing a convolution using Let's visualize the three images. I_pad. There's something wrong with it.

7 -Types of Padding - 2
=======================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/11.m')"`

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

Alright guys, let me demonstrate further that what we have seen before is that we have taken circular padding and we have done convolution using full zero padding, full convolution and we did full convolution. After that we have done imshow pair to see the results and I have observed that there are dark border lines added at the edges at the final boundary of the image but if you do same, if you use the method same for convolution which gives the padding same, it won't change, it won't add any zero padding then you will see that there are no black borders added.

Let me show you that. So, we'll do both of these methods again. So, let's call it as iPadConful and let's do one more and say, let's call it as same 12I_PadW. Okay, even before this, let me change my kernel, my bad, my kernel should be once, 3 by, instead of 3 by 3, let's take 11 by 11, and sum off, this is my kernel now, I'm using box kernel, I'll explain more about box kernels in the upcoming lectures, but as of now, simply, I'm using box kernel, this is my box kernel, and its matrix looks like this, this is, if I'm just using once, This is my 11.11.

Kernel looks like this. And if I'm just dividing it by sum of the kernel, sum of all the values of the kernel, then it's going to be like this. Sum of w colon brackets, it just adds all the values within the kernel. Alright, so let's go ahead. Now, for this one, let's call it as fullPadding. Now, we'll do Pad, Conf, and then same, Conf to W, and then same. Now, let's view both of them, imshowpair, I underscore Pad, Conf, then ConfPad, same, then there should be Montage.

As you can observe that there is a dark padding added all across this image, around the image, but you can see there is no such padding for this image. There is no such black boundary lines on top of this image, neither on the left side nor on the right side. Let's see how it works if we use different types of Padding. So we have done circular Padding, now let's do symmetric Padding and again we'll do this thing. Let's also explore using valid method.

Now we'll try to visualize them, all the three images one by one. So let's view valid first. Something wrong with this. Alright guys, as you have seen before that, I was unable to view my image when I did IM Show. It was because I wasn't viewing it using the full scale. If I do try using this full scale, then I will be able to view it. As you can see, for my full padding, there is a black border added around the image. But if I do the same thing for same, you won't see that much blackness.

See, it is quite smooth when compared to the previous image. There is not that much black border added around the image. That's how this padding is useful when compared to the zero padding of the conv2 method. Alright, I have showed you two methods. One is for symmetric and the other one is for circular. I guess you can try the other methods and work around which one works for you if you are doing any project or something. So I have shown symmetric, pad array and circular pad array.

You can try doing the other methods. Replicate and also there was one more pad array method. Very symmetric and circular. You can do replicate. Replicate is the only one left. You can try doing it and observe if you are getting the black borders yet or not. Alright, let's move forward to the next lecture and I will see you there. Thank you.

## 6 - Non Linear Filters

1 -Laplacian Filter
===================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/12.m')"`

![129.png](./images/129.png)
![130.png](./images/130.png)
![131.png](./images/131.png)
![132.png](./images/132.png)
![133.png](./images/133.png)
![134.png](./images/134.png)
![135.png](./images/135.png)

Alright, welcome back to this lecture. We will be discussing non-linear filters. We are done with the linear filters. So far we have discussed average filter, Gaussian filter, box filter. Those are all used for blurring an image. So you can see smoothing, generally we use low pass filtering and for sharpening we do use high pass filtering or laplacian is generally used for high like to highlight the image for sharpening or high boosting the image. So we'll be discussing laplacian or second order differentiation filter.

This filter is quite important in order to do high boost filtering. This has its kernel in this way designed. Like if you can see here, you have a negative weight in the middle and you have the weight distributed along the connectivity. This is four connectivity. So you have ones and then you have eight connectivity here. You have ones all over in the adjacent and then the opposite sides as well. And in the middle that is the negative weight. So for a kernel, you have its matrix value of 0, 1, 0, 1, -4, 1, 0, 1, 0.

It will use 4 connectivity. Otherwise, if you are using this one, it will use 8 connectivity. All right, and this equation simply represents this specific kernel. Okay, there is nothing difficult over here. Now, we'll see how we can implement Laplacian kernel, how we can implement Laplacian filter using Laplacian kernel. All right, let's go ahead, let's go ahead and open MATLAB for your, as for your information, then some of this Laplacian filter using the The kernel, 4 connectivity kernel, you can see that I've simply read an image, cameraman.tif, I've converted it into double, and then I'm defining my kernel as 0, minus 1, 0, minus 1, 4, minus 1, 0, minus 1, 0.

If you go back here and see, we can have either the weight in the central pixel value in the kernel as negative and all the other values as positive, or else it can be the exactly opposite way as well. That is to have the values other than the central values as negative values and the central value to be positive value. As you can see here as well for the 8 connectivity as well. Alright. So I'm using here central value as positive and all the other values as negative values.

Basically I'm using this kernel. I'm using conv2. As you already know first argument would be my image and then my kernel. And I'm saying same, as you know, already, while we use same, we want to keep the image size as same. We are not doing any padding. Alright, next, we'll be plotting the original image and the Laplacian output. Let me comment out everything in the bottom of my pad. We run this. Alright, this is my output. This is what we get after you do Laplacian filter to your original image.

We can also try having 8 connectivity. The central value is simply the sum of all the values without the sign. There is a slight change. It further sharpens the edges of the image if we are increasing the connectivity. Let's see. Let's try doing this. So, it should be 16 if you add all the values without sign. Unsigned integers. Let's try this. As you can see, we have implemented the Laplacian kernel And we have obtained Laplacian filter after that. Now there is something very important that we'll be looking right now.

2 -Unsharp masking and High boosting
====================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/13.m')"`

![136.png](./images/136.png)
![137.png](./images/137.png)
![138.png](./images/138.png)
![139.png](./images/139.png)
![140.png](./images/140.png)
![141.png](./images/141.png)

There is something called unsharp masking and high boost filtering. For that, you have to blur an image and then subtract the blurred image from the original image to get the mask and then add the mask to the original image. So if I say just like this, you won't be able to understand. For that, I've just, as you can see, this represents the graph, the intensity plot for the original signal, frequency plot for the original signal. Then this is the blurred signal.

Then unsharp mask. Then this is the sharpened signal. You might not be able to understand if I simply expand using this one and this one, but this is very helpful for you. So let's say there is a digital image of X, Y, which shows that we will call it as original image and then our blurred image will represent it by F_B X, Y and then we have a final high boost image, we represent that using G of X, Y and finally we also represent the G_Mask X, Y as our mask.

So what we'll be doing is, in step 1, we'll get the blurred image using Gaussian filter and we'll call it as f_b of x,y. Then step 2, we'll be getting the mask by subtracting the blurred image, nothing but f_b from the original image. And then in step 3, we'll be getting the final high boost image by adding the original image and the mask and also multiplying it with K. Let's see how we can do that. Let's go ahead and start on MATLAB. Example, let's take our image as i, imread, cameraman.tif and then i underscore g, f special, Gaussian, then specify your kernel and then the Let me specify a better kernel, 43:43, then 7, now to imfilter, sorry, imfilter for GaussianFilter, imfilter, imfilter, I, IAM_G, and then same, we have successfully implemented our GaussianFilter onto the original image.

So, let's change our notations according to the slide that I've shown before. So, we'll call this as our original image. We'll represent it as F and we'll represent our blurred image that we have done using imfilter, using Gaussian filter as F underscore B and just rename it to F underscore B, right? Now, now we'll have to create mask. Mask is equals to F minus the original image F minus F underscore B. Now, we got our mask. After getting our mask, what we'll have to do is to add this mask to the original image.

So, we'll call the final result as G that equals to F that is the original image plus K times mask. But before that, we'll have to specify K value. Let's say K is 1 in the starting and we'll change it later. So, G is equals to F plus K times mask. All right. Now, let's visualize the final result. Final high boost filter image and then the original image. These two imshowpair, I and then G. You can see that there is a further highlighting of the edges.

You can see it properly. Some widening is introduced but still this is a good one. It all depends on what you want to achieve. But generally, High boosting of an image does sharpening. I hope you understood what I was trying to explain in this specific example. You can try using different images and play around with these values. Let's change K value to 4.5 and let's do G again, G again. And then imshow pair. See, you can see how it highlights the edges.

So this is K is equal to 4.5 is not a better value for this one. All right. So rather you have to adjust the K value to get a better mass, better final result. So play around with the K values and try to get your result and maybe try using a different image. All right. Seems like we're done with this topic. Now we'll see you in the next lecture. Thank you.

3 -Median Filter
================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/14.m')"`

![142.png](./images/142.png)
![143.png](./images/143.png)
![144.png](./images/144.png)
![145.png](./images/145.png)
![146.png](./images/146.png)
![147.png](./images/147.png)
![148.png](./images/148.png)
![149.png](./images/149.png)
![150.png](./images/150.png)
![151.png](./images/151.png)

Hello everybody. Welcome back in this lecture. As we have been discussing the nonlinear filters, there are a few more nonlinear filters that we will be discussing right now. Let's go ahead and start it. Alright, as we have been discussing nonlinear filters, I will be discussing some of them right now. There are a few of them left, that is, median filter, standard deviation filter, range filter, and then there is one more called entropy filter. Alright, there are lots of them, but we will discuss these only.

Alright, let's go ahead and open. Now, first of all, let me explain you what is a median filter. It's useful for removing salt and pepper noise reduction and it preserves edges better than a mean filter. So, that's why we go for median filters whenever we need to preserve edges, whenever we need to remove the salt and pepper noise. All right. Now, let's see in action in MATLAB. I'll take an image. Let me save this file. We'll be doing median filter right now.

So let's read an image. I am doing it 8.tiff. I'm sure there is a built-in MATLAB built-in image called 8.tiff. And you can see that looks like this. This is our 8.tiff image. Now I'll be adding some noise. To this one, by using the function imnoise. For noise, I will keep a little bit low like this. Let's see the image after we have introduced the noise. You can see there is some noise introduced with the image. And let's try to use Median Filter. This image has passed this familiar noise.

As you can see, I need to use my, instead of the original image, I need to use noise, image with noise, and this. Now here, you can see that the Median Filter almost broke all of the noise present in this noisy image. Let's try to use a different image. First of all, I need to convert this to gray-scale. Since our previous image was already a gray-scale image, that's why we did not have any problem. Right. This time we need to convert it. So we need it. You can see.

And we can increase the noise. So let's say 80. All right. I hope you understood the median filters. Now let's go ahead and see some other kind of filters.

4 -Standard Deviation Filter
============================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/15.m')"`

![152.png](./images/152.png)
![153.png](./images/153.png)
![154.png](./images/154.png)
![155.png](./images/155.png)
![156.png](./images/156.png)
![157.png](./images/157.png)
![158.png](./images/158.png)

Hello everybody. Welcome back in this lecture. As we are discussing, as we have been discussing the nonlinear filters, there are a few more nonlinear filters that we will be discussing right now. Let's go ahead and start it. There's the next filter called Standard Deviation Filter. As you can see Standard Deviation Filter simply calculates the standard deviation of the all the neighborhood pixels. 235, 237, 462, 44, 10, 12, and 253. As you can see these are all on the neighborhood of this image of this pixel value 6.

It has 8 connectivity. You can see its neighborhood pixels are all these values and it's calculating the standard deviation of this one and then it will place in place of 6. Alright. Now, the MATLAB function that we'll be using for calculating Standard Deviation Filter is stdfilt and you should input an image i to get the Standard Deviation output. Alright. Let's do the Standard Deviation first. Now, by default, I think Standard Deviation uses a 3x3 matrix with a value of 1.

Let's see. Let's try to do standard filtering, standard deviation filter. Right. As our first figure and then our next figure will be the filter. Let's run it. This is how useful your standard deviation is going to be. and if you need to change if you want to change the way it's working you need to change the neighborhood matrix so let's see doc standard filter you can see that you can use a second argument as nhood and we are going to use it I'm not sure where it says that by default it uses 3 by 3 neighborhood yeah so by default it says it uses So, as we have seen here, we are not getting a quite satisfiable output when we are doing standard deviation with a neighborhood of 3.

So, let's try to increase our neighborhood value. This time, z equals to neighborhood, let's say 5. Then we are going to apply standard deviation again. Just copy-paste this one so that we don't have to waste our time writing the same code again and again. Alright, let's go ahead and run it. If you try to observe, there is a slight difference in both of these images. Okay, let me use a different variable instead. Oh, seems like I haven't applied. Yeah, actually, my bad, both the images were same since we haven't even applied neighborhood.

We haven't given the second argument in this one. So let's do it now. All right, this one. There is a minute difference between these two images. This looks a little bit more sharp when compared to this one. As you can see, let me increase this one significantly. Let's say 21 so that you observe the change. All right. As you can see here, there is a considerable change if you are using a different neighborhood. So based on your application, what you want to do with this image, you have to use the type of neighborhood that you want, that works for you.

Alright, let's go ahead and learn about the next filter.

5 -Range and Entropy filters
============================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/16.m')"`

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

Hello everybody, welcome back in this lecture. As we have been discussing the non-linear filters, there are a few more non-linear filters that we will be discussing right now. Let's go ahead and start it. Range filter. As you can see, range filter simply takes the difference between the highest value or maximum value within the neighborhood of the pixel and then subtracts it from the minimum value in the neighborhood. So as you can see, the maximum value in this neighborhood for this pixel value 6 is 253 and the minimum value for this pixel value 6 neighborhood is 4 so it will be 253 minus 4 and it will write it as 249 that's how it will calculate for all the pixel values for all the pixels.

The MATLAB function that we'll use to calculate RangeFilter is rangefilt, and then we have Entropy filter, but before that let's try to implement RangeFilter in MATLAB, as you can see, I'll be getting rid of this right now, we don't need it, I underscore, I'll call it as Range, is equals to, and, no, RangeFilter, filter, see both ways, Once we try not to use neighborhood and next time we will apply neighborhood. Alright, let's see this image. Let me just comment this out.

I don't need this right now. This is the result from my range filter. If you want to use imshowpair, just go ahead and copy paste it. You can also try using neighborhood for this range filter and see how your output changes. I'll be moving forward with Entropy filter. Entropy filter just calculates the entropy of all the neighborhood values for the neighborhood pixel values. As you can see it's shown here. You can do your further research on how to calculate entropy of certain pixel values.

I'm just showing the direct values here because that's not within the scope of this course. We'll be just looking at the filters and how we can apply them and how we can use on the images. Alright, the MATLAB function for implementing Entropy filter is entropyfilt and then you input the image. Alright, so, i_entropy is equal to entropy filter. Entropy filter. Let's apply neighborhood. Commenting this out. The iRange, we'll be using iEntropy. And let's run this.

There is something wrong. I, E, Entity, my bad. Alright, let's run this again. This is the response after you implement our entropy filter. using neighborhood values as 21 by 21 matrix of values 1. Let's see if we totally take out neighborhood values and see how the output will change. There is a difference. You can play around with these values and see how it will help you do a specific task that you want to do. Let's see what are the differences between these three filters.

So as you have seen, How we measure this? We have seen this already. But let's see the application examples. For example, a standard deviation filter is used in detecting rough versus smooth textures. If you have to detect rough versus smooth textures, then you can use standard filters. And if you are trying to do edge detection and high contrast regions, then you can use range filter. And for Entropy filter, the use case would be texture segmentation and identifying randomness.

The image that we have used just now is a good example for doing texture segmentation. If you want to try, you can do texture segmentation project on the image that I have used within the course. I will be providing the image in resources. Alright, that's all for this nonlinear filters as of now and I'll see you in the next lecture. Meanwhile, thank you and goodbye.

## 7 - Color Thresholding

1 -Color Spaces Intro
=====================

![170.png](./images/170.png)
![171.png](./images/171.png)
![172.png](./images/172.png)
![173.png](./images/173.png)
![174.png](./images/174.png)

Hello everybody, welcome, welcome back to this lecture on color segmentation. As you can see, we have different color channels or different color spaces. First row is RGB color space, second row is HSV color space and the third row is LAB color space. The first row has RGB color channels. So, if you have a dark red color apple, then it will have a higher value in red channel. Similarly, if you have something of a dark green color, then it will have a higher green channel value.

Similarly, for the blue as well. I hope you understood the RGB Color Space. It's very simple. It's no rocket science. It's very simple. Let's move forward to LAB Color Space, the third row. Lightness in the L Color Channel is nothing but brightness values from gray to white, okay. And A Color Channel in the LAB Color Space is nothing but It has a hue value from, it ranges from green to red. So the negative values represent green and the positive values represent red.

Or else you can also say higher values represent red and the lower values represent green. Similarly, for the blue, for the B channel of the LAB color space, represents higher value as yellow and the lower value as blue. As you can see there already, the lower values represent blue and the higher values represent yellow. Or else you can also say negative values represent blue and positive values represent yellow. And let's see more about HSV color space.

I have a difference. There is a different way to understand this. As you can see here, hue is the color's position on the color wheel. On this color wheel, the values range from 0 to 1. And both the starting and the end points both represent this red. And the values in between this 0 and 1 represent how far along the color wheel they are. How can we understood U? So we are discussing HSV color space. So this is U. Now let's go to saturation. Saturation ranges from 0 to 1 and it describes a departure from neutral.

Small saturation values are shades of gray and large values represent highly saturated colors. So, we'll be manipulating these values and we'll see these changes practically when we do the practical session of MATLAB. Meanwhile, you can just remember this saturation range from 0 to 1 and if you have a small saturation value, it means that it has shades of grey. Some of the color won't be like pure color, it will have some shades and the larger values of saturation represent highly saturated colors.

That means it won't have any white component in it, won't have any shades, right? Let's go to value. Now, value means it quantifies brightness. You can simply understand value as brightness and it changes from 0 to 1, okay? So, I hope you understood the different color spaces and we'll do the practical MATLAB session in the next lecture and I will see you there. Thank you so much.

2 -Color Thresholding using RGB
===============================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/17.m')"`

![175.png](./images/175.png)
![176.png](./images/176.png)
![177.png](./images/177.png)
![178.png](./images/178.png)
![179.png](./images/179.png)
![180.png](./images/180.png)
![181.png](./images/181.png)
![182.png](./images/182.png)
![183.png](./images/183.png)

Hello everybody and welcome to this lecture. We'll be discussing color thresholding in this one. We'll start off with taking by reading an image. I is equals to imread. This mandrill image is a built-in MATLAB image and you can also try to use it. This is a better example to explain color thresholding. If you want, you can, if you have any other image that you want to use for this one, you can use your But you should have at least red, green and blue colors or any other colors.

It should have red. Right. Let's get started. First of all, we'll try to extract the color channels separately. There are two ways to do that. First method is to use imsplit and the other method is to use slicing. For example, one that. Right. This is method one and this is method one. Most of the time we will be using method 2 or if you like the built-in function of MATLAB imsplit, you can also use that. If you get used to this method, this is same in OpenCV, Python's OpenCV as well, also in the C++ OpenCV as well, we will be using the same method.

But instead of using 1, 2, 3, you will use 0, 1, 2. So let's extract the red, green, red channel of the RGB color space. And before even doing this, please don't forget to convert your image to double. Makes it easier to do the calculations. If you're doing this in MATLAB, then green channel. You can use montage to view all of this. First of all, we'll view our image, then red channel, green channel, then channel. My bad, it should be in flower brackets.

And there you go. Let's run this. And I'm sure why is it not visible. Let me just try. I'm sure, not sure why is it not working. Looks like something is wrong with my MATLAB. Let me get back to you in a minute and guys, I'm back again with this lecture. Let's continue. We are trying to use Montage to view all of these images. So this is my actual mandrill image and you can see in the red channel, my, in the, in the red channel image, you can see that its nose gets white because this is not working.

This is the red color channel. And similarly, if you see the blue color channel, the last one, the cheeks of this mandrill gets white because it's the blue channel. Likewise, there is no green, there is not much green, even though there is some greenish at the end of its face, the borders here, little bit of green, that gets white as you can see. So what I can do if I have to extract only the white, only the red color, nothing but the nose and this lip of this mandrill, how can I do that?

Let's try to do that. So first of all, you have to know in what color planes, you have to know the intensity plot of this color channels so that you know how to result the values so that you get the desired output, alright? Let's do, imshow i, and then, no, I'll be using command window. So, let's type imshow i, then let's type improfile. So, if I do this, so whenever I type these two commands, it lets me choose from one point to the other point, which helps me, which helps me plot the intensity plot, the line passing from one point to the other point, starting from one point and ending at one point.

Let's do that. I'm selecting this as my first point. We have got a 3D plot and currently I'm not looking for a 3D plot. Let me try this again. Try it again. If you're interested in looking at the x-axis, y-axis and the z-axis, you can do that but currently I'm interested in just looking at the x-axis. As you can see that there is a mixture of the red color, channel, green and the blue color channels, not sure why I'm getting a 3D plot, it makes me confused, but still, since I only want the red color channel, I would try to subtract the green color channel and also the blue color channel.

There is not much green. So even if I just subtract the blue color channel, it might suffice. It might be sufficient. Let's go ahead and try that. So let's call it as mask and let's write R channel minus channel. It should be greater than let's say I'm just roughly inputting some value. I don't know anything. You can also try that and I will be looking at the output and then based on that. I'll be changing my value. If I need to change it, let's view that and you will understand better instead of explaining me everything.

Run this. So you can see that it doesn't show anything, right? Less than instead, it gets totally white. What if I change this to just this way? Oh, sliding points. Now you can see that this means, the white color means that the area other than this nose, The black area is not visible actually. So we did exactly the opposite change. Let's try to this way. Now you can see that only the nose is visible right now. Wow, that's amazing. Even though we were just trying, but I have selected some value which turns out to be kind of an exact value to get the red color out of this mandrill.

Nothing but its nose and lips. If you try changing this value to some let's say 0.7, let's see what happens. See, it gets deteriorated, it gets changed and you won't be able to pick up the red color properly. Only some part of the red color is visible. Okay. So try playing around with these values and try to just do what I did just now. Try to threshold the red color channel from an image. You can try different images. Take a different image and try to segment the red color from it.

You can also use this image and try to segment this blue color out of this. You can practice. I'll see you in the next lecture. We will be working with LAB Color Channel and I'll see you there. Thank you.

3 -Color Thresholding-2
=======================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/18.m')"`

![184.png](./images/184.png)
![185.png](./images/185.png)
![186.png](./images/186.png)
![187.png](./images/187.png)
![188.png](./images/188.png)
![189.png](./images/189.png)
![190.png](./images/190.png)
![191.png](./images/191.png)
![192.png](./images/192.png)
![193.png](./images/193.png)
![194.png](./images/194.png)


Hello everybody, welcome back to this lecture. As we have been discussing before about color thresholding, we will be using LAB color space now instead of RGB color space. We are done with RGB color space and also you can practice different colors like green and blue color segmentation by using RGB. But let's go ahead and try LAB for the same image. So I'll be extracting L channel. We'll be using the same image and the same file. So the first color channel is the L channel.

Then A channel is equals to channel 2. Alright. Now let's use montage, I and all the different color spaces. Different color channels. Calling this as figure 1. Calling this as figure 2. Let's run this. Now you can see the LAB color space. The figure 2 shows the actual image, the original image. The image just beside the original image on the right side is L color channel and then B color channel, A color channel on the left and then the B color channel on the right.

Let me just comment it out, because we don't need this right now. We might need this later, but not right now. Okay, let's go ahead and start thresholding. For that, we need a histogram of A channel, because if you remember, during my explanation, when I introduced the different color spaces, I've said that A color channel will have the higher values as red, the positive values will represent red. And the negative values will represent as green. Or lower values as green and the higher values as red.

So let's see what, how is our histogram. Okay, okay, okay, okay. Okay, there is a blunder here. This is a big mistake, but still let me, we have got our histogram, but this doesn't look correct to me because we don't have any, there should be some place where all the intensities will go down. Then it again picks up to higher values and then it goes down. But I don't see anything like that in our histogram. So that's wrong. And that's when I got to know that I haven't converted my RGB color space to LAB color space.

And that's very important. So I underscore LAB is equals to RGB to LAB. This is very important. So instead of writing R, I need to change to I LAB for all of them. Alright, let's... Run this now again. Now you can see that there are some higher value pixels and then it goes down and then again there are some higher value pixels and then it goes down. That's when you know that this is the histogram for a color channel. So you can see as per our understanding we know that the higher values represent the red color channel.

So, I can say that all the values which are greater than 40 or all the values which are greater than 33 or 34 should represent as red. Alright, let's try that. Let's call it as red mask using lib equals to a channel greater than 34. Let's call it as, let's copy, paste this, let's copy both of this, cut and paste over here and let's give our last image. Red Mask LED. And let's hit run. Now you can see that my color thresholding for red color is almost correct except that this eye is also visible.

So let me change my color thresholding value from 35 to let's say 37. Still there are some dots over here. Let me increase it a little bit more. Let's say it's 40. Hit run again. Now, now you can see that there are no other noise present in this one. This is just the nose from the original image. Alright, let's get back to this one and change a little bit more and see the effect. Just now pressed 45 and you can see there is not much difference but I think 40 is okay.

40 should be okay. I will compare this result with the result that we got using RGB color space, let's run this again, don't need, so it's because it's a montage plot, we were unable to see any of the dots or noise over here, but I think there is some noise present over here, you can see there is a better color segmentation when it comes to LAB, when you compare it with the RGB color segmentation. You can always remove this noise using any of the filters that we have learnt yesterday especially the median filter will help you remove this noise but let's not do that way instead you can just increase this a little bit you can see that there is no noise present both looks almost similar but this is much stronger segmentation when compared to the RGB color segmentation alright I hope you understood this likewise You can also do colour segmentation for yellow and the green, yellow and the blue colour using the histogram for the B channel.

Alright, I'll leave that up to you and you can try that. I'll see you in the next lecture. Meanwhile, thank you so much.

4 -Color Thresholding-3
=======================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/19.m')"`


![195.png](./images/195.png)
![196.png](./images/196.png)
![197.png](./images/197.png)
![198.png](./images/198.png)

Hello everybody and welcome back to this lecture on color thresholding. In the last lecture we have seen color thresholding using RGB color space and also the LAB color space but the more powerful color space for color thresholding is HSV. Alright let's try to do color thresholding, red color thresholding using HSV. Let's go ahead and do it. So as usual, we'll convert our image from RGB to, from LAB to, sorry, RGB to HSV. So we'll call our image as I underscore HSV is equals to RGB to HSV, the line.

You can also convert from LAB to HSV as well by taking your LAB image as an input image. But I'm taking the original image, which is an RGB color space, and I'm converting it into HSV color space. Right. Now I'll be extracting HSV color channels separately. So, HChannel is equals to I underscore HSV, S underscore channel, I underscore HSV, my bad, this should be S underscore channel, I underscore HSV, as usual. Let's view our output of these channels using Montage.

Before doing that, I'll be just, I'll be simply commenting this out, this. Let's go ahead and do it. Montage, I, H4, HSV. If you remember what we have discussed when I was explaining you the HSV, when I was explaining you HSV color space, is that H is nothing but hue, S is nothing but saturation, and V is nothing but value. And saturation and value have the ranges between 0 and 1. And also, H also have ranges between 0 and 1. You can go back to that lecture if you want to understand the basics.

I'll be applying it here. So we are trying to resolve red color channel. So let's do the histogram, view, also histogram, value, sorry, saturation, also the view, value. It looks like you have got only one histogram. Insert, let me use this. This is my edge. Based on this, you can say that I can take my hue value as like a higher value, like maybe more than 0.9 or 0.95 because my red color is quite dark, right? We also know that hue is the distance on the color wheel, on the color wheel channel, on the color wheel is the distance between the zero and the zero.

or 1, which represents red color. So it should be either 0 or 1. Let's go ahead and choose 1. That means greater than 0.95 or 0.9. And let's go ahead and see what's the histogram for S channel, nothing but saturation. If you look at saturation, we have some higher values from at 0.3. Then again, the intensity values keep decreasing after that. So let's try higher value of S. H, Q, and lower value of saturation. And let me also plot the V value. I might be keeping a value as higher itself because I don't want any shades.

So 0 means there will be shading and 1 means there will be less shading. HsvMaskRed is equals to channel greater than 0.95 and then vs channel greater than 0.3. Let's view this and then we'll change accordingly. Cut this and paste it here. Click run and you can see that there is some sort of thresholding of the red color but it's not exact. So what are we going to do? Let's try changing this one to 0.6. Let's say 0.2. Does it get better? So accordingly it adds more noise as well.

Let me introduce value as well. This one. For that one, we can keep it to be 0.9. Oops. Let's say 0.7. Wow. That's getting improved. That's what I was looking for. As you can see this is much better when compared to the previous one we have we were we have successfully removed the noise around this and also we are grabbing this particular color me go ahead and do 0.9 wait oh we need point in already right so let me do 0.5 from 0.3 itself keep it as 1 it's also grabbing the values which are having high saturation so that's why I mean lower saturation.

So I won't be going that low to this way. It's just like you have to play around with these values to get the exact thresholding of this one. But I have shown you how to go ahead and do it. There is not an exact way of doing it in order to select the color, select the thresholding using HSV. There are other ways, much better ways, but I won't be showing it right now because you still have to try doing this and learn it properly before you go ahead and use the easier method.

We will be discussing more about HSV in the upcoming lectures, but as of now, this should be enough and you can try practicing by taking a custom image by yourself. I'll see you in the next lecture. Meanwhile, thank you.

5 -Color Thresholder
====================

![199.png](./images/199.png)
![200.png](./images/200.png)
![201.png](./images/201.png)
![202.png](./images/202.png)
![203.png](./images/203.png)
![204.png](./images/204.png)
![205.png](./images/205.png)

Hello everybody welcome back to this lecture. In this lecture we will be discussing about MATLAB's Color Thresholder app. As you have seen, for all the colors, for using all the color spaces and all the colors you won't be able to do it easily. You have to play around with the values and for some of the colors you won't even be able to do it by using certain color spaces, for example RGB. It's quite difficult. So, MATLAB has introduced Color Thresholder app and if you are using MATLAB, you can go ahead and use it or else there are other methods if you're using just OpenCV for Color Thresholder.

I'll be showing that in the upcoming lectures. So, let's type Color Thresholder, Color Thresholder. If you type and hit enter, you will be able to open Color Thresholder app. So you can see there is an option to load an image. This is our Color Thresholder app add-on within the MATLAB. So just click on this one, it will pop up with a, let's select this picture. You can see, you can see the point cloud or 3D scatter plot of point clouds of RGB, HSV, YCbCr and LAB color spaces.

So let's go Let's go ahead and use it. So, I'll be using LAB color space in this one or I can also use HSV. Let's go ahead and use HSV color space. As you can see, I can also play around with these to segment the color that I'm looking for. So, I'm trying to just segment this orange color, from orange color, nothing but car. It won't segment this black mirror because it's a different color again. Color again. We are only looking for segmenting this orange color right now.

So if I use this, I am messing up this whole thing. Let me just stop it. You can play around with these values to get the thresholding for the orange color. It's the same like we did before by changing the different values of HSV. It's the same thing over here as well. But the Color Thresholder has an amazing option to select the color from the point cloud. Let's go ahead and do it. Click on this polygon and start selecting the color by clicking dots. The next point is there and then we'll be clicking over here.

Third point over there and this is my fourth point of the polygon. This is going to be my fifth point. This is going to be my last point. Alright, you can see that I was able to threshold almost all of the orange colors except some of it has the dark because of the high brightness. Let me extract it a little bit down. It's a little bit better. You can see that if I drag it too much down, it also detects the bright colors in the background. So avoid doing that.

Displace it. This is a little bit slow, but eventually you'll be able to do it. I'm just introducing you to this Color Thresholder app from MATLAB2U so that you can play around with this. So also you can try LAB color space if this is not working for you but according to me I think this should work for you you can also rotate this color space to get the to draw a proper polygon polygon that thresholds the color so if I rotate after I select the polygon it will just delete it so first try rotating it and then do it as of now I'm just extracting this rough image but you can play around with this When you do your practice, I'll be, I'm just hitting enter.

And after that, I'll click on export. I can export as an image or else I can also export as a function. I have exported using function. You can see that all of this code that's here saving me all of this time to get that image. Save. Might be giving a different name. Give it a different name while saving it because you cannot use this function within this file if you're using it. The same name. So I'll call it as createMaskBW. Alright. Now this function returns two images over here.

Let's try to use it. I'll call RGB is equals to imread Downloads. That's my input image. And then I'll be using the createMask function. I'll give this as an input. But it returns two images. One is just a black and white. The other one is color RGB mask. Use Montage to view them. The Montage uses the color the flower packets. Let's run it. Alright. You can see that we have successfully thresholded. We have successfully done thresholding for this orange color except that there are some black markings over here.

You will be able to get it if you play around more with that in the Color Thresholder app in the MATLAB. But as of now, this is our output. So you can see that BW gives you this image and RGB mask gives you this image. You get two outputs from the create mask function. You can also overlay with the imoverlay function. We're using RGB mask. Then, hold on, we're using RGB mask. Then the color, let's say green or yellow. Let's hit enter. Let's say clean. Oops.

Looks like something is wrong with my imoverlay. Let me go back and check for my notes. All right. I need to invert it as well. I should use my BW instead. All right. Let me just copy paste. Let me just cut this and paste it over here and also include my result from imoverlay. And let me call it as RGM. You can see that you can also do this kind of overlaying as well. But it's all up to you. You might not need this. But it's okay. I left now for Color Thresholding.

This is it. As per this lecture, and we'll be able to see some more ways of doing Color Thresholding in the next lecture. Meanwhile, thank you so much.

## 8 - Edge Detection

1 -Edge detection Part-1
========================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/20.m')"`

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
![221.png](./images/221.png)
![222.png](./images/222.png)

Hello everybody. This lecture will be learning about edge detection using different inbuilt functions in the MATLAB. So let's go ahead. So first of all, I have taken this image img and I'll be running this file in full R. Now, we'll be doing rest of the process in the rest of the explanation in the command window, right? So the name of our image is IMG. It's a grayscale image. Now, do the edge detection. We call it edge and IMG. Let's go ahead and view it. So we'll first view our original image.

This is our original image. And let's see our image. This is the edge detection. Now, there are different types of edge detection algorithms. There are lots of them. But we'll be using a few of them right now. That is Sobel and Canny edge detection. So let's go ahead and do Sobel edge detection. So if we are not mentioning any algorithm name over here, I will simply do default. But if you are mentioning a specific method like Sobel, you can do edge detection using Sobel.

I will see a lot of difference between the first one and the second one. But let's try to have a Canny method. See, there is a lot of difference if we are using this Canny method. It detects each and every minute detail within the image. Right? Let's see if we can get a different image. Trying to get the built-in image from the lab points show and G2. This is our can. This is our image. Now we'll be applying this same edge detection. I need to mention resource.

This should be on image2. Then this is the default method. Let's keep it on hold. Take one more figure. We use the Sobel method now. Both of these look similar. So by default it uses the Sobel method if we are not mentioning anything. But if we mention it, then using the canny method it also checks all the inner details as well. Now, if you write Edge and G2 to hit Tab, you will see different types of methods over here. So far, we have seen Sobel and Canny method.

Let's try Log method now, use this method, Log. Almost the same, Prewitt is same as that of Sobel, but removing the noise, not including the noise. Let's see what else we have. So try using all these methods and you'll get an idea which one to use when you are having an application of edge detection. But we'll see more about edge detection in the next lecture and I'll see you there. Thank you.

2 -Edge detection Part-2
========================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/21.m')"`

![223.png](./images/223.png)
![224.png](./images/224.png)
![225.png](./images/225.png)
![226.png](./images/226.png)
![227.png](./images/227.png)
![228.png](./images/228.png)

Hello everybody, welcome back on this lecture. I will be further learning about how to deal with edge detection. We have seen last time Sobel, Canny, LoG, Prewitt and Roberts methods. I'll be trying to explain a little bit more on this topic. So what we haven't seen last time is that we can also extract the threshold value based on which it's finding the edges. For example, when we are doing this, we can also have the threshold value. Go ahead and run it.

I'll do imshow edge. So you can see if I have to further make the edges strong, I can do this. Let me copy this. Call it as Edge 2. Edge my image 2. And then I'll say two times of the threshold. Let's see I'm show Edge 2. Now you can see it's taking a lot of noise. It's simply taking the edges. There are some discontinuities as well. In order to remove these discontinuities, you might have to use a different method or let's try So let's try Canny. So in this one we haven't used any specific.

This is Sobel Edge Detection algorithm. Now let's try Canny. Canny method, let me just extend this, H2 is equals to H of Mg2 Canny method. So for the methods like this one, let me extract this value for Canny threshold. Now just run it, I mean hit enter. Now you have this value. Now you see that it's ranging from 0.0312 to 0.0781. Let me view this. Hold on. I'll just recompile this again. And then I'll give it a different name. I'll call it as H3 and this show. Now we'll do imshowpair H23 montage.

Try to change this range for our Canny method and see what happens. I'll call it as Edge 4 as it goes to Edge IMG2. Then I'll provide the range from 0.01, 0.09. Go ahead and view our Edge. This is much, much better Edge Detection when compared to the previous one. What I'm trying to show is if you want to make it much better, you can also change the ranges in which it's doing its Edge Detection. For that specific algorithm like we have done last time on this one Fido imshow it to this was not as we have expected so let's try increasing it more so we'll take this one but instead of doing two times threshold we'll do three times or four times less to four times and let's view our image it's not working it's two three times really properly so what happens let's see if we can reduce it make it 0.5 this is how it works So, just play around with different threshold values and try getting the required value for your edge detection.

So, most of the time you will be able to reduce the noise by increasing the threshold value and get the only edge detection that you are looking for. And by changing the range, you will also be able to get your exact edges. This is really helpful. Now also you can try multiple methods like we did last time here in our previous lecture LoG, Prewitt and Roberts and also other methods. Hope you understood this lecture and I'll see you in the next one. Thank you.

Do you remember in the starting of the lecture we did this edge detection with two times of the threshold and we have got our results something like this where we are missing some of the edges. In order to overcome this, you can try reducing your threshold value. So instead of doing two times, I'll do 1.5 times to I am sure, see now you are able to detect all of the edges. Since there is some little bit of noise, you can also reduce it by selecting the exact value like I did.

My guess was 1.5. You can also try 1.4, 1.3 or 1.4, 1.5 or any other values that will really help you. getting rid of this noise I hope this helped you a lot thank you

## 9 - Morphological Operations

1 -Morphological operations part-1
==================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/22.m')"`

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

Now everybody in this lecture will be discussing about how to do morphological operations such as erosion, dilation, opening and closing. For that I have created a synthetic image. If you want to take a look on that image, this is how it is. This is our synthetic image. It has a black spot in the middle of this white square and there is a separate white square here. The next thing that we will be doing is to make a structuring element. strel. It starts with the keyword S-T-R-E-L and then you say what kind of structuring element do you want.

So you want type, you want a structuring element of type this or diamond or rectangular or square, right? There are multiple options. It will be getting started with diamond. It will give us actually minimum size of 5. Sorry, my bad. I'm not starting with diamond. I'm starting with this. Now, with this one, let's go ahead and do imerode. Let's go ahead and turn it. But I'm not doing this in here. I'm just trying to, I'll be doing both of these in the command window.

So I'm just trying to show you here, this is what is our synthetic image. You don't need to understand everything, how I'm creating this entire thing, but if you want to understand how I did this, I'm just taking specific pixels from the image and I'm equating it to 1 to make it bright and to make it dark and equating it to 0, the specific pixels from the image. All right, so that was the short explanation about how I'm creating the synthetic image, synthetic digital image.

Now, we'll be using that image over here. So, we'll be working most of the time in this command window. So, I did erode, I'll call it as erode. First of all, I'll do this over here. Say, hold on. Say, enlarge this. This is how our synthetic image looks like. Now, I'll be creating a figure 2 on this. Now I'll show the results of my erosion here. You can see I'm applying erosion. I'm doing a morphological operation of erosion using the disk size of 5. I was successfully able to remove this bright region, bright square, smaller bright square and this dark spot has been enlarged and the brighter area of this square, the larger square has been decreased.

Now, let's go ahead and take a figure-3 and show. So, before that, we'll do dilation. As you can see, imdilate. For that, I'll have to take my binary image. So, white has appeared on this figure-2, even though I'm already on figure-3. So, this is exactly opposite of what we've got in erosion. So, in dilation, you have the further increment in the bright area. If you compare between these three images, erosion, when you do the erosion, this spot has totally disappeared.

Figure 3 is my erosion, figure 2 is my dilation. So, in the erosion, the white or the bright spot disappears and the dark spot increases and the bright region decreases. But it's exactly opposite if you see the result for our dilation. The brightness increases and the darkness decreases, alright? Now we'll be looking at X equals to imopen, structuring element, sorry. First take the binary image, then structuring element, this, this place is raising.

So what is happening here? We were successfully able to keep almost all of the square, But we have removed the smaller white square. And what is opening? Morphological opening is nothing but erosion followed by dilation. Now, we will do the morphological closing. imclose binary. This does exactly opposite of what we have seen in morphological opening. This is morphological opening and this is my morphological closing. Based on this, you should be able to understand when you are going to apply morphological opening and morphological closing.

If you have to remove the noise from the image, you are going to apply morphological opening, and if you have to regain some part of the image, that is, if you have to get the bright region, then you have to go on morphological closing. So, most of the time, let's try to apply, my bad, let's try to apply this morphological closing on image, instead of applying it on the binary image, let's see how the result in this, I've applied morphological closing on this obtained image, and I've almost got my square that I've lost over here, we have also successfully removed this small bright region, which you can also call it as noise.

So I hope you have understood morphological opening and closing. There is a lot more to it. I will be looking at this in detail in the next lecture and I will see you there. So what I am trying to show you here is to apply first of all this Wiener filter so that we have this crack properly visible and also the noise. Now, what I will be doing is, I will be filling these holes using imfill. Now, let's see this image again. Most of the noise is gone. Now, let's just copy this and paste it over there in our actual file.

We also have compared it with the actual image. So, that we will be using. So, if we use, if we compare it with the original image, we will be able to see how much of the crack has been identified and how much of the noise has been removed. So let's go ahead and do it. I'll be calling it as imoverlay. So that's the keyword, that's the function. I'll be using row and then I'll go through and I'll show here. Let's go ahead and run it. What if I'm simply reversing it?

Now you can see that we were able to identify almost all of the cracks, right? I hope you have enjoyed this lecture. If you have any doubts, please let me know. in the Q&A section and I'll answer your questions.

2 -Morphological Operations Part-2
==================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/23.m')"`

![243.png](./images/243.png)
![244.png](./images/244.png)
![245.png](./images/245.png)
![246.png](./images/246.png)
![247.png](./images/247.png)
![248.png](./images/248.png)
![249.png](./images/249.png)
![250.png](./images/250.png)
![251.png](./images/251.png)

Hello everybody. Welcome to this lecture again. Welcome back. So, this lecture will be time to understand further in this specific topic. I will be using different kinds of structural element instead of simply using this type of structural element. So this time let's try to use rectangular, say 5 by 5. Now I'll do morphological opening and closing, but I'll be going forward with morphological erosion. Let's take quicker one, quicker two, gone, showing erosion.

There is a difference. You really try to compare what we have obtained when we did it using disk structuring element. Now, so you can go ahead and try this sort of morphological operation using a rectangular structuring element and see how the results change. You can do a morphological dilation, morphological opening, and morphological closing, but I'll be just showing morphological erosion because I'm trying to show different type of structuring element.

So, maybe you can also try to change the size, let's say 15, and then do the erosion, see how the result changes. This is how the result changes if you do have a bigger structuring element. So, try changing the size of the structuring element, type of structuring element, and also apply all the four types of morphological operations, erosion, dilation, opening, and closing, right? I'll be moving forward with the different type of structuring element.

So, let's use square. So, let's take a square of size 5. Let's take a 10. You see, these are all changes. So, there is a difference, right? When we are using the square and when we are using that. In the rectangle, if you are having the same size, nothing but simply the square. So, try changing it. Try to make it a shape of a rectangle by giving the different, instead of giving 15 and 15, try to give 15 and 10. Alright, let's try a different structural element.

This is a diamond. Take it. Let's take the same size again. You can see the result. It's like this. I've never used the sphere structuring element. Let's see how it will change. Let's try to take a lesser size. Let's take a size of 3. This is how the structuring element of sphere. If we use the structuring element of sphere and apply the erosion, this is how it looks. So please go ahead and try all of this. It will really help you in understanding morphological operations.

Please apply on all four of them. I'm simply doing erosion, but please go ahead and do erosion, dilation, opening and closing, right? What else do we have? So the types of structuring image that we can have are all this. So far we did square, clear rectangle, disk, diamond, right? We haven't done arbitrary tube. So maybe you can go ahead and try tube, arbitrary, arbitrary, then octagon, right? I'll be showing line. I will be getting back to you once I get the proper information regarding the structuring element of the line.

You can also do your own research on how to make the structuring element for the line. I think I guess that's all I got now and I will see you in the next lecture. Thank you. All right, so what I'm trying to show here, so what I'm trying to show you here is to apply first of all this Wiener filter so that we have this white here, so we have this crack properly visible and also the noise. Now what I'm doing is I'll be filling these holes using imfill, now let's see this image again, most of the noise is gone, let's just copy this and paste it over there in our actual file.

We also have compare it with the actual image. So that we will be using. So if we use, if we compare it with the original image, we'll be able to see how much of the crack has been identified and how much of the noise has been removed. So let's go ahead and do it. I'll be calling it as imoverlay. So that's the keyword, that's the function. I'll be using row and then my level 2 and I'll show here. Let's go ahead and run it. What if I'm simply reversing it?

Now you can see that we were able to identify almost all of the cracks. Right? I hope you have enjoyed this lecture. If you have any doubts, please let me know. know in the Q&A section and I'll answer your questions

## 10 - Finding Area, Perimeter , Centroid and Bounding Box of Connected Components

1 -Working with Regionprops Part-1
==================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/24.m')"`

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

Hello everybody and welcome back to this lecture and this lecture we'll be learning about regionprops there is a inbuilt function in MATLAB called regionprops based on that by using that function we'll be able to find out areas of the different regions within the image and also there are a bunch of other interesting things that we can do I hope you will be enjoying this lecture so bear with me until we complete this so let's take an image Let's take an image, downloads, and then I have this image.

Let's say I'm doing imbinarize on this one. Before I do imbinarize, I might have to convert it to grayscale. Let's call it as mgGray. And then what I'm going to do is I'll be getting a binary image. So let's call it as BW. imbinarize mg underscore gray. Let's just run it. Yep, no errors. I'm show BW. And this image is really good. But apologies. I really don't want to find out areas of this white region because this is too much. This doesn't look suitable for this task.

So let me go ahead and take a different image. I'll be taking the image from my previous example. This. Let's go ahead and run this. Now you can see that we have this image. Let me just do logical. Not on that one. So let's do it over here. BW is equals to not of BW. Run it again. I am sure again. Now you can see if you want to find out the area of this small noise as well as the area of this crack. It works based on the connectivity. So first of all you have to use bwconncomp.

I will be using 8 connectivity. Go ahead and run it. So we'll continue with regionprops. So let's say REG, regionprops, region. Now we'll have to give our connected components. We'll store the values in a table. We'll be finding out area, finding out perimeter, finding out centroid. These are enough as of now. Okay, I have one more thing is I can also include bounding box. Why is it not giving me any suggestions for auto-computing, for auto-computing the Keywords.

There might be some sort of error. Let's go ahead and run it as expected. As you can see here, there are these many properties that you can calculate. Convex area, sorry, label name, area, centroid, bounding box, SubarrayIdx, major axis length, minor axis length, eccentricity, orientation, convex, convex image, convex area, circularity, image, filled image, filled area, euler number, extrema, equivalent, diameter, solidity, extent, and Weighted, centroid, mean intensity, minimum intensity, maximum intensity, right?

So it says that table didn't match any of these. I've used it before, but I'm not sure why is it not taking any of this, but no worries. Let's just take it off. I'll go ahead and run it. Now it takes it, right? Now, if I have to store all of the area values in one variable, then I'm going to say, I'm going to take variable called areas and on the right side I will do region dot area if you also want to store the indexes then you can do this index values similarly you can do the same thing for perimeter and centroid as well so go ahead and run it yep now so as we have been trying to find out the area area and perimeter centroid and bounding box so let's go ahead and do it region dot area.

region.area, I'm more comfortable for using command window, reg.area gives me this table, you can see, we have all these values, areas for different connected components, as you can see, this is our maximum area, you can also find out that using max of reg.area, right, 5833, you can also get the minimum of region.area, right, we have a minimum area of one area, So for example, if you want to get the bounding box for our image, how are we going to do that?

For that, just take a for loop, which starts from 1 to size of our bounding box. So I'm calling my pBox is equals to region.BoundingBox, reg.BoundingBox. Now, rectangle, give me a minute. So, as you can see, we are trying to find out bounding box for this one. It should have this bounding box, I, comma, this one, line width 5. Let's go ahead and run it. The line, go ahead and run it. Go and check rectangle function. So, I need to write position, line width, edge color.

As you can see, these are my bounding boxes. My bad. MG underscore gray. I'm trying to show this and this again. Let me try to run this again. This is better. We can see all the bounding boxes within the image except the cracks. Just ignore these outliers. This one and this one. We have obtained the bounding box. Now I'll show you if you have to clear off the noise with small areas. How are you going to do it? Let's call bwareaopen. There is a built-in function called bwareaopen.

It provides the... binary image BW

2 -Working with Regionprops Part-2
==================================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/24.m')"`

Hello. Welcome back, guys. I was trying to explain bwareaopen, but before that, I want to show you a few more steps so that you apply bwareaopen properly. All right. So first of all, I want to show you what does bwareaopen does. OK. And let's go to documentation. Over here, it says that bwareaopen removes all connected components or all objects that have fewer pixels than bwareaopen. Okay. That means if I specify bwareaopen, my first input would be the binary image and the second input would be my number of pixels.

Let's say 50 pixels. Then it will remove all the pixel values on all the areas less than 50 pixels. It will remove all the connected components less than 50 pixels. All right. This operation is known as area opening. That's why there is a built in function in MATLAB called bwareaopen. Okay, so how do we know that which what should be the value of p if we don't know what are the areas of the connected components? To get the areas of the connected components as we have seen before if you see reg.area we have all this we have all these areas listed randomly it's not it's not in in any specific order so let's write this rewrite this and I'll rewrite this in descending order.

So sort reg dot area, remove this. So now it is in descending order. If you look at this properly, the highest area is 5833. The second one is 5174 and third one is 308. And if you look at our image, imshow mg underscore gray, but I want to display the binary image, not the grayscale image. So I'm sure BW. In this one, you can see we have all the noise present around these cracks. This crack has the highest area and the noise has the lesser area, right?

As these are very small circles or some of them are not exactly circles, but different types of shapes. But they have lesser area when compared to the actual crack. All right, so what we can do is we can apply bwareaopen and give the specific area to remove all of the noise. So as of now, we have observed that if we do bwareaopen and give the first input as BW and the second input as 195, let's see what happens. BW_Open is equals to bwareaopen BW, 195.

I'm sure BW_Open. So we were able to remove almost all of the noise except this one and this one now what is the next so that means the the the minimum area that we have given as an input to this bwareaopen function is not enough to remove all of the noise then we have to move to the next higher area that is been listed in our descending order area so if you move backwards move to the top over here you can see that after 195 you have So, if I write 308 or more than 308, but it should be less than 5174, then I might be able to remove all of the noise.

Let's go ahead and try it. So, I'll be writing 310 instead of 308. I'm sure you can see that I was able to remove all of the noise just by using this simple trick. I hope this will be useful to you and this is really handy when it comes to removing noise from binary images. You will really appreciate it. Please go through this lecture once again so that you understand it properly and try to apply in your own image dataset. All right. I'll see you in the next one.

Thank you.

## 11 - Log and Gamma transformation of Digital Images

1 -Log transformation
=====================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/25.m')"`

![275.png](./images/275.png)
![276.png](./images/276.png)
![277.png](./images/277.png)
![278.png](./images/278.png)
![279.png](./images/279.png)
![280.png](./images/280.png)
![281.png](./images/281.png)

Hello, everybody. As we have discussed in the theoretical part, I hope you have understood that we can implement the log transformation using s is equal to c into log of 1 plus r. And r is our digital image. So I have already read my digital image and I'm converting my digital image, RGB digital image into a grayscale image using im2gray. Now what I'll be doing is, I'll be calculating, I'll be converting this to double, because in order to process these images, it gets very easier and really friendly for digital image processing to convert the image to double, of type double.

Alright so let's calculate c value so l minus 1 that is 2 power 8 minus 1 is 255 divided by log of 1 plus maximum intensity of the image i that is 1. Alright now log transformation is s is equal to t into log of 1 plus the digital image itself. Now, imshowpair. Go ahead and run it. As you can see, we have this, we have a difference in this image on the left side. That is the original image. On the right side, there is this log transformed image. There is a difference in it.

Anyway, you might or you might not be able to identify the exact differences, but it has a better contrast and better brightness, if you see it properly. Now, since we were unable to find out the proper difference, let's take another image. Let's say, let's say we are taking a cameraman, just go ahead and process it. Now here you can see there is a clear difference between the image on the left side and on the right side. So this is my original image on the left side and this is my log transformed image.

If you want, you can also be choosing this command window. I'm sure white gave me the white image, should have given me this image. See it has a better brightness when compared to the image, the input image. I hope you have understood the difference. You have plotted the difference between these two, right? It has a much better contrast adjustment and better brightness when compared to the original image. That's how log transformation is useful. And especially if you are dealing with X-ray images, log transformation is really, really helpful.

I really suggest trying with some X-ray images. They take some X-ray images which has some dark spots, some bright spots, some of the dark spots, and when you apply the log transformation, it doesn't go over brightening to the bright spots, but it brightens the dark spots. That is really cool. Now, let's try to use a different image this time. Let me run this again. You can see it has a better brightness. The right image has a better brightness. Likewise, I suggest you to try different kind of images.

I hope you have understood this lecture. I will see you in the next one. Thank you.

2 -Gamma Transformation
=======================

Run the code:

`octave --no-gui --no-history --quiet --eval "run('deep-learning/72.Fundamentals-of-Computer-Vision-2025/code/26.m')"`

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

Hello, everybody. In this lecture, we'll be discussing about power law or gamma transformation, or else it's also called gamma correction. The basic formula that we'll be using for gamma correction is S is equal to C into R power gamma. Here, this R represents the digital image. C is the multiplier, and gamma is the actual value that we'll use to change the brightness within the image to do the actual gamma transformation, right? Now let's see some use cases of our gamma value, its effects and its use cases.

So whenever the gamma value is less than 1, it brightens the image. And use case would be whenever you have to enhance the dark regions, you are going to use gamma less than 1. And whenever gamma is equal to 1, it doesn't change anything, it's just a linear transformation, a linear identity transformation. If you have the gamma value greater than 1, it darkens the image. This is used to suppress the bright regions within the image. Alright, so let's go ahead and do that in MATLAB.

So let's first of all take an image I. Alright, I'm taking this image. Now I'll be using gamma as less than 1. So as of now I'm keeping my C value as 1 and gamma value to be less than 1. We have learned S is equal to C into I power gamma. Alright, I think this makes it clear. Now once we are done with the gamma transformation, we will be displaying both the images and show there the original image I and the transformed image. But I think we are forgetting something.

So whenever we are processing these images, we will have to... Okay, let's first check if it's working. If it doesn't work, we'll have to convert our image I to double. Double and maybe we also have to convert it to grayscale before we convert it to double. Let's go ahead and run this right now. Let me save this. Let me run this again. Let's try converting our image to grayscale and then converting it to double. This works not. So once I convert my original image to grayscale image and then I convert it to double, type W.

After that I'm applying my gamma transformation then it works. Alright, let me check if it still works, if I'm not converting it to grayscale it works. Now you can see there is increased brightness. If you further decrease the value of gamma you'll see more decrease in the More increment in the brightness. So that's not suitable. We'll keep it to 0.5. That's better. Now, this was gamma greater than 1. Sorry, gamma less than 1. I will try gamma greater than 1.

Let's keep it to 2 on a set 3 and hit run. It darkens the image as expected. So this is what I was trying to show when it comes to gamma transformation. You can play around with the gamma values by using different images. I really recommend practicing with this so that you apply properly when you're working on an actual image, right? I hope you have understood and you had fun in this lecture. I'll see you in the next one. Thank you.
