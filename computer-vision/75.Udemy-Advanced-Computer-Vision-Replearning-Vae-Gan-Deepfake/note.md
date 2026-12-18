## 1 - Introduction

1 - Course Overview English
===========================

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

Very warm welcome to this course in advanced computer vision, which is completely developed in PyTorch. And this course is divided into two parts. In the first part of the course we'll be primarily talking about deep unsupervised visual representation learning. And in the second part of the course, we'll be talking about various generative vision models, including GANs and VAEs, as well as their applications. We'll start with the darker side of generative models, which are deepfakes, and then we go on to look into other applications.

Now, why PyTorch? It is production ready, and the transition from prototype development to production is extremely fast. And PyTorch supports distributed training and a lot of other tools, which makes PyTorch kind of a de facto standard for deep learning in computer vision. As of today, if you know TensorFlow or Keras, it's very easy for you to learn PyTorch. As a matter of fact, basic PyTorch will be covered in this course, as well as there is one more course in PyTorch, which you can pick up if you're new to PyTorch.

This course includes all the mathematical details of all the models with supported code and intuition. So even if you don't come from a math background, as long as you know very basic math like log of a by b is equal to log a minus log b, you should be able to follow the math and the code very easily. Now, let's talk about in detail the best part about the course. We'll talk about SOTA: multiple data augmentation techniques that make a neural network very robust; then we talk about deep unsupervised visual representation

learning techniques like Jigsaw, self-supervised contrastive learning. These techniques can help you build applications like person re-ID or celebrity recognition or face recognition. Other cool applications like look-alike, et cetera, which we'll talk about in the first part of the course. The second part of the course is right now in progress. We'll start with a paper where we talk about identity swap, one of the darker sides of generative models: how to generate deepfakes, as well as how to detect deepfakes.

We'll also be talking about controllable generation, both from a variational autoencoder perspective as well as a GAN perspective. And we'll also be talking about various GANs and their applications, and based on your feedback would be improving the whole course. I hope to see you in the course. Everything in this course is hands-on. You'll be able to learn advanced computer vision and various applications of those like street to shop, look-alike,

image search, etc. Also, we will learn very advanced data augmentation techniques which are used in production, to make your neural network very robust to unseen data. Also we'll learn generative computer vision in the second part of the course, and various use cases of generative computer vision, and we also talk about deepfake, the darker side of generative network, as well as various datasets related to deepfakes, and how could they be detected? So I hope you enjoy the course and help me to improve the course over the time.

Thank you again.

2 - Applications English
========================

![16.png](./images/16.png)
![17.png](./images/17.png)
![18.png](./images/18.png)
![19.png](./images/19.png)
![20.png](./images/20.png)
![21.png](./images/21.png)
![22.png](./images/22.png)
![23.png](./images/23.png)
![24.png](./images/24.png)

Let's talk about some of the applications of visual representation. So you can see one of the images here, which is taken from the Market-1501 dataset, which is used for person re-ID. This person re-ID task is originally used in tasks like person tracking, etc. So here the same person is being tracked by multiple cameras in various angles and you are given a dataset of this person at various occlusions. Your task is to label this person as the same person in all these images.

If you think of a video which consists of multiple frames, in that case, you have to assign the ID to this person at multiple frames. And as long as that ID is the same, you are able to track this person, or able to identify this person if he goes off the camera and comes back again. So to do this, one of the ways is to have your neural network understand very semantic representation of each of these persons so that as long as the persons are the same, their encodings or representations are really close to each other in the vector space.

This is one more task, which is street to shop. So basically, we do something like what you see in Amazon image search in their mobile application. So in this Amazon image search, you focus on the item in the photo the person added. And then you can search for a similar product from your Amazon catalog and show it to the customer. This task also requires you to understand very well semantic representation of various images which your model might not have even seen before.

This is one more task, which is consumer-to-shop clothes retrieval, which is very similar to street to shop. So here some consumer photos; you have to recommend products from your product catalog, so you can understand your consumer photos can vary a lot. One more task would be fashion manipulation. So here, given a person image, you have to completely redesign the outfit. So to do this, you'll definitely need some labeled data. So this you cannot train completely unsupervised.

But this unsupervised visual representation learning as a pretraining stage can help your downstream supervised tasks. We'll talk about these ideas in more detail in the first part of the course. Also be looking at Amazon Rekognition platform. It supports various tasks like celebrity recognition, face search, face clustering. Recently, Amazon came up with one more technology, Amazon One, which is a palm-based payment system. Here, it uses the palm imagery to generate very good, robust palm representations.

Representation learning is one of the very nice things to learn if you want to build any kind of production-level models, whether in vision, speech or language.

3 - Google Colab Setup English
==============================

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

Welcome to Colab. The good thing is Colab doesn't require any setup. That is the reason I built this course in Colab, so that people don't need to set up anything to try the course. As I mentioned, it doesn't require any kind of configuration. You'll get free access to GPUs as well as TPUs. But of course, the free usage is limited. All the code in this course I have executed in the free usage and it works fine. It also supports easy sharing through Git and Drive, etc.

So all you need to do is go to this Colab link and you also need to have some Google Drive account. They have also provided a basic feature overview. Let's get into that first. Colab is the same as a Jupyter notebook. If you have used a Jupyter notebook, it is composed of multiple cells and you can start writing the code and press shift enter to execute a cell. Also the cell can be of text type, or type in the text. You can have Markdown or LaTeX kind of comments. The cell has been executed.

To access GPUs, you click on this Runtime, Change runtime type, here from the hardware accelerator. You can use GPUs or TPUs. Also you can execute all the system commands like ls. Let's try out a few more commands like pwd or ps minus ef to see the processes running, etc. Finally, also you can embed markdown in Colab, like I am using this markdown in my notebooks. Let's take a look into that for reference. You can go to the school level where we will get a better understanding.

Now, along with the course, you'll get the code, the Colab notebooks, data, images and models which you can upload to your Drive. Let's open any of the course notebooks. So let's go to image search. Open the basic image search notebook. The first cell is very important. We have to import drive and mount the drive. So once you execute this, you will be asked for an authorization code, which you can get by visiting this link and enter it here and you are all set to code.

Then if we do ls on content/MyDrive, you can see all your data, images and models which can be directly accessed just like a regular filesystem. That's all about Colab. We are ready to code. See you in the course.

4 - Course Structure & Important Notes English
==============================================

![40.png](./images/40.png)
![41.png](./images/41.png)
![42.png](./images/42.png)

Before we get into the course, I want to give you an idea about how this whole thing is organized as well as how to use the course effectively in Udemy so you can get the most out of it. This course is primarily divided into multiple sections where we have some introduction section, data science in NumPy and PyTorch introduction. Then we go to Image Search, then we talk about multiple data augmentation techniques. Then we talk about softmax, but we think of softmax little differently and we see different properties of softmax.

Then we talk about the two-stage training process and set up the context. After that we have Jigsaw as well as visual representation learning. Then we have NPID and PIRL, and the code of both of them, as well as we have SimCLR and SupCon and the code of both SimCLR and SupCon. And then you'll have the practice test as well as one section. Also, I'll be adding more assignments to the course. Now, if you have not used Udemy before, there are various features in Udemy which you can use for the smooth learning.

One of them is playback speed: if you click here, you can choose to make the playback speed faster, like one point five X or slower, like zero point seven five X. If you feel like I'm talking really slowly, or talking very fast. Also, you can choose the setting of your video playback. If you don't have a very high speed network in the setting, you can choose the quality of the video. The lower the video quality, the streaming will be faster, but the quality will suffer.

Also in this video at the end of the video, you'll be prompted to give feedback saying that how well this particular video section went, you can give some honest feedback here for me to improve the course. Also in the course, you will have to solve the quizzes, test your skills, what you have learned in all the areas in the course of the section mentioned with code in the first lecture, you will have the resources available which you can download and then upload to drive.

Also, it is very important for me to have some meaningful feedback from your side. So it would be very helpful if you give me some meaningful feedback to help and improve the course. Also in the Q&A section, you can ask questions. I'll be happy to answer those. But before writing a new question, you should always search for the questions if it is already been answered before. That's all I wanted to mention here. Hope you enjoy unsupervised visual representations learning.

## 2 - Data Science in Numpy & Pytorch code Background

5 - Data Science in Numpy Part1 Code English
============================================

See the code [here](./1.ipynb)

Welcome to the introduction to NumPy. I'll try to cover most of the data science related functions that are being used heavily, but as I am releasing this course in stages, based on your questions I'll be adding more functions to this. So, what is NumPy? NumPy is the fundamental package for scientific computing in Python. It supports very high-performance multi-dimensional arrays for tasks related to linear algebra, data science, calculus, et cetera.

So how to create a NumPy array is very simple. All you do is np.array and pass a list. If you pass a single-dimensional list, the shape of a1 will be single-dimensional, and it is only three. Here you are passing a list of two elements, both of them having three elements. That's why the shape of a2 is two cross three. Let me show you this one. See, here I have this list 1 2 3 in a list of a list. The dimension of this kind of array will be one cross one cross three.

The second is multiplication. As we know we can multiply an m cross n dimensional matrix with an n cross p dimensional matrix, and we get an m cross p dimensional matrix. So if we multiply two cross three with three cross two we'll get a two cross two matrix, and we generate the numbers using NumPy's random.rand function, which generates uniform random numbers between zero and one. Let's go to this cell and see the values. Dot product is very important.

As we'll be talking about a lot of loss functions which require dot products. So dot product, by definition, is a scalar where we multiply each individual element of vector a and vector b and then sum it up. So I'm taking a and b, and printing both. So the first one is a, the second one is b. And the dot product between a and b is 23: the products of the components are added up, 2 plus 9 is 11, then the last product, which is 12; 11 plus 12 is 23. 11 plus 12 is 23.

Also, norm of a vector is very important. So NumPy has a linalg library through which you can take the norm of this vector 2 3 3. That will give us the norm. And then if we divide the vector by its norm, we can normalize it into a normalized vector. If you take the square of these components and then sum it up, it is always one or close to one, based on the floating point precision your system supports. Let's say, we sum the squares of a_normalized, which is 1.0.

Now I want to introduce one new package, which is SciPy, which supports a lot of scientific computation, as well as it has a lot of built-in metrics. So let's consider the cosine similarity between two vectors. So the cosine similarity between two vectors is defined by the dot product between them, divided by the norms of both of these vectors. If it is normalized, then the norm of the vector will be 1.0. Then the cosine similarity is nothing but the dot product between them.

Let's verify this below. Now, SciPy has a cosine similarity metric, which is implemented in scipy.spatial, but it implements something like one minus the similarity, so it is more like a dissimilarity. So please bear that in mind if you are using cosine from SciPy. So as usual, we take a and b, and normalize them. And when we have the normalized a and b, then if we take the dot product between them, then that's going to be the cosine similarity, and we can do the same thing using this function. We take the normalized a and normalized b, then we pass metric equals cosine. But this is the dissimilarity. So to get the similarity, you have to do one minus the cosine dissimilarity, and that should be the same as above. There is also one more similarity metric, Euclidean similarity, which is related to the cosine similarity if the vectors are normalized. Euclidean distance is defined by this equation, where each component's difference, absolute value, is squared and summed, and then you take the square root of it.

So we can do this using cdist with metric Euclidean on the normalized vectors. And basically we're computing the same thing with this, and we can do the same thing in NumPy. So we take the absolute difference between normalized a and normalized b, square it using np.power and giving it the power of two. Then we sum it up, and then we do square root of this. So you see, we'll get the same value, but the decimal precision is different. One more very important operation is concatenation some vectors.

Let's generate two vectors a and b, both one cross three dimensional. So these two vectors are 3 2 1 and 3 1 3. Now, if you concatenate them on axis zero, it will become like this. So it is more like stacking the vectors one after the other. The same effect can be achieved with one more NumPy function, which is np.vstack, vertical stack. Similarly, we have horizontal stack; as the name suggests, it will do horizontal stacking of both the vectors,

one after another: 3 2 1 3 1 3. Now let's look at element-wise multiplication. So let's say two matrices a and b. So their element-wise multiplication should be one into three for the first element, then the second element, and so on like that. Let's see the result. You can verify this very easily. One more operation which is very important for data science is transpose, which we can do very easily with NumPy. So if we take a, I'm taking the one cross three vector and taking its transpose, it will be three cross one, which you can see here. Same thing if we apply it to a matrix. For the square case, like two cross two, none of the diagonal elements change: a_ii will be the same in the transposed matrix. But the off-diagonal elements swap places, and that's the definition of transpose: a_ij becomes a_ji in the transposed matrix. Next, a very important operation, squeeze, which removes single-dimensional entries. For this example I've taken it from the NumPy documentation, an array x, which is one cross three cross one. You can see the last dimension one is for the innermost list,

where each list is having only one element. So if you do np.squeeze without passing any axis, that axis is by default None. It will just flatten it. It will become 0 1 2 and the shape is just three, so it just makes it a one-dimensional vector. But if you pass axis zero, it squeezes only that particular dimension, and you will see it is three cross one. Now, if you want to squeeze in the second dimension, as axis equal to one, it won't be able to do that.

And you'll get an error like this which says cannot select an axis to squeeze out which has size not equal to one. This is also a very important operation, np.repeat. So the first line is very easy to understand: you're repeating three four times, 3 3 3 3. The second one, you create a two cross two array 1 2 3 4, which looks like this. Now you're saying repeat this two times; if you don't pass in the axis, it will just flatten and repeat it.

So what will happen: each individual element gets repeated two times like that. But if you pass axis equal to one, then you repeat across this dimension. So you get 1 1 1 2 2 2, and so on. Then if you repeat three times and pass axis is equal to zero, then it will repeat in this horizontal dimension. So the row 1 2 is repeated three times, and the row 3 4 gets repeated three times. Thank you. That's all for the NumPy introduction. Based on your questions in the course I'll be adding richer functions in this background section.

Thank you again.

6 - Data Science in Pytorch Part1 Code English
==============================================


See the code [here](./2.ipynb)

Welcome to the torch notebook. I've kept the link for the PyTorch documentation. PyTorch is one of the fastest growing machine learning frameworks. It has a dynamic graph model, and it makes your research prototyping to production path extremely fast and smooth. So the first step: we need to import torch and we need to define the device on which we need to keep the tensors. So device cuda:0 means, in a multi-GPU setting, I'm trying to keep my tensor in the zeroth GPU.

Otherwise, it's just CPU. First and foremost, see how to create a tensor. I'm using torch.rand function to create a vector, which is two cross three. You can check the shape of the tensor, which is two cross three, and the type of the tensor, which is class Tensor. Now all I am doing, I'm making this tensor go to the device, and as I am using a GPU runtime, this particular tensor will be attached to the GPU. So if you do .to(device), you can see this particular

tensor is sitting in the device cuda:0. As usual, torch also supports matrix multiplication. I'm creating matrices two cross three and three cross two. If you think of matrix multiplication from a vector perspective, you can think of the first row of the first matrix as a row vector, and the first column from the second matrix as a column vector. So when we're doing matrix multiplication, this is nothing but the dot product of the first row from the first matrix and the first column from the second matrix, which we can verify here: 2 into 2 is 4, plus 2 into 2 is 4 again, which is 8, plus 1 into 2, which is 10. As in NumPy, torch also supports element-wise multiplication. So we have taken two vectors here, two cross three dimensional, 8 8 2 5 4 6, and the second one is 8 1 5 6 3 2. So if you multiply element-wise, you get 8 into 8, 8 into 1, and so on; two into five is 10. This is called element-wise multiplication, and this will come in very handy when you see the code in the upcoming videos.

As NumPy, PyTorch also supports dot product between two vectors, and so I have created two random vectors. Both are one cross three dimensional. And then if you do the dot product between v1 and v2, it gives you an error saying that it expects 1D tensors. So we have to remember that torch.dot does not support multidimensional dot product. So in that case, you need to use torch.matmul, matrix multiplication, because the return value depends on the dimensions of the input matrices.

But in case you need to do that on product, what you can do is use the squeeze function, which will remove the dimension one from this particular axis. So basically, your vectors will become 1D like this, one dimensional, and then you can use dot product. As we have seen in NumPy, torch supports normalize in the torch.nn.functional package. You import this as F and then you can use F.normalize on a particular vector. And we can verify, as we have done in NumPy,

the norm of a normalized vector is always equal to one or close to one, using this line, which is torch.pow of individual components, then sum, and then taking a square root of this. Next is cosine similarity, so we take two random vectors. You can think of these vectors as 10 cross 128 dimensional, so you can think of these vectors are the representation of your 10 training images, which are 128 dimensional.

Then you define this class as nn.CosineSimilarity. And then if you do this cosine similarity between input1 and input2, you'll get these 10 numbers, which is nothing but what is the similarity between the first training example from input1 and the first training example in input2. That would be the first number. We can also do this using torch.dot function and torch.squeeze. So here I have taken one cross three dimensional vectors, v1 and v2.

Then we normalize them, v1n and v2n, and then we compute the cosine similarity between v1 and v2. And as the vectors are normalized, if we do the dot product of v1n and v2n, that value should be the same as the cosine similarity between v1 and v2, which you can see here. That's all for a very quick intro of PyTorch. Based on the questions you have in the course, I'll be adding more PyTorch functions as and when required. Thank you.

7 - Data Science in Pytorch Part 2Code English
==============================================


See the code [here](./3.ipynb)

Let's look into a few more torch functions, which will be really helpful for you to understand all the code that is provided in this course, as well as any other assignments. One of the very important functions is torch.eye, which basically creates an identity matrix. So if you pass only a single number three, it will create a three cross three identity matrix where all the diagonal elements will be one and everything else will be zero. Also, you can create identity matrix, but it doesn't have to be a square matrix.

So if you pass torch.eye with three cross five, it will have three rows and five columns. And all the diagonal elements of this identity matrix will still be equal to one. As you can see here, one one one you can extend this idea further. You can create identity matrix with three rows and two columns, which will look like this, and all the diagonal elements of this will be called one. There's also one more very important function, which is torch.cat. In NumPy you have np.concatenate, as well as horizontal stack, vertical stack.

So let's say you have two matrices: a, which is two cross three dimensional, and the other one, b, is three cross three dimensional. So if you concatenate a and b, the default axis is equal to zero. So what will happen? It will just stack them one after the other. So you can see here. Two two one one one one two one two two one two one two one. That is the second matrix, which is three rows three columns. So as long as both of these matrices have the same number of columns, you can stack them like this using cat.

This is the same as if you do vertical stack in NumPy. Now, if you are thinking how to do horizontal stacking, in that case, you have to provide axis equal to one. But for this case, if you do this, it will fail because one is two cross three and one is three cross three. So you cannot stack them horizontally. Now, let's say we transpose the first matrix with a.T, and let's see the shapes, which is three cross two and three cross

three. So they have the same number of rows. So now if you do a concatenate on axis one, you will see it will stack them horizontally. This is also an important function, torch.unbind. It basically removes a certain dimension from your tensor and in return gives you slices along a given dimension. So what does it mean? So let's say I generated a matrix c, which is three cross two cross four. Now if I unbind on dimension zero, what will happen?

It will give you three different matrices in a tuple, which is represented by f, and all these matrices will be two cross four dimensional. So if you see here, I printed f0, f1 and f2, which look like this. So f0 is two cross four dimensional; this is nothing but the first innermost matrix, 1 2 2 2 and 1 1 1 3, which is this one, which is two cross four dimensional. Similarly, if you unbind on dimension one, which is of size two, what will happen? You will get two matrices, both of which will be three cross four dimensional, which you can see here.

There are multiple ways to calculate the pairwise distance in torch, so let's specifically calculate the Euclidean distance. The formula for the Euclidean distance is the same as this if you put p equal to two. So all you have to do: define Euclidean distance as torch.nn.PairwiseDistance with p equal to two. Now, let's say we create two inputs, input1 and input2, both two cross three dimensional. Now, if we calculate the Euclidean distance between these two matrices, we'll get two numbers.

The first number is the distance between the first row vector of input1 and the first row vector of input2, to be more specific. This is also very useful, which is searching for top-k products, torch.topk. So let's say I create a three cross four dimensional matrix, which looks like this, and I say, give me the top three numbers from this matrix. So what will happen? It will give you the top three from the first row, which is ninety-nine,

Eighty two and sixty two. Same goes with the second row and the third row. This is also a useful function, which is torch view. What it does is basically allow you to view a tensor in a different shape. But it doesn't make an explicit copy of the tensor. That way, it allows you to do really fast and really efficient reshaping, slicing, etc. There are some functions like reshape, flatten, etc. which can either return a view or a copy of the tensor, so we cannot really rely on whether it's a copy or a view when we are using these reshape, flatten kind of functions.

Now let's see what it looks like. So first, I create a random vector, which is one cross four dimensional, which looks like this. Now, all I'm saying is view it as a 1D vector rather than a 2D vector, so the dimension of the vector becomes only four. So it just flattens it. That's all for this video. Based on your questions, if required, I'll be adding more torch functions.

## 3 - Pytorch AutoGrad

8 - Pytorch AutoGrad English
============================


See the code [here](./4.ipynb)

Welcome to this notebook of torch autograd. Autograd is basically PyTorch's automatic differentiation engine that helps us to train the neural network by calculating the differentials with respect to the loss function quite easily. So if you know, a neural network is nothing but a lot of nested nonlinear functions that are being applied in a layer-wise manner to get the final output where you calculate the loss function. So a typical neural network, irrespective of whether you're training it in a supervised manner or unsupervised manner, like the metric learning approaches we talk about in the other course on deep unsupervised visual representations, you train the network in two steps: one is forward propagation and backward propagation. In forward propagation

your input data will pass through these layers. You get the output, you compute the loss using the loss function. Then you back propagate and keep calculating the derivatives of the loss with respect to each of the weights and biases. And in this process, you do gradient descent and you are optimize your neural network. Let's see what exactly happens internally. So let's say you have you an X, which is just one. You have your W, which is just two, and you have your bias, which is just three, and you are calculating y, which is w x plus b.

It is just a linear equation. But if you think of a neural network, this W might be a matrix, and this will be W1, W2, W3 into X. And on top of that, there could be some nonlinear activation like sigmoid or maybe ReLU. So let's say we calculate y equal to wx plus b, and then we do y.backward, and we can see the gradient with respect to x, and that will be equal to two. Why is that? Because we are taking dy by dx. So when you do that, it is just two.

If you know how derivatives work, you can easily see that dy by dx, or delta y by delta x, will be just equal to w, or two. That's what you'll see in x.grad, as two. Similarly, if you do dy by dw, it will just be equal to x, which is equal to one. And if you do dy by db, the way partial derivatives work, this part becomes constant. So d/db of this becomes zero and d/db of b is just equal to one. That's why you see two one one. Let's create a two layer computation graph.

So you have w1, b1, and this is your first layer, and you have w2, b2. This is your second layer. So layer one is w1 into x plus b1. Layer two is w2 into layer one plus b2. So if you expand this, it becomes w2 into w1 x plus b1, plus b2. Once you do that, if you do layer2.backward and if you print x.grad, w1.grad, you see these values. Let me explain to you why x.grad is eight. So if you do d/dx of layer two, basically a partial derivative, what you end up with is d/dx of this part.

So only this part matters. Everything else is treated as constant, the way partial derivatives work, and everything becomes zero. So d/dx of w2 into w1 into x is nothing but w2 into w1, which is two into four, which is equal to eight. So this is so this is the way you calculate the gradients. Let's see what we typically do when you train a neural network. So let's say you have some Input X, which is 10 cross five dimensional, which will be passed through a single linear layer, so there is no nonlinear activation.

All that will happen is W into X plus b, whatever we have seen above, and this linear layer is five cross two dimensional. So ultimately, for each X, you'll be getting two numbers and the end of your neural network or computation graph. And let's say you have your true values y for all these training examples, which is 10 cross two dimensional. Then let's say we create an MSE loss, or mean squared error loss. We define our optimization, which is stochastic gradient descent.

With a learning rate of 0.01, we do the prediction by passing all this through this linear layer, then we calculate the loss, and then we do loss.backward. Once you do this, you can check linear.weight.grad, which is nothing but the partial derivative of loss with respect to W, and the bias, or dL divided by db, which is the bias gradient. Then generally you do optimizer.step, which is nothing but you're optimizing the weights of your neural network by taking a small step using the gradients, which is nothing but the way it gets updated: w is w minus alpha, which is the learning rate, into dL by dw.

The same thing is written here: weight minus learning rate into weight.grad.data, and then we are just printing the loss. This is just for one step. So you keep doing this once you define your neural network or computation graph for a number of iteration. Let's see exactly the torch pipeline for training a neural network in the next video. Thank you.

9 - Custom CNN in Pytorch English
=================================

See the code [here](./5.ipynb)

Welcome to this notebook on custom CNN, where we build a very small custom CNN and train it using CIFAR data. The first part of the code, nothing changes here. We have already seen this in the torch pipeline. Then we load the CIFAR-10 dataset; nothing changes here. We are loading the training dataset as well as the test dataset, because we'll see the code of validation using our model in this notebook. So to load our test dataset, all you have to do is pass the flag train as False.

That is, if you load the test dataset; if you pass the flag train as True, it will load the train dataset, as we have seen in our last torch pipeline. You can check the size of the images. The number of channels is three and the image width and height is 32 cross 32. We have just gotten the first image, which is a frog. Now for convolution, we'll be using torch.nn.Conv2d. This API takes the number of images, or the batch size, number of input channels, the size of the height of your input, and the size of the width of your input, as arguments.

What's important is the number of channels, C; this is three, and I'm using a batch size of 100, so N is equal to 100. So the output will be this. More specifically, the output when you pass it through this Conv2d API is governed by this equation. So the output is very simple: height out will be equal to height in plus two into the padding; padding zero and padding one are for height and width. We can use different kinds of padding, or asymmetric padding, but for simplification, let's use the same padding.

So height out is height in, plus the padding, minus dilation into kernel size minus one; if you are not using any dilation here, that is just the kernel size minus one, then the standalone minus one, all divided by the stride. Again, we use symmetric stride: stride zero and stride one are the same, equal to one. And we take the floor of this. So that's what happens in a typical image convolution when you use torch nn.Conv2d API. So to create a custom ConvNet, you have to create a class and you have to make sure the class inherits nn.Module from PyTorch.

Then in the init, you call nn.Module's super on itself. Then, to simplify, the first layer takes an input of three channels, outputs 16 channels, with a kernel size of five, with stride equal to one, and padding equal to two. Then we have ReLU as the nonlinear activation, and max pool. Layer two is exactly the same. So if you consider a three cross 32 cross 32 image, through these two layers the output will be 32 cross 8 cross 8 dimensional, which is 2048. So then we have a linear layer, which takes the 2048 dimensional representation to the number of classes; in CIFAR there are 10 classes. So the linear layer is just a classifier from the 2048 dimensional representation to the 10 classes. In the forward function, the input first passes through layer one, then through layer two, then the reshape; you remember reshaping with minus one, we made this 2048 dimensional, then pass it through the fully connected layer.

And then we get these 10 numbers. So we initialize the network like this, we define our criterion function, which is CrossEntropyLoss because we are using 10 classes, and we have our optimizer, which is Adam, with the learning rate. So to train the model we'll do exactly the same thing as what we have done in our last video with the training pipeline. I'm training this for five epochs. Now we're also testing the model. First we put the model in the evaluation mode.

Then you have torch.no_grad. What this will do: this disables the gradient propagation through this model. Then it goes through the test loader, gives the images and labels, passes them to the model, and we see the predicted using the torch.max function, which we have already seen before. And then we see how many predicted are equal to the true labels, and then we sum it up. And then what is the accuracy of this on ten thousand test images? It is sixty-seven point seven percent, which is really OK. That's all on custom CNN. Hope you play with this notebook and come up with your own custom CNNs. Thank you.

## 4 - Faiss & Image Search Hands on Dont skip

10 - Image SearchBasic & Cluster English
========================================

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

Welcome to the section on image search. We'll be talking about robust visual representation throughout this course. What is the use of robust visual representation? One of the primary use cases of visual representation is that it lets you do image search, face or clothes retrieval. The same representation will help you in all these tasks if you have a very good representation through your neural backbone. In this section, we'll talk about the library Faiss, which is published by Facebook Research, which implements the ideas of multiple papers, primarily Billion-scale Similarity

Search with GPUs. Mind you, this paper is very hard to read, and unless you have a very good understanding of GPU registers, et cetera, you won't be able to understand the details of it. We will not go into the mathematical depth of Faiss, but we'll see from an application perspective how Faiss helps scale image search. Also let's see what is the primary problem statement in image search. This image is taken from this paper, Billion-scale Similarity Search, which shows the transition on the YFCC

100 million dataset: given a source image and target image, How you can generate a smooth transition graph through image similarity. This is done in such a way. The path in between source and destination is 15. Let's look into the problem statement. What is a basic image search? Let's say you work in a retail company like Amazon. You have a lot of clothing dataset and you have your backbone, which has very good representation of clothing appearance.

Let's say you have one million catalog images. What do you do? You pass it to your backbone CNN. Let's say you get this feature vector, which is d-dimensional. Typically in this course we'll see in most of the cases these are 128 dimensional. But of course, you can have high dimensional vectors here as well once you get this one million vectors for your catalog. Let's say you store it in a disk or, let's say, some database like MongoDB, which works very well with vectors.

We call this y_i, where i is between 0 and L, here L is one million, and each y_i is basically the d-dimensional vector of the whole catalog. Now let's say a customer through the Amazon shopping app searching for a product which is similar to this, then what? Do you pass this image through your backbone? Then you get this feature vector for this particular image, which is again d-dimensional. Then you have to search your database for all the vectors which are very similar to this query vector.

And let's say you find the top five, or k nearest neighbors, for this query vector from your whole catalog. Typically you do this by a similarity, mostly like the Euclidean distance metric. Why Euclidean? Because it has nice properties in higher dimensional vectors. So you want to calculate the distance between x and y_i for your whole dataset and then find the top k nearest neighbors of x. Now you can think of you need to do this in real time and as you catalogue, keep on increasing.

Your search will take more and more time. Now the question is how to optimize this basic search. The Faiss library helps you specifically in doing this. One more way you can search is cluster search. As usual, You have your huge catalogue, one million. Let's say you create this feature vector done in the database. Then let's say you run a clustering algorithm, let's say k-means, which again uses Euclidean distance or similarity. And let's say you generate some k clusters where each cluster has similar products, as long as your neural network is very robust in terms of image representation.

Now, once you have your model, let's say your customer uploads an apparel image for which she wants to find out similar apparel, similar jeans. You pass it through the backbone, get the encoding; basically the k-means model, specifically, will do a prediction of the label, in which cluster this particular feature vector belongs to. Let's say that is the nth cluster. Then we can find out all the feature vectors which belong to that nth cluster, which will be a small subset of your whole catalog.

Then with this feature vector you can search against such a small subset, with a basic search, to find out the top k. We'll be again using our favorite Euclidean similarity. Of course, you can understand this will be much, much faster than the basic search because we are searching only a small subset, not the whole catalog. Still, let me remind you one thing. Your clusters will be as good as your representations are; if the representations are bad,

This cluster search might give you a really bad result. In that case, it is possible this jeans might fall into a cluster where it is mostly skirts. Most of these images are taken from DeepFashion. I have included a link here. In the next video, let's see how Faiss can help us in scaling this cluster search and basic search.

11 - Faiss Overview English
===========================

![59.png](./images/59.png)
![60.png](./images/60.png)
![61.png](./images/61.png)
![62.png](./images/62.png)
![63.png](./images/63.png)
![64.png](./images/64.png)
![65.png](./images/65.png)

Now, let's look into how Faiss helps you optimize the search time. Faiss is a library for very efficient similarity search, as well as cluster search, on dense vectors. What do you mean by dense? It is very large dimensional vectors. As a matter of fact, Faiss is so optimized it can search in sets of vectors of any size, as long as they fit into memory. This is written in C++, which is one of the reason you can think of why it is so fast. And it is.

It has wrappers for Python and NumPy, which you can see in the code. It supports various kinds of similarity metrics like the Euclidean metric, which we have seen, as well as dot product or cosine metric, as long as the vectors are normalized. The implementation of k-means as of 2017 is the fastest implementation, for both an exact search, and also they have something like approximate search or compressed-domain search in terms of the GPU implementation. Let's see the code of Faiss and how it compares with the very basic search code.

12 - Basic Image Search Code English
====================================

See the code [here](./6.ipynb)

In Colab, open the notebook basic search with ResNet ImageNet. So the first thing, you mount the G-Drive; this might ask you for some authentication. Please go to the link, copy the authorization code and paste it here. You should set up a structure like this with all the resources provided with this course. So we are using the same ResNet class, which is written using ResNet-50 trained on ImageNet as a pretrained model. We have the forward function, which passes the image through the backbone, and flatten the representation into a 2048 dimensional vector. Then, depending on whether we have CUDA or not, you will get the model and move the model to the GPU or CPU and put it in eval mode. Now we'll define the data. We have a very simple normalize function and unnormalize function. We are doing this unnormalize function just for good visualization.

So for normalization, generally per channel, what we do is the normalized value is the value minus the mean, divided by standard deviation. So similarly, if you want to unnormalize, what you need to do is multiply the channels by the standard deviation and then add the mean to it. For CIFAR-10 we have the channel means like this, for zero one two, and the standard deviation per channel like this. But to keep it simple, I use 0.5 for this mean and standard deviation. Then we create the train set and train loader. We have a very basic transformation, ToTensor, and then we normalize all channels with the value 0.5, and we have the function unnormalize. Then we have the same dataset. Here, the path of the data is important. For the first time, it will be downloading. I have already run this cell before, so it won't download again. The first time you need to do this.

Also, it's better to do this in GPU. You can get the GPU by clicking here: Change runtime type and GPU accelerator. What this does is go through the whole dataset, get the 2048 dimensional vectors, and then store it in a pandas DataFrame, which looks like this, with the label of the images and the corresponding vector. And then we store it as an embedding pickle file in G-Drive.

So later we can use the same embedding pickle for our cluster search. I have already done this and it is already saved, so let me just load this. Now, let's query using any random image, which is our target. So we get this query image and also get the label, passing it through the model and get the vector encoding. Remember, this no_grad is very important to disable back propagation.

Then what we want to do is find the images which are very similar to this feature vector in terms of the Euclidean sense, when we are using this cdist function. We compare this feature with all of the feature vectors, which is around 50000 for CIFAR. Once we get the distances, we use argpartition to find similar images. Now let's visualize this. So our query image is a plane. Unfortunately, we didn't get any plane. We are using a pretrained ResNet, which is trained on ImageNet, not on CIFAR. This time we were lucky: given a query ship image, we are getting three ships in the top five. One more thing: argpartition does not necessarily give you the top five results in sorted order. We can print the distances here to see the distance between this and this and this. Hopefully, the distance between the ship and the other images should be more than the ship and the ship.

That's all, basically, for the first look. Let's see how we use these embeddings to do Faiss search in the next video.

13 - Basic Image Search With pertained Resnet cifar10 dataset Code English
==========================================================================

See the code [here](./7.ipynb)

Let's look into the code of basic search with ResNet, but this ResNet has been trained with the CIFAR-10 dataset. I have taken the model from this link where they trained various models on the CIFAR dataset and compared the accuracy. On ResNet-50, it is supposed to be ninety-three point sixty-five percent, I'm assuming top-one classification accuracy on the validation dataset. I have taken this model. So we have our imports. Just to let you know, when you're training or model quite hard and saving them, you should save it like this.

You save the model state dictionary, optimizer state dictionary, loss, epoch. You can also store learning rate, etc. And the ideal way to load the model is: first you load the dictionary as a checkpoint from the path, then you load the model state dictionary, optimizer state dictionary, epoch, loss, etc., and then you further retrain. OK, now let's look into the ResNet. This is the backbone ResNet class, which is provided in the code and has been taken from the huyvnphan PyTorch_CIFAR10 GitHub repo. Then we load the state dictionary and we take the backbone up to the 2048 dimension, so we don't care about the last layer. The FC is not needed right now. Then we have our forward function, where the image just goes through the backbone and then we flatten out the 2048 dimension. Let's run this. Then we initialize the model and put the model in eval mode. You see a message like All keys matched successfully. What that means: the keys of the pretrained model and the keys of the model architecture, all of them matched.

So our model loading is successful. As usual, we have CIFAR classes and we have our data loader. The only change in the data loader is that we are using CIFAR mean and CIFAR standard deviation to normalize the image. Then we have our train set and train loader. Then we have the code as usual for saving embeddings. I have already saved the embeddings, so let me load that, so we have 50000 CIFAR images. Let's check the dimension of the first vector,

which is 2048 dimensional. Then we have, as usual, our query and visualization. So given the query, it is getting these results; let's do this once more. OK, it seems strange, and probably the background region in the image is affecting it. I'm not sure what is going on, you guys. Please let me know your findings. That's the whole point of this course: for any production-level model, you cannot straightaway rely on supervised tasks to make the model very robust, generalizable; also the models should not only work with your training data.

To achieve all these goals, you should always divide your training process into a two-stage process, which makes your network very robust on unseen datasets as well as on corruptions. We will see some of these results and how to measure the robustness of the network in upcoming videos. Thank you.

14 - Cluster Search Code English
================================

See the code [here](./8.ipynb)

Cluster search: open this notebook, cluster search v1. This part of the code remains the same; nothing changes here. Then you load the embeddings we just saved as a pickle file. We import the KMeans clustering from the scikit-learn package. So you create a list of all the features from these loaded embeddings, and we create the KMeans model with the number of clusters 10, because we know in CIFAR-10 there are 10 classes. Then let's save this model in our models folder as kmeans_v1.m. You can load the model later using joblib.load. Then as usual, we get a random image from the training dataset. We also get the target label. Then we pass this image through our model to get the feature vector, which is 2048 dimensional. Then what do we do? Use that feature to predict which cluster this particular image falls to which is this particular line. Next, we have to find out all the images which are in that particular cluster, which is done way here.

Then we get the feature vectors of all those images as d_feats. Then, when we are doing cluster search, using the query feature we'll be only searching these feats, which are coming out after passing through the model. We again do our argpartition to find the top k. I mean, there is a bug here when re-executing the cell; I figured that out. You have to move the target tensor to the device. Otherwise, it is possible that your model might be on GPU and your image might be on CPU, which causes the problem. Finally, we executed all of the cells, and this is the result of cluster search. Let's execute it once more. The results are not so great. This is the whole point of this whole course. The way deep learning is being taught to train a classifier from scratch does not make your network really robust, especially when you're going through production level problems. Let's see the same result. And what happens if we use a backbone which is trained with CIFAR-10 rather than ImageNet?

In that case, at least, we should be able to see good results, right? Let's see that in the next video.

## 5 - SOTA Data augmentation Hands On

15 - Why Data Augmentation & History English
============================================

![66.png](./images/66.png)
![67.png](./images/67.png)
![68.png](./images/68.png)
![69.png](./images/69.png)
![70.png](./images/70.png)
![71.png](./images/71.png)
![72.png](./images/72.png)
![73.png](./images/73.png)
![74.png](./images/74.png)

Welcome to the section on data augmentation. We are specifically talking about vision here, but as you know, data augmentation is useful in other areas as well. These images are taken from the CutMix paper, which we'll study first. We're going to look into that. Let's have a quick overview: why do you want to do data augmentation? Point number one: with data augmentation, you can reduce overfitting. Second point:

it makes it more robust for domain adaptation tasks where your test-time data is mostly different from your training-time data, such as street to shop kind of image search. Data augmentation makes your neural network learn very robust representations. Point number three: it can also improve localization, especially for downstream tasks like object detection. Point number four: data augmentation also works like regularization. Also, data augmentation is a very cheap way to generate additional data, which is kind of point number one:

this can be used to reduce overfitting. Before we jump into individual data augmentations in detail, let's look into the history of data augmentation techniques till 2019. The first idea is Cutout, published in 2017. Certain portions of the image are randomly cropped out. You can see an example of Cutout here. The second idea is random erasing, which is very similar to Cutout. Next idea is Mixup. This is a very interesting idea, which has been carried forward till 2019 and onwards.

Here, cats and dogs are mixed in certain proportion as well as their labels. Here is a Mixup example where dogs and cats are mixed up. Then in 2018, there's a famous paper, AutoAugment, in the month of May, which tries to learn the optimal augmentation policy automatically. Here is an example of a policy which is posterize and equalize, which is learned on ImageNet. In 2018 September, a famous library came into picture named Albumentations, which includes various kinds of data transformations or data augmentation techniques. In 2019

May, a state-of-the-art data augmentation technique came into picture, which is called Population Based Augmentation. In the same month, May, one more paper came into picture, which is Fast AutoAugment, which tries to make AutoAugment faster. If you look into AutoAugment, you'll see even for a small search space with a small number of transformations with various magnitudes, this is very, very slow. Then you can see the CutMix paper in 2019

May. As you can guess, it's a mix of two papers, which is Cutout and Mixup. The images look something like this: a certain portion of the image is cut out and pasted with a different class image. Here it is 60 percent dog, 40 percent cat, and the label also is dog and cat. Then in 2019 September came the paper RandAugment, which was finally published to have a very simple implementation and reduced search space. When you talk about search space, you can imagine you have a hundred different kinds of transformations like posterize, equalize, colorize, color jitter, etc.,

and each of the transformations can have various magnitudes. So the search space becomes really huge. RandAugment tries to simplify this. We'll look into the code of RandAugment and CutMix in this course.

16 - CutMix Paper Overview English
==================================

![75.png](./images/75.png)
![76.png](./images/76.png)
![77.png](./images/77.png)
![78.png](./images/78.png)
![79.png](./images/79.png)
![80.png](./images/80.png)
![81.png](./images/81.png)
![82.png](./images/82.png)

Welcome to the section on CutMix. This is super fun; I hope you'll enjoy it. Published in 2019 May, with the title of this paper: Regularization Strategy to Train Strong Classifiers with Localizable Features. If you remember our first video on data augmentation, the main purpose of data augmentation is that it has some form of regularization, or prevents overfitting, as well as it lets you learn better object localization. We'll see what does that mean in the next slide. On a high level,

what is CutMix? It is a mix of a couple of ideas: one is Mixup, one is Cutout. With a quick overview of CutMix, let's see the related work in this paper. They mention something like regional dropout, which is a great strategy to make the neural network learn better object localization. That's what is covered in point number one and point number two. What it means by better object localization is that it makes your neural network attend to less discriminative parts. For example, for a person, we want it to look not only into the head of the person or the face of the person, but also the legs of the person, and so it generalizes well on unseen data with better localization capabilities. This is a comparison which is taken from the paper, which is done on a ResNet-50 network with various kinds of data augmentation techniques on the object detection task on the Pascal VOC dataset. You see with CutMix the IoU between the true bounding box of the object, which is red, and the predicted bounding box of the object, which is green, is much, much higher.

Also, if you see the class activation map, which means the focus is on more discriminative parts of the objects, like the head of the body, due to the occlusion. Let me give you a very quick overview. How does CutMix work? You need to cut out random regions from two different labeled objects and mix them together, as well as you have to mix the labels. So given x_A and x_B, you take the portion of x_A and you place a portion of x_B, mix them together.

We'll see what M means in the next slide. Similarly, you take the portion of y_A, which is labeled dog, you take the portion of y_B, which is the label cat, and mix them together to create a new label. These are denoted as x tilde and y tilde. We'll see exactly what is M and what is lambda in the next slide.

17 - Results of CutMix English
==============================

![83.png](./images/83.png)
![84.png](./images/84.png)
![85.png](./images/85.png)
![86.png](./images/86.png)

Let's look into the results of image classification due to CutMix. If you see them listed, ResNet-50 is the backbone with various augmentations, and the top-1 error rate and top-5 error rate on classification is mentioned here. If you see the ResNet-50 baseline, the top-1 error is twenty-three point sixty-eight percent; with ResNet-50 CutMix, the top-1 error is almost reduced by more than two percent. Similar results you can see in top-5. They've also tested on different downstream tasks like object detection or image captioning.

To be more specific, for object detection they used the Pascal VOC 2007 dataset with SSD and Faster R-CNN models. Typically, if you want to achieve state-of-the-art results on any of the supervised tasks like object detection or image captioning, you want to do this kind of pretraining first. If you know SSD and Faster R-CNN, they have typically used ResNet or VGG-16 as a backbone. So what you can do: pretrain ResNet with CutMix augmentation on the ImageNet dataset, then transfer the backbone to SSD and Faster R-CNN. With CutMix ResNet-50 as the backbone, SSD and Faster R-CNN achieve mean average precision of seventy-seven point six percent and seventy-six point seven percent, which is close to one percent higher than if you don't do any pretraining. On image captioning, they have used Neural Image Caption; if you know Neural Image Caption, they specifically used the backbone as GoogLeNet. Here, they replaced GoogLeNet with ResNet-50, pretrained on ImageNet classification with CutMix augmentation.

With that, you can see the BLEU score achieves a significant amount of boost for both BLEU-1 and BLEU-4. There are more interesting results in this paper. If you are interested, please have a look. Let's look into the code in the next video.

18 - CutMix Algorithm English
=============================

![87.png](./images/87.png)
![88.png](./images/88.png)
![89.png](./images/89.png)
![90.png](./images/90.png)
![91.png](./images/91.png)

Let's see the CutMix algorithm. Let's say x_A is a Saint Bernard, x_B is a poodle. This M is a binary mask, which is zero or one; let's say this portion of M is one. So what do you do? Element-wise multiplication of x_A with M; this portion is kept, and then we do one minus M, and then this whole portion becomes zero, this bottom corner becomes one. We multiply that with x_B, which is the poodle. So we take this portion of x_B, we mix them together to get x tilde.

Similarly, we sample lambda from a uniform distribution. Let's say we get lambda equal to 0.6. So y tilde is 0.6 into Saint Bernard, which is this dog, plus 0.4 into poodle, which is this dog. So we have generated a new training example. If you are thinking why this is 60 percent Saint Bernard and 40 percent poodle: all right, let's see. To cut out a certain region, we need the bounding box of that region, which is r_x, r_y, r_w, r_h. We sample r_x from a uniform

random distribution between zero and W; W is the width of the image. Similarly, we take r_y from the uniform random distribution between zero and the height of the image. Then also we need r_w and r_h. r_w is nothing but W into the square root of one minus lambda, r_h is H into the square root of one minus lambda, with the lambda sampled from the uniform distribution. So the ratio of the cropped portion to the original portion is r_w r_h divided by W H, which comes out to be one minus lambda, which is in this case 40 percent.

That is the reason why y tilde is 60 percent Saint Bernard and forty percent poodle. This is what you get. Let's look into some of the results before we get to the code.

19 - CutMix Code English
========================

See the code [here](./9.ipynb)

Welcome to CutMix data augmentation hands-on. So let's see the code of CutMix. I've kept the link of the paper and the official repo, if you want to look through; most of the code is inspired from this official repo. As usual, we'll do the necessary imports. Now, let's look into the box cutter. So all we need is the coordinates of the box that we need to cut for CutMix. This is a function which does it, and of course, it takes lambda and the image size as parameters.

So we get the width and height of the image. Then the cut ratio is the square root of one minus lambda, which is this part. Then we compute cut_w by multiplying W into the cut ratio. As usual, we'll get cut_h, which is r_h, which is H into the square root of one minus lambda. Then we take x and y coordinates as random uniform numbers within W and H, then we take x1 and y1 by clipping, between zero and W and zero and H, the values cx minus cut_w and cy minus cut_h divided by two.

We can see the effect of this below. Now if you want to see CutMix nicely, in CIFAR-10 you won't be able to see that effect properly because the image size is so small. So what I've done: I'm using the CelebA dataset, where we have a large amount of good-quality celebrity face images, along with attributes as well as identity. Unfortunately in Google Colab you cannot directly use torchvision CelebA; if you run this, this will fail. So what we need to do is create our custom dataset, which extends the torch Dataset, if you have done this before.

This is very easy. All you have to do is define three functions: one is __init__, one is __len__, and one is __getitem__. So in init, we load all the images from the disk and also the identity of each image, which we'll use as labels; remember CutMix labels of cats and dogs to mix them. For length, we return the length of all the images. Also in getitem, you get the index, so all you need to do is read this image and get the identity of that image from this identity file, which is a part of the dataset.

And then you apply the transformation on this image and return the image and the target. Uploading the data is a little tricky. What you have to do is download CelebA separately to your local, then upload it to Drive in a particular location. So I use this img_align_celeba folder where I have already uploaded the CelebA dataset. Then I'm just reducing the size for visualization. And my transformation is very simple, because we want to see the effect of this.

We just compose resizing each image and converting them to tensors. And as usual, we create the dataset using the CelebA dataset class we have just created, and we'll have our CelebA data loader; make sure you use pin_memory true, which is very important. Now, if you remember, the lambda is sampled from a beta distribution and then it is used to do the mask. Let's see how this CutMix looks. So I'll go through the data loader, and if beta is greater than zero, that means we want to CutMix.

Then I sample lambda from a beta distribution with alpha and beta equal to one. Then we get another random image, and our target is target_a and the random target is target_b. Then we cut out the random box from the input image, across all the channels within that random box. We put the random image in this line. Then they do an additional step, which is just adjusting lambda, and then we finally get our input image.

Let's execute this so we'll see the result for a batch of four. You can see this is the result of CutMix. When I mentioned which other identities are being mixed to generate these images, in some cases you'll see they're mixing the same identity. In that case, there won't be any effect. Now let's see the full training. If you want to use CutMix for training, again falling back to CIFAR, we can use CutMix to have a very robust representation.

Mind you, if you're using some face recognition related neural network, also you have to do face detection using methods such as MTCNN to train. Using CIFAR or any other dataset, as usual, we'll have our train loader. And the network is very simple. We are still using the torchvision ResNet-50 backbone and just adding a linear layer for 10-class classification. We initialize the model, then we define our criterion, which is cross-entropy loss.

We have a learning rate, momentum, weight decay, and also we need the CutMix probability: what percentage of the data we want to CutMix, basically. So finally we have our training loop, where we enumerate the train loader and we flip a coin and check if the random number generated is greater than the CutMix probability; then we'll generate this kind of image. Only this line is different here. So when I'm calculating the loss, I'm taking the output against target_a into lambda, and the output against target_b using one minus lambda.

If you remember, this is 60 percent one dog and 40 percent the other dog. This is the loss if you are doing CutMix; otherwise it's just a normal procedure. Then we do the backprop, and we train the system like this. Our training is starting. Finally, we save the model. One thing to remember: when you're saving your model, not only save the state dictionary of the model, you should save the optimizer as well as loss and other details, like learning rate. Otherwise when you retrain, you'll see it does not start with the loss with which you have ended in your last training cycle.

That's all for the CutMix code. See you next in RandAugment.

20 - RandAugment English
========================

![92.png](./images/92.png)
![93.png](./images/93.png)
![94.png](./images/94.png)
![95.png](./images/95.png)
![96.png](./images/96.png)
![97.png](./images/97.png)
![98.png](./images/98.png)
![99.png](./images/99.png)

Welcome to the section on RandAugment, published by the Google Brain team in September 2019. If you notice the title of this paper, it says: Practical automated data augmentation with a reduced search space. If you see, the statement here is taken from the paper: RandAugment, as a data augmentation technique, matches or exceeds the previous performance on ImageNet classification and CIFAR-10 classification, compared with all the previous augmentation techniques, including AutoAugment, Fast AutoAugment, Population Based Augmentation.

We'll see this table once more in the results section. Let's see the idea behind RandAugment. The idea behind RandAugment is very, very simple. That is the reason it is a very popular augmentation technique, which can help your downstream tasks like object classification, detection, etc. Let's say you have some predefined transformations, like contrast, rotate, shear y, etc. If you know these transformations, all these transformations require some parameters.

RandAugment simplifies this search with a predefined set of magnitudes for all these transformations. In RandAugment, all you need to do is pass two parameters: one is N, one is M. N is the number of transformations; M is the magnitude for these transformations. As you see now, the more the value of M is, the stronger the transformation or the augmentation is. Here we are applying two transformations, shear x and contrast, with different magnitudes. As we increase the magnitude from nine to twenty-eight,

the effect of both of these transformations together increases. Before we jump into the code, let's look at a few important results. This we already have seen in our first slide. If you can see here, in RandAugment the search space is quite small, which is only ten square. With that, on CIFAR-10, it achieves a performance of 98.5 percent in the classification task, which matches or beats all the previous state-of-the-art data augmentation techniques.

Same performance you can see here on the ImageNet dataset with ResNet for the classification task. As a matter of fact, you can see that RandAugment beats the baseline by more than one percent. This is one more result taken from the paper, which measures the accuracy on CIFAR-10 and SVHN datasets with Wide-ResNet and PyramidNet. If you see the last column, RandAugment as an augmentation technique beats all the other augmentation techniques in the CIFAR-10 dataset for the classification task.

Similar results can be seen here on CIFAR-100 and SVHN. Last but not the least, it is customary to compare the result on the ImageNet classification task. If you see RandAugment as the last column, the top-1 accuracy and top-5 accuracy beat all the previous existing techniques. Similarly, the result of the object detection task on the COCO dataset is measured here. You can see that RandAugment, with a very reduced search space, competes with AutoAugment with ResNet-101 in terms of mean average precision, although with ResNet-200 it could not do so.

You can see more results in the paper. Let's look into the code of RandAugment.

21 - RandAugment Code English
=============================

See the code [here](./10.ipynb)

Welcome to the RandAugment code. This code is much, much more simple than CutMix. So we do the imports. First, custom transformations: these are some of the transformations written here, which are pretty self-explanatory, for example shear x, rotate. The only thing to remember here: this magnitude should be within the range in each case, as it does some assertion on this magnitude, for shear y, contrast, color, brightness.

Now we create a list of these augmentations here. Now we'll do the same algorithm as we have seen before. We create the RandAugment class and we'll implement the magic function __call__. And there are two parameters to this: one is N, one is M. The magnitude varies between 0 and 30. And it also takes the augmentation list, which is defined here. We take a random choice of operations from this list of transformations, and based on the magnitude, we normalize the value into the possible value in this individual operation or transformation.

Also, I'm showing the dataset. So we are borrowing the same class from CutMix for good visualization. The only change here is in the transformation: we'll just insert RandAugment as a transformation with N equal to 5 and M equal to 30. After that, resize to 128 and convert it to tensor. We don't need the data loader now. I'm just going to use one image to show you what kind of transformations will be applied to a single image.

Let's execute this cell. So you can see here the chosen transformations, which are random: contrast, color, shear y, shear y again. I think this part of the algorithm can be improved by making sure all these transformations are unique. First we apply the contrast, then color, then shear y, shear y, and rotate, and ultimately this is the effect of the transformations. Now, as usual, with the train loader, you can train your custom neural network, like ResNet-50, which can understand face representations very well.

That's all for RandAugment. See you in the next video.

## 6 - Softmax think out of the box Hands On

22 - SoftMax Think out of the box English
=========================================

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

Welcome to the section on softmax, think out of the box. Still, we're talking about softmax, but this is different. Let's look into the formulation of softmax, which is like this: the probability that feature vector v belongs to class i is governed by this equation, which is still the softmax function. If you notice here, w_i and w_j for all the classes j equal to one to n: what is w_i and what is w_j? If you understand this, you can skip the next part.

w_i transpose v measures how well v matches its class: v, the feature vector corresponding to some training example, let's say x; how much that feature vector matches the corresponding i-th class. That's what w transpose v is saying. Here is what that means: given image x, you have a CNN, let's say ResNet-50. Then the L minus one layer is 2048 dimensional. And in the last layer, let's say we are doing 10-class classification, so n_L is equal to 10.

If you look into X, which is our training examples in a batch, then it has N examples, each having c, h, w: number of channels, which is typically three for RGB images, and height and width. And we have all these N examples stacked in columns like this. If you pass these through ResNet-50, what we get in the L minus one layer is V, which is 2048 cross N dimensional. So for all the training examples, for the zeroth training example, the feature vector corresponding to that will be in the first column, and the last,

N minus one-th example will be in column number N minus one. If you think of the W for the last layer, which is W transpose, which is n_L cross n_L minus one dimensional, specifically this is 10 cross 2048 dimensional. Let's see what happens when you multiply them. We need even more space, so let's go to the next slide. So this is the setup right now: we have X, and for N examples, V, which is 2048 cross N dimensional, and W, which is the last layer weight matrix, which is 10 cross 2048 dimensional.

So if you do W transpose V, using matrix multiplication, you will get something like a 10 cross N dimensional matrix. So let's see, how do we get this element? Let us bring in w_i transpose: w_i transpose v measures how well v matches the i-th class. Specifically, let's see what is the w_0 kind of score. This row corresponds to how the feature vector matches the zeroth class; this is w_0 transpose. If you see the multiplication of W transpose V, you multiply this row

and this column to get this element, which is nothing but telling us how much the zeroth training example belongs to class zero. Then we are multiplying the first row and the second column, which is giving us this element (0, 1), which is telling us how much the first training example belongs to class zero. Going forward like this, when you multiply this row with the N minus one column, that is telling us how much the N minus one-th training example belongs to class zero.

That's why this is w_0 transpose, or w_i transpose. Similarly, you can look into this particular row, the ninth one, that is w_9. Now we can see softmax this way: that v belongs to its class i is how much v belongs to that i-th class, divided by how much v belongs to all the classes. This idea will help us in future when we talk about unsupervised visual representation. If this part is not clear, you can also look into Andrew Ng's explanation in the deep learning specialization.

23 - Temperature Scaling & soft softmax code English
====================================================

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
![138.png](./images/138.png)
![139.png](./images/139.png)

Welcome to not-so-soft softmax. Continuing the formulation from the previous section: the probability of feature vector v belonging to class i is governed by this equation, which is nothing but softmax. Here, the number of classes is equal to n. One thing related to softmax is temperature scaling. What does it mean if we change our formulation and introduce the scaling factor tau?

Now, for the same feature vector, the probability will vary based on the temperature. Now as a matter of fact, as tau goes to a very, very large number, the probability of the feature vector belonging to class i will be very close to one by n, when n is the number of classes. This is called a softer probability distribution over the classes, and the idea was first proposed in Distilling the Knowledge in a Neural Network by Geoffrey Hinton. If you need more mathematical understanding, you can look into this paper.

On the other hand, the probability of feature vector v belonging to the i-th class, given that v truly belongs to the i-th class, is close to one as tau goes to zero. If you need the mathematical proof, you can look into the below link on the Boltzmann softmax distribution. Let's look into this simple notebook uploaded to Google Colab, with temperature-based softmax. The function is very simple. Along with the vector, it takes the temperature, and we divide by the temperature in both the numerator and the denominator.

We want to create something like W transpose V, as if we have only ten classes. So W is ten cross hundred, as in V is hundred dimensional, which is the L minus one layer. For a single training example, V is 100 cross one. We do W transpose V, which is the same as np.dot. We sort the feature for good visualization. Now, as we vary the temperature from one to 100, we see for large temperature 100, the probability of the feature vector belonging to any of the ten classes, represented by the sky blue curve, is almost equal to one by n,

in this case one by 10, which is 0.1, and the blue curve is corresponding to our traditional softmax, which is not too smooth. We want to see the other cases where temperature is very close to zero. Here we are varying from 0.01 to 0.9. In this case, let's assume these are the W transpose V values, and let's assume there is only one dominant class, which is the largest value here. You can see here the curve corresponding to the temperature value equal to 0.01:

the probability for that value is almost equal to 1.0, which proves our point: as the temperature goes close to zero, in the limit the probability of v belonging to a particular class i, given that v truly belongs to class i, is close to 1.0.

24 - Summery English
====================

To summarize, in this section, we have seen softmax written differently, where w_i transpose v measures how well feature vector v belongs to class i. Then we saw softmax with the effect of temperature scaling, how the temperature scales the probabilities. And then we have looked into the code for temperature-scaled softmax in NumPy. I hope you liked this video. See you in the next section.

## 7 - Prelearing & UVR by Context Prediction Theory

25 - Pretext Task English
=========================

![140.png](./images/140.png)
![141.png](./images/141.png)
![142.png](./images/142.png)
![143.png](./images/143.png)
![144.png](./images/144.png)
![145.png](./images/145.png)
![146.png](./images/146.png)
![147.png](./images/147.png)

So what is a pretext task, or pretraining? So rather than training a neural network on the actual task, which could be object detection or classification, you want to do pretraining, a two-step process. One is the pretext learning stage, which is mostly unsupervised. Most of the cases it would be unsupervised, so you don't need any kind of semantic labels to do this. And then you can train your network on the actual task, which might require labels, to give an example.

Why would you do that? Point number one: if you train in this way, it may learn very good semantic representations. This is done mostly to make your neural backbone very robust for unseen data. We already covered such tasks where the test-time data is different from your training-time examples, for example face recognition. You want to train your system once for face recognition, and it should have a very good understanding of faces so that you can generalize to unseen faces, or street to shop.

Given images, can you find similar products from a pool of products which keeps on expanding? The whole idea is that representations should generalize well on unseen data. Now how to do that? So you have your backbone; let's assume this is ResNet, and let's say you want to train your system for classification. You want to divide your training into a two-stage process. First, train the backbone using a pretext objective, as you'll see in this section. Then, after that pretext task, you use the backbone for object classification: let's say you add some linear layer and train the network in a supervised manner, often freezing the backbone, as in the transfer learning section. We'll see how to do that. Let's see some of the specific pretext tasks or learning objectives in the next video.

26 - Overview of Unsupervised Visual Representation Learning by Context Prediction English
==========================================================================================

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

Welcome to this section on unsupervised visual representation learning by context prediction. This is a groundbreaking idea published in May 2015, which shows that unsupervised pretraining can provide a performance boost for the downstream supervised object detection task. Let's see it in more detail. So what is context prediction? As the unsupervised pretraining task, given a bunch of unlabeled images, we can divide each into nine different random patches, then we can input to the neural network a pair of patches: the first patch is selected at random, which is the blue color patch, and the second patch can be any of the eight different patches. Then we train a neural network to predict the configuration, or in this particular case, given blue and the red patch in corner three, we want the neural network to predict three. Notice one thing: this kind of unsupervised pretraining does not require any semantic labeling. This is what is mentioned in point one. So let's see the training process.

So given these two random patches, you pass them to a CNN. In this paper, they have used AlexNet, and it has shared weights, so it's the same CNN. Then we get the representations and we have a linear layer, a classifier, which predicts, like, three. To be more specific, given this blue and the red as the input pair, we want to predict this three. With this kind of pretraining task, the network not only learns a very robust representation, but it learns to localize objects better, as well as it learns not only the whole object, but also their parts.

27 - Results of UVR by Context Prediction English
=================================================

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

Let's see some of the experiments and results on image retrieval. It's kind of subjective: given the input patch, we can find out, through feature similarity or distance, the nearest neighbors, top 10 or top k nearest patches to this particular input. If we see the results of this particular network, which is trained with the ImageNet dataset on the classification task, AlexNet, and this is completely unsupervised pretraining of AlexNet with context prediction as the pretext task, given this input, this kind of retrieval results we get, which is pretty close to what we get if we do supervised pretraining.

Similarly for face images, the first results are from ImageNet AlexNet and the second is context prediction AlexNet. In the paper, they have also done something like cluster discovery; this is also sometimes referred to as visual data mining, on the Paris Street View dataset. If we generate the clusters using the feature representations of the network, which is trained on AlexNet, this kind of clusters are being discovered, which is pretty cool. Let's see some of the results on the object detection downstream task. One thing to notice here:

previous work has already established on the Pascal VOC object detection challenge that supervised pretraining boosts the performance of the object detection downstream task by a significant margin. But previous to this particular paper, there has been no significant result which can prove that unsupervised pretraining can also boost the performance on the downstream supervised object detection task. That's why this paper is very interesting, and some of these ideas have been taken forward later.

Also, let's see some of the results on Pascal VOC 2007 dataset. If you see here, R-CNN trained on the Pascal dataset for object detection as a supervised task achieves a mean average precision of forty point seven percent. The same R-CNN, if it is trained on the ImageNet dataset as a pretraining task, and you remember this pretraining task is still a supervised pretraining because we are doing ImageNet classification, after that, if we train R-CNN on the object detection task, then we achieve a mean average precision of fifty-four point two percent, which is almost 14 percent more.

If you train R-CNN from scratch, which is our point number one, and compare unsupervised pretraining with context prediction as the pretext task and then object detection as the supervised downstream task, then you can see it achieves a mean average precision of thirty-nine point eight percent and forty-five point seven percent respectively. You might be thinking both of these numbers are still less than supervised pretraining, which is ImageNet R-CNN, and scratch R-CNN, which is training R-CNN directly on object detection. Unsupervised visual pretraining is done to make the network robust and generalize well, as we have discussed before. It is not necessarily trying to win the downstream object detection task against a network which is trained completely in a supervised way. One thing to notice here: this projection network is the same AlexNet trained on this prediction task but uses a different kind of transformation on the data. If you are interested more in this, you can look into the paper. In the next video

we'll see how this idea has evolved to solve the jigsaw task, which makes the network even more robust.

## 8 - JigSaw

28 - Overview of Jigsaw English
===============================

![168.png](./images/168.png)
![169.png](./images/169.png)
![170.png](./images/170.png)
![171.png](./images/171.png)
![172.png](./images/172.png)
![173.png](./images/173.png)

Welcome to the section on unsupervised learning of visual representations by solving jigsaw puzzles, published in March 2016 by the University of Bern. This idea of jigsaw has been carried forward by research as late as 2019, in the paper called PIRL, which we will look into in an upcoming section. Also, we'll be looking into the code for Jigsaw in this section, so sit tight. So let's understand the pretraining task, or the pretext task, making sure we are still doing visual representation learning without any human annotations. As a bird's eye view, you can think of training a CNN,

more specifically here it is AlexNet, to solve a jigsaw puzzle as a pretext task. Given the input image, if we divide that image into nine patches, and if we generate a permutation out of this, we get a jigsaw. Given this jigsaw as the input to AlexNet, can it predict the position of this particular permutation, or the configuration? This is one more jigsaw here, which has absolutely no permutation at all. With nine patches, there are a total of nine factorial possible permutations. In the paper, it is mentioned that by solving jigsaw puzzles,

the network can understand the object as well as the parts it is made of. Let's see the jigsaw training process and the network in more detail.

29 - Network and Training process English
=========================================

![174.png](./images/174.png)
![175.png](./images/175.png)
![176.png](./images/176.png)
![177.png](./images/177.png)
![178.png](./images/178.png)
![179.png](./images/179.png)
![180.png](./images/180.png)
![181.png](./images/181.png)
![182.png](./images/182.png)

In the paper, they introduced a term called context-free network, CFN, which is a very simple idea. Given some input image, if we resize that image to 225 cross 225, then we divide the image into nine patches, like it is shown here. Just a note: once you resize the image, this red box should cover the whole image. Then we take these individual patches, which are seventy-five cross seventy-five; three times seventy-five is two twenty-five, which covers the image width and the height.

Then from the seventy-five cross seventy-five patches, we randomly crop sixty-four cross sixty-four individual patches. Then we apply the permutation which creates the jigsaw. One permutation is shown here, which is the 64th permutation for a particular image, and the corresponding permutation is written here: nine four six eight three two five one seven. Then we order the patches according to this permutation and feed it to AlexNet in the permutation order.

So if you see here, nine goes as the first image, four goes as the second image, and so on. It is the same AlexNet with shared weights. Let's see the training details. For a particular image, a particular permutation configuration is fed to AlexNet like shown here. Each of these patches generates a three cross three cross 256 output at the previous-to-last layer. Then we add a fully connected layer, which is 512 dimensional. Then we concatenate all these patches.

If you see, nine into 512 is equal to four six zero eight. Then we have a second layer, which is four zero nine six dimensional, and at the end we have a one-hundred-way softmax, which predicts the index for this particular image's corresponding permutation. If you notice here, we do not have a nine factorial layer at the end, because for each image we only select a few permutations based on certain criteria like Hamming distance. Now the question is why it is called a context-free network.

It is called a context-free network because each individual patch has no idea about the other patches, so it doesn't know the context until the last layer, where we concatenate the encodings coming out of its FC6 layer. That's why it is called a context-free network. How was it trained? It does not have any batch normalization; if you remember, AlexNet doesn't do batch normalization anyway. They do something called local response normalization.

It uses a Titan GPU. It is trained with almost one point three million images. It uses a batch size of 256. Three hundred fifty thousand iterations are involved, with a learning rate of 0.01. It takes approximately two and a half days to train. Number nine is important here: as we see, it only solves sixty-nine jigsaw puzzles, not nine factorial, on average. One more thing is emphasized in this paper, specifically in terms of transformations, where it is mentioned color jittering is really important, and the number of permutations and the choice of permutations and their complexity is very important.

They choose the permutations based on Hamming distance, as I mentioned before. If you want to look into the details more, please look into the paper. It's a very simple idea.

30 - Results of JigSaw English
==============================

![183.png](./images/183.png)
![184.png](./images/184.png)
![185.png](./images/185.png)
![186.png](./images/186.png)
![187.png](./images/187.png)

Let's see some of the results. First we'll see some of the subjective or qualitative evaluation. The first image is a query image, as we have seen in our image search section. And then we get the top four similar images which are close to this input image encoding in terms of a certain metric. The first set of results is for AlexNet, which is trained for the image classification task. And the second set of results are shown for AlexNet trained using CFN, the context-free network, with jigsaw transformation.

Let's look into the downstream object classification, object detection and object segmentation using Pascal VOC 2007 dataset. The first row reports the result of complete supervised training on classification, detection and segmentation. If you see references 39, 10 and 30, we have already talked about reference 10, which is unsupervised visual representation learning by context prediction, published in 2015, with context prediction as the pretext learning task.

The classification accuracy is fifty-five point three, detection is forty-six point six, whereas with Jigsaw as the pretext learning task the classification accuracy is sixty-seven point six and [detection] fifty-three point two percent. This paper in 2016 beats all the previous unsupervised learning or pretraining, which shows that Jigsaw as a pretext learning task outperforms all the other methods that existed as of 2016.

## 9 - NonParametric Instance Level DiscriminationNPILD hands on

31 - NonParametric Instancelevel Discrimination & Metric learning approach English
==================================================================================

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

Welcome to the section on unsupervised learning via non-parametric instance discrimination. This paper is published in collaboration with UC Berkeley, Chinese University of Hong Kong and the Amazon Rekognition team in May 2018. This paper introduces multiple seminal ideas which have been carried forward since. One thing to note is the non-parametric instance-level discrimination. If you are thinking, if you can learn without weights or parameters, that is great, right?

Non-parametric instance-level discrimination: these three words kind of summarize the paper. Let's look into it. In the paper, they mention that the unsupervised approach is basically motivated from the supervised approach. If you look into this picture taken from the paper, and let's say ResNet-50 is trained with ImageNet classes, if we input an image of a leopard, the highest classification responses come out to be of the classes leopard, jaguar, cheetah, snow leopard. What it means: if you train

the supervised way, it's not about the semantic labels, but the apparent similarity between the instances or the individual images that makes some of the classes closer to each other. Now, this is the motivation for unsupervised instance-level discrimination. If you think a little harder, can we make the representations closer to each other for each individual image rather than classes? So now you're not saying all the images of leopards belong to the class leopard, but what we are saying is each individual image of a leopard belongs to that particular image only.

So what if we say each instance is similar only to itself, nothing else? Now, if you think this way, there is a problem: what is the number of classes here? In case of the ImageNet training dataset, it will be equal to the number of images, which is one point two million. So if you want to do discriminative learning, or if you want to find out that this image belongs to itself and nothing else, your output space will explode. Basically, your last layer will be a one point two million softmax.

That's where this paper introduces something like instance-level discrimination without any parameters. If this is very new to you, just pause and think of it. Let's look into this approach. This paper takes the metric learning approach, I think, which you have seen before. We already saw context prediction as a pretext task, or jigsaw as a pretext learning task. If you notice the loss function, in these cases we are still doing cross-entropy loss. Now think of instance discrimination.

Let's say you have two images, x1 and x2; you pass them through a CNN, let's say ResNet-50, and let's say the distance between the encodings of x1 and x2 is represented by D, which is the distance in the metric learning approach. Can we make the network learn by introducing a metric D so that as long as x1 and x2 are from the same instance, the distance is very small, depending on the metric, and as long as x1 and x2 are different, the distance is large? If we try to minimize this distance function over the whole training dataset, the CNN will learn very good instance discrimination.

That is the idea behind the metric learning approach. Think of some network which we have already talked about before, and pause for a moment. If you're thinking of triplet loss, or Siamese, or triplet networks, you're right. If you think of the triplet loss function, which is between anchor, positive and negative, we make the neural network learn by minimizing this loss, which is a metric measuring the distance between anchor, positive and negative.

You must be thinking now, then why do we need a new approach? If you have ever trained a triplet network, you must know that to make the triplet network understand very good and robust representations, it is very important to have very hard positives and very hard negatives, which is very, very hard. NPID, PIRL, SimCLR, SupCon: all these ideas are seminal ideas, and you'll see we can learn much more robust representations without the need of supervision or hard positives and hard negatives.

Having said that, both of these approaches have their pros and cons. I'll cover my personal experiences in the tips and tricks section.

32 - NPILD Training Process English
===================================

![198.png](./images/198.png)
![199.png](./images/199.png)
![200.png](./images/200.png)
![201.png](./images/201.png)
![202.png](./images/202.png)
![203.png](./images/203.png)

Let's understand the approach of NPID, how to train NPID. As usual, you have your image; specifically, the images are taken from CIFAR-10. Let's call this x1. You pass it through ResNet-50 to get your encoding, which is 2048 dimensional. Then you pass it through your projection network, which is 128 dimensional, which is referred to as z, which is the projection of our image. You can say this is v1. Then you normalize this 128 dimensional vector, something like this, v1.

This is L2 normalization, which means the size of this vector is equal to one. Given v1, which is the representation of x1, what we want is v1 to be similar to the representation of x1, nothing else. Let me introduce one more idea, which is the memory bank, which is introduced in this paper. Let's assume we have a memory bank, which is nothing but a NumPy array, as we'll see in the code, which stores the representation of each of these instances in memory.

So for ImageNet, it has one point two million entries approximately. Now v1 should be very similar to the memory representation of v1 and should be dissimilar to all other memory representations. This is referred to as m1, or m_i, where m_i is the memory representation of the i-th example. So what NPID tries to do is to make the representation v1 and its memory representation m1 very close to each other.

And at the same time, the representation v1 should be dissimilar to any other memory representation, which is not m1. So through this process, we want v1 to be very similar to the representation m1 updated in the last iteration. What we are trying to do: we are trying to do instance discrimination such that all these vectors in a 128 dimensional unit sphere scatter maximally. What does that mean? As long as v1 and m1, the representations which are very similar, come very close in this vector space, any other image which is semantically different from this x1 will have a representation which is more distant from v1. Just a note: in 128 dimensions you will not have a sphere like this, but this is taken from the paper just for easy understanding. You do this with something like non-parametric softmax, which we'll see in the next slide.

33 - Non Parametric Softmax English
===================================

![204.png](./images/204.png)
![205.png](./images/205.png)
![206.png](./images/206.png)
![207.png](./images/207.png)
![208.png](./images/208.png)
![209.png](./images/209.png)

Before we talk about non-parametric softmax, let's look into the parametric softmax, which we have established before. In a parametric softmax, we look at how much feature vector v belongs to its class i. Here it is class, not instance. It is governed by these parameters w_i, which measure how well v belongs to class i, divided by how close v is to all the other classes. Now, if you can think of a way to get rid of this W, then you will have a non-parametric softmax. The only thing to remember is we are doing instance discrimination.

So the number of classes is equal to the number of instances, which in case of the ImageNet dataset is one point two million. Let's look into the formulation of non-parametric softmax, which is written here. If you see here, w_i is replaced with something like v_i. Also, we have to remember all the v's are L2 normalized. So what this equation is saying is: what is the probability that feature vector v belongs to the i-th instance, not the class, the i-th instance. It is defined by exponential of the dot product of v and the representation of the i-th instance, divided by the sum of exponentials of the dot product of v and the representation of j, for all j's, which is one point two million.

And we take the sum of that. One thing to mention here: if they are normalized, the dot product is the cosine similarity between two vectors. This is a seminal idea. Let's see why there is no class-level annotation required anymore, and that we can throw away w. Earlier this w was used for the classification, and we needed the class-level annotation. This n is one point two million, and this n was a thousand for the ImageNet classes. Then what is the learning objective? Our learning objective is to maximize the joint probability distribution over all the instances, which mathematically looks like this, which is the same as minimizing the negative log likelihood sum of these probabilities, which you must know from basic deep learning courses.

So this is our cost function. Now, if you notice, there is only one problem here. For each training example, you have to do this one point two million calculation, which is not feasible. So what is done is something called noise-contrastive estimation. Let's look into that in the next video.

34 - Noise contrastive estimation NCE Part 1 English
====================================================

![210.png](./images/210.png)
![211.png](./images/211.png)
![212.png](./images/212.png)
![213.png](./images/213.png)

Welcome to noise-contrastive estimation. I have given a link to the paper where the idea was first published, but mind you, the paper is quite mathematical. We have already seen the non-parametric softmax, and our cost function is to minimize the negative of the sum of log likelihood of this non-parametric softmax. Here, only one problem: for each feature vector v, the number of vectors to which v has to contrast is all the training examples, including itself; in the case of ImageNet, that is one point two million.

So imagine a batch of 16; in that case, for the batch, this calculation you have to make is 16 into one point two million. That is the whole idea of NCE: how to sample negatives, which is not one point two million, rather a small number of negatives. You can skip the rest of the video if you are not interested in the detailed formulation of NCE. So let's get started with the formulation of NCE. We need a few notations. Let's say our dataset is D, which is ImageNet; it consists of N instances. N is the size of D: if you consider the whole dataset of ImageNet, then the dimension of D is one point two million. x_i is the individual image, i.e. instance i, and the negatives of i are represented as i slash, which you can say are all the images from D except i. So rather than contrasting with one point two million images for each image i, we choose a batch of negatives. In this paper, they have chosen four thousand ninety-six negatives per image for the NCE formulation.

Let's recall we have introduced the memory bank, which is of size one point two million. This is nothing but a NumPy vector storing the representations which are coming out of the neural net, in memory. The size of this memory bank is one point two million. If you remember, in general we call m_i the memory representation of feature vector v_i. Let's see how this training process works. You have a batch of images. You feed this image batch to ResNet-50 and you get the projection as v; the projection size is

one twenty-eight dimensional, and it is L2 normalized. Once again, v1 should be similar to the memory representation of v1, which is m1. In the original softmax, you would contrast v1 with the whole memory bank, which is one point two million; rather than that, we take a batch of negatives of size four thousand ninety-six from the memory bank. Then v1 should be similar to m1 and dissimilar to all of these negative instances.

So this is the NCE softmax, and we define the probability of feature vector v belonging to instance i: how much closer it is to the memory representation m_i, divided by how much closer it is to m_i plus how much closer it is to all the negatives of i, which here are four thousand ninety-six random images which are not equal to i. So we have established the formulation of the probability that feature vector v belongs to the i-th instance by this equation.

So now all we need to do is maximize the joint probability distribution over the whole training dataset. One thing worth mentioning: if you look into the actual NCE, it might look more complicated than this, but ultimately the loss is the same. We'll establish the formula of the NCE loss in the next video.

35 - FULL NCE Loss English
==========================

![214.png](./images/214.png)
![215.png](./images/215.png)
![216.png](./images/216.png)
![217.png](./images/217.png)

Finally, let's look into the NCE loss in one slide. So our objective is to maximize this joint probability distribution over the whole training dataset. Here, v_theta is nothing but the representation which is coming out for the image from the neural network, and the parameters of the neural network are governed by theta. This boils down to minimizing the sum of negative log likelihood over the whole dataset, which is our cost function. Individually, the probability of belonging to the instance i is governed by this equation, where the memory representation and the representation of v are contrasted together.

So if we want to maximize the joint probability over the whole training dataset, it boils down to minimizing this negative log likelihood, which is our final NCE loss. For those who look into this particular paper, the NCE loss might look a little different, but we'll be continuing with this version in upcoming sections as well. Also, in the paper they have done something called proximal regularization for smoother training. That's all about NCE.

Let's summarize NPID in the next video.

36 - NPILD Put it all together English
======================================

![218.png](./images/218.png)
![219.png](./images/219.png)
![220.png](./images/220.png)
![221.png](./images/221.png)
![222.png](./images/222.png)
![223.png](./images/223.png)

Let's put all the things together in this slide. So you have your training images, which go through the network; we get the feature vector representations, which are L2 normalized. We have a memory bank of size one point two million. Once we get v1, it should be similar to the memory representation of v1, m1. Then we go for the noise-contrastive approach with a batch of negatives of size four thousand ninety-six, and contrast v1 with all these negatives, which makes the probability of belonging to the instance simplified to the below formulation; computationally

it is much cheaper. You do this for the whole batch, then you compute this loss function and backpropagate. That is the approach. One thing to notice: once we calculate this probability of belonging to the instance with the memory representation m_i, let's say you do this for v1; v1 should be similar to m1. Then v1 is copied to the location of m1. Let's look into the specific parameters for the training. They use a temperature of 0.07, and the NCE negative batch size is four zero nine six.

They call it m. They are trained for two hundred epochs with a batch size of 256. So our approximate calculation is 256 cross four zero nine six. The learning rate is 0.03 for the first one twenty epochs; up to that, it does not change. After that they report the decrease. One thing to note here: they use this one twenty-eight dimensional projection layer, which means the encoded features can be stored in memory very efficiently; ImageNet only takes about six hundred MB of memory.

If you're thinking why 128 dimensional, you might be right. They experimented with ResNet-18 with different dimensions, and as you keep on increasing the dimension, they have seen after one twenty-eight they don't see any significant performance boost for the classification downstream task. As a matter of fact, multiple papers have been published later by Facebook and Google which take inspiration from this paper as well as the jigsaw paper. Everyone uses a 128 dimensional projection layer.

This is the original repo I have kept here. The implementation is also available. We'll look into the code of NPID with PIRL, because PIRL also uses the NPID loss. Before we look into that, let's look into the results of NPID.

37 - NPILD Result English
=========================

![224.png](./images/224.png)
![225.png](./images/225.png)
![226.png](./images/226.png)
![227.png](./images/227.png)
![228.png](./images/228.png)
![229.png](./images/229.png)

Let's see the results of non-parametric instance discrimination. If you see here, the table is taken from the paper. They evaluate on ImageNet classification and measure the top-1 accuracy on several networks, including AlexNet, VGG-16, ResNet-18 and ResNet-50. What they have done: they take the intermediate layers and put a linear SVM on top of it, and measure the top-1 classification accuracy, which is mentioned in the corresponding columns. If you see here, as we go deeper into the network, the top-1 classification accuracy increases, which is not the case in other unsupervised visual representation learning, for example jigsaw, which we have seen before, and one more worth mentioning, split-brain, which is a great idea in visual representation.

One thing to notice here is this kNN column. If you are thinking how to do classification with nearest neighbor: given an image as a query, you can find the top-1 neighbor of that image and use the class of that image as the correct label. If you see ResNet-50, the top-1 classification accuracy using the kNN method on the 128 dimensional projection layer is forty-six point five percent, which is much more superior than any other pre-existing unsupervised learning method.

They've also tested their network for generalization on other datasets, for example Places. Here also you see they have outperformed all the previous unsupervised learning methods. Let's see some of the retrieval results from the paper. The first one is the query image, and they have shown the top ten retrievals here. They have shown the successful cases, and here they have mentioned the failure cases, which is nice.

38 - Non Parametric Softmax CrossEntropy Code English
=====================================================

See the code [here](./11.ipynb)

Welcome to the code of non-parametric softmax with the torch cross-entropy function. As usual, we'll mount the drive and import torch, functional, torch.nn, NumPy and random. We get the device, either GPU or CPU. We import CrossEntropyLoss from the torch.nn package. Cross-entropy loss looks like this, where we need the label for the individual instance x, and the loss is calculated by this formula, where this exponential governs the probability that x belongs to a particular class.

But as you know, NPID and PIRL do instance discrimination, so there is no class. We have seen this non-parametric softmax, where it is saying what is the probability that feature vector v belongs to instance i, where v_i is the representation of i, governed by this equation. So let's set up a similar kind of environment. Let's say our neural network gives us a 128 dimensional vector. We have a batch size of four, and we generate random numbers and we normalize them by the torch function normalize.

Then we have our temperature 0.07, and we have a list; for this particular batch, we take the dot product of v and the memory representation v_i, divide it by tau, and append it to the list. The implementation is very naive, but it tries to give you a better understanding of what exactly is happening. Then this list is converted to a tensor, which you can see here. Just a reminder: all these vectors are normalized, so the dot product between them measures the cosine similarity.

But as you know, cosine similarity can go between minus one to plus one. But here you are seeing values less than minus one or greater than plus one, because we are dividing this by the temperature scaling factor. So this particular value is the cosine similarity, and then we are dividing by tau. So now let's see what the individual probability is of these instances belonging to the same instance, which is nothing but this formulation here, which is the exponential

of v_i divided by the sum of exponentials over the batch. Here only the second representation's probability is a little over 50 percent, but the overall learned feature is very bad, so for this particular batch the loss should be high. Now let's calculate the loss: what is the probability that the zeroth instance truly belongs to the zeroth memory representation, using cross-entropy. So what we need to do: to the function we need to pass v_i, along with it, it needs a label.

So the label zero: what it means is it calculates this log loss, but in the numerator it will do it for this particular number, which measures what is the probability this training example x belongs to the zeroth memory representation. And then we can calculate this for the batch and the whole loss. So to calculate for the whole batch, what we need to do is iterate through the batch size and keep on calling this cross-entropy function. We need all v_i and give it a dummy label as torch.tensor of i, which will measure the probability of how similar the neural representation is to the memory representation.

This we can also further verify by this formulation for a particular training example. This is our cross-entropy loss, which can be expanded to this by the log rule: log of a by b is nothing but log a minus log b, and log of exponential is nothing but the exponent. So that has been done here for the zeroth training example. Here, vdotvi zero is our batch of four numbers. So we take minus the zeroth instance, and add the log of the sum of the exponential of this whole batch.

If we execute this, the loss for the zeroth training example, what we get here will be the same as what you get through the cross-entropy function. Let me execute this together, which you can see here. You'll see this idea when you see the code for NPID and PIRL.

## 10 - PEARL

39 - SelfSupervised Learning of PretextInvariant Representations PEARL Part 1 English
=====================================================================================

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

Welcome to the section on self-supervised learning of pretext-invariant representations, PIRL, also from Facebook AI Research, in December 2019. This is a seminal paper in the area of self-supervised learning or unsupervised representation learning. As you can see here in the slide, table one is taken from the results section of the paper, which reports the performance of the object detection task on Pascal VOC 2007 dataset. PIRL outperforms all the other existing unsupervised learning techniques, as well as sets a new benchmark by beating supervised learning techniques for the object detection

downstream task. We'll look into the results in more detail in upcoming videos. Why is PIRL exciting? We have already seen unsupervised visual representation learning by context prediction and unsupervised visual representation learning by solving jigsaw puzzles. In all of these previous unsupervised visual representation learning methods, the standard pretext task involves, given a transformation of the image, you want to predict certain properties of that transformation.

If we compare with task one, which is context prediction, given two patches of an image, you want to predict the relative position of one patch with another patch. If we compare with task two, which is unsupervised visual representation learning by solving jigsaw puzzles, there you want to predict the permutation of this particular jigsaw, out of nine factorial permutations. PIRL takes some of these previous ideas but does it differently. PIRL, given the input image and the transformation of the image, which is represented as I_t here,

one thing to notice, if you see I and the transformation of I as I_t, it's a jigsaw transformation, because PIRL adopts the transformations from the jigsaw paper. You typically pass it to a CNN, which in this case is a ResNet-50 network. Then you get the encoding of the input image as encoding I and the transformed image's encoding I_t. PIRL adopts the metric learning approach which we have seen in our previous section, so that the distance between the encoding and the encoding of the transformation should be very close to each other as long as they're coming from the same image. If we talk about cosine similarity, the similarity between encoding I and the encoding of the transformation should be close to one as long as they're coming from the same image. On the other hand, the distance between input image I and the transformation of some other image should be large. Again, if we talk about cosine similarity, the similarity between I and some other image's transformation in this case should be close to zero. Let's talk about a few claims from the paper. Claim number one: PIRL learns a transformation-invariant representation, as well as it uses jigsaw as a pretext transformation task, which we can see from this figure below; it also improves the semantic quality of the image representation. What this claim means: as we transform the image, the representation should not vary with the transformation of the input image. Point three: it sets a new state of the art in self-supervised learning on several popular benchmarks.

We'll see some of them in the results section. Point four: PIRL outperforms supervised pretraining of image representations for object detection, as we have seen in the first slide. Now that we have an overview of PIRL, let's look into the training process and loss in detail in the next video.

40 - PEARL Overview Part 2 English
==================================

![246.png](./images/246.png)
![247.png](./images/247.png)
![248.png](./images/248.png)
![249.png](./images/249.png)
![250.png](./images/250.png)
![251.png](./images/251.png)
![252.png](./images/252.png)
![253.png](./images/253.png)
![254.png](./images/254.png)

Welcome to PIRL. Here we'll look into the details of the training process and the loss, which is very similar to what we have seen in our last section on non-parametric instance discrimination. As usual, given an input image I, we pass it through ResNet-50; we get v_I, 2048 dimensional, which we pass through a projection network. Here in the paper, they refer to passing it through a projection network as f of v_I, which is just applying a non-linear function on v_I and getting a 128 dimensional vector, which we then normalize. In the same way, we have the jigsaw transformation of

I. Just a note: here there are only three images shown, but there are nine patches. As a matter of fact, the jigsaw transformation is the same as what we have seen in Jigsaw. The total nine patches are fed to the same network; these are shared weights, the same ResNet-50. We get the feature vector representations of the transformation, which are 2048 dimensional. Now the projection layer, where we have nine independent linear layers, all of which are 128 dimensional. As we'll see in the code, it is a linear layer which is 2048 cross 128. All the independent patches pass through these nine different layers. We get nine 128 dimensional vectors here, which we concatenate, which will result in a one one five two dimensional vector here, which is referred to as v_I_t, the representation of the transformed image. It is referred to as a function f, which is the nonlinear transformation on this vector. Then we have one more linear layer, which is again 128 dimensional.

The weights of this layer should be one one five two cross one twenty-eight, which will result in the final 128 dimensional vector. This last layer is called a function g on the transformed image. More specifically, it is function g of f of v_I_t. Then we have the 128 dimensional representation of the original image and the 128 dimensional representation of the transformed image. What PIRL wants is for these to be very similar to each other, through a similar approach as we have seen in our last section.

Just remember this f, which is the transformation of the original image, and g, which is the transformation of the transformed image I_t. We want to maximize the agreement between f of v_I and g of v_I_t, both of which are 128 dimensional and normalized. PIRL's loss is similar to NPID loss. The PIRL loss is a little more than the NPID loss. Let's see that in the next video.

41 - PEARL Loss English
=======================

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

Let's see how to calculate the loss for PIRL as well as how to train. As usual, you have your untransformed image I and transformed image I_t, which is a jigsaw transformation. You pass them through the shared network, ResNet-50. You get v_I and v_I_t as intermediate representations, which are passed through the projection network to generate f of v_I and g of v_I_t, for the transformed image. If you recall our last slide, f is different due to the intermediate layers. This is the memory bank.

So we have a memory bank, where m_I is the memory representation of feature vector v_I, and m_I slash is anything which is not I, or the negatives. If you remember this notation from the last section, PIRL wants this vector representation of our transformation to be very close to the memory representation of the original image. That's what makes it transformation-invariant, or robust, so the representation does not vary as the input varies. PIRL also wants this representation to be dissimilar to all the representations m_I slash, which are not the representation of I. This memory bank is initialized either with random 128 dimensional vectors, or zeros, or some pre-computed features.

So after this comparison is done for a batch, this memory representation is updated with v_I. We'll see in the code exactly how this is done. Finally, how to compare v_I and v_I_t, the transformed one? More specifically, v_I_t, which is coming out of the projection layer, will follow the noise-contrastive approach. As usual, we sample the negatives from the memory bank. More specifically, there are thirty-two thousand negatives being used in PIRL, which is much higher than NPID.

I think this is just because of the improvement in computing power. Finally, through the noise-contrastive approach, the probability that v_I and v_I_t are coming from the same distribution is governed by this equation. The only thing to notice: we take the dot product of the representation m_I and g of v_I_t divided by temperature, where g of v_I_t is the representation of the jigsaw transformation of the same image, which is coming out of the neural network, divided by the sum of the dot products of the representations of all the negatives, divided by temperature

tau, plus the same factor here. This is just smooth softmax, as we have seen in NPID. There is an issue here: if you notice, we are not really using this f of v_I, which is the representation coming out of the projection layer for the original image. If you think closely, f of v_I should be very close to the representation m_I and dissimilar to all the negatives. Let's see how to solve the potential issue where f of v_I is not being compared with the memory representation m_I, and also let's see the loss.

Finally, this is the loss between the representations of v_I and v_I_t, the sum; basically you do it on the whole dataset and minimize the negative log of these probabilities. Now, as we have discussed, this f of v_I should be compared with m_I. More specifically, f of v_I should be very close to the memory representation m_I and dissimilar to all the m negatives. We can define one more loss function between f of v_I and the memory representation of I, which is exactly the same.

We are comparing the representation m_I and f of v_I, which is basically the representation which is coming out of the neural network for the untransformed image. Let's see the full loss. So the full loss is governed by lambda into the NCE loss between the memory representation m_I and g of v_I_t, plus one minus lambda into the NCE loss between the memory representation m_I and f of v_I, which is the representation coming out of the neural network for the untransformed image. This figure measures the top-1 accuracy performance with varying lambda for classification, where the backbone is trained with PIRL as pretraining.

If you see, as we vary lambda from zero to one, the maximum performance is achieved when lambda is equal to 0.5. We'll also see in the code typically lambda is 0.5. Finally, note one thing: if lambda is zero, then the loss between the memory representation m_I and v_I_t goes away. The only thing that remains is the loss between the memory representation m_I and v_I, which is the same as NPID, because in NPID there is no transformation; all they do is compare the representation m_I and v_I.

That's all about the PIRL loss. Let's move into the results first before we see the actual code.

42 - PEARL Results English
==========================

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

Welcome to the last video in this section on PIRL. We'll see some of the interesting results from PIRL. One of the reasons PIRL was designed is to learn transformation-invariant representations, if you remember. What does that mean? The representation should not vary with the transformation. PIRL compared this with the jigsaw paper, which we have already seen. What PIRL does: it applies various transformations on top of Jigsaw and gets the 128 dimensional L2-normalized feature vector, and then compares it with the untransformed representation of the same image.

This graph shows on the y-axis the portion of the samples that are taken for the comparison. The horizontal axis shows the distance. If you see, at 20 percent of the sample data, the distance is around 0.34 for PIRL, whereas the distance is around two point something for jigsaw, which proves the fact that PIRL is more robust to transformations than jigsaw puzzles. There's something very interesting: they pretrain the backbone with the YFCC dataset and then do the object detection task on Pascal VOC 07 dataset, as well as classification on ImageNet, which is pretty interesting. PIRL used only one million images of YFCC, whereas Jigsaw used a hundred million images, and the ImageNet classification with so much less data is fifty-seven point eight percent, and for Jigsaw it is forty-eight point three. Similarly on Pascal VOC dataset, where the challenge is for object detection, you can see PIRL achieves a mean average precision of seventy-eight point eight percent, which is comparatively higher than all the other existing methods.

If you're interested more in this, you can dig deeper into the paper. PIRL also reports one more experiment, which is how many image permutations you want to generate per image, which is represented on the horizontal axis. If you remember, in jigsaw, per image on average it solves sixty-nine jigsaw puzzles. I'm not sure how they achieved this, but it looks like they have gone up to three point six million, nine factorial permutations per image. And if you train the backbone like this and then do object detection on Pascal VOC dataset as usual, you can see the mean average precision keeps increasing as the number of permutations increases. Although interesting, I think it would be very hard to reproduce this result.

Finally, it is customary to compare with the Pascal VOC dataset with PIRL as the pretext task, and then with ResNet-50. As you've seen, and it was a complete surprise, at seventy-five percent IoU the average precision on object detection using VOC 07 is forty-five point nine percent. I think for the first time PIRL as a pretext learning task, with object detection as the downstream task, beats the complete supervised object detection performance by almost one point one percent, which is quite remarkable.

Finally, we compare PIRL as a pretext learning task with image classification as the downstream task on the ImageNet dataset. If you see, PIRL as a pretext learning task, with a linear layer on top of it for the classification task on the ImageNet dataset, achieves a performance of sixty-three point six percent, which is still almost 10 percent lower than the complete supervised way of training. There are a lot of different kinds of results in this paper. If you are interested in this area, you can look into it.

But as you can see, all these unsupervised learning techniques, for example MoCo, rotation, DeepCluster, are pretty interesting and can be applied based on the domain you're working on. It is not necessary that you go by these accuracy numbers, but these pretext learning tasks help the downstream tasks in various ways, based on the downstream objective and learning objective. That's all for this section. As we have seen, PIRL's loss is similar to NPID's loss; in the next section, we'll see the code of both NPID and PIRL.

## 11 - PEARL and NPILD code

43 - NCE & Memory Bank Code English
===================================

See the code [here](./12.ipynb)

Welcome to the code of NPID and PIRL. We will not be touching the neural network in this notebook, but we'll set up the same context and we'll see how training works. That's why I named this notebook "working of NPID and PIRL". The reason for doing this: we'll be looking into multiple concepts put together, for example the memory bank, NCE loss, as well as we'll be using the idea we have seen before, the non-parametric softmax implementation using torch cross-entropy. As usual, mount the drive, have the imports, have the device.

Let me go to the last cell and give you the context. Let's say we are training with a batch size of four, and of course our neural representation is 128 dimensional, and we have the noise-contrastive estimator, which is used to calculate the loss. We'll see the memory and the noise-contrastive estimator up top. Let's say we are training for 10 epochs. So you iterate through the epochs. First thing we do, we update the weight count. This will update how many times we are updating the memory.

Then let's say we get a random batch of images, which is represented by this, and we return the representations from the memory for this particular batch, which are stored in the representation variable. Then let's say we pass it through the neural network, and the output is four cross 128 dimensional. Then we calculate the noise-contrastive loss between this representation and the output. That is what we do in NPID, because NPID does not have any transformation.

Then this loss gets added to the loss. Then in the case of a real neural network, we'll do a backprop and save the model if required. And at the end of the iteration, as we have discussed in the theory video, we'll update the memory representation with the current output of the neural network. Now let's see the memory class. In the memory class, you'll see the memory is kept twice: one is named memory, one is weighted sum. We initialize to zeros with the size and 128 dimensional vectors; the weight is 0.5.

And in the initialize code, this is the first time we're initializing. We go through the data loader, we get the images, we pass them to the neural network, get the representations, detach every representation to CPU and convert it to NumPy, and then store that representation in weighted sum as well as in the memory. So for the first time, weighted sum and the memory are exactly the same. What happens when we do update?

We update the weight count every time we update the memory representation. So this gets updated as one plus one minus the weight, which is 0.5, into weight count. So rather than incrementing the weight count by one every time, it takes 50 percent of the previous count and then adds one. And the code for weighted sum: we take the current representation values and then we take 50 percent of the previous representation. It is just like we are giving

fifty percent weightage to whatever has been learned before, and ultimately this memory is nothing but this weighted sum divided by weight count, more like the average. Return representation is a very simple function: given an index of images, return the memory representation as a torch tensor. Return random is also very simple: it takes the argument how many random images you want, the negative batch size, and also takes the index of the image for which you want the negatives.

This is required because, if you remember, m_I negatives are all the images which are not m_I. Let's look into the noise-contrastive estimator, NCE. The class only takes one parameter, which is the negative batch size, or negative_nb. If you refer to the theory video, the function call takes the memory representation of the original images, which is original features, and the neural representation of the jigsaw features as patch features. It also gives the index of all the images for which we are calculating this NCE loss.

Now, as we have seen in the non-parametric softmax implementation with cross-entropy, we go through the batch size. We have a temperature, we have a cosine similarity, which is nothing but the dot product if you remember the vectors are normalized. That's what we have done in the non-parametric softmax and cross-entropy implementation. Then also we initialize the criterion. Then we sample the random negatives from the memory, convert it to a tensor, then we calculate the dot product

of the memory representation and the jigsaw features representation which is coming out of the neural network for the current iteration, and we divide by temperature, and also we compare the jigsaw representation with all the negatives and divide by temperature. Then we concatenate this original representation and negative representations together, so this original representation's dot product is always at the zeroth location. Then, as we have seen when calculating cross-entropy, we calculate the cross-entropy giving it the label zero.

So it compares how much this particular image's memory representation is similar to the jigsaw representation which is coming out of the neural network, divided by all the negative dot products plus this one itself. This idea we have seen with the non-parametric softmax with cross-entropy implementation. I have put prints in the cells to make you understand the dimensions. So let's run this cell for 10 epochs. First, we get the neural representation of our batch, which is batch size cross 128 dimensional.

Then we go through this batch in the noise-contrastive estimator, one by one. The memory representation of the image is one cross 128 dimensional, as well as the jigsaw representation which is coming out of the neural network. If you see, I'm using a negative batch size of five, so the negative samples taken from the memory representation are of shape five cross 128, and the matrix of similarity, which is nothing but the dot product between the current neural representation of this image, which is nothing but the current jigsaw representation of this image, which is this one, contrasted with all the negatives.

That's how you get five numbers here. And the image similarity is the dot product between the memory representation of the original image and the representation which is coming out of the neural network. This is only one. When concatenated, this one will come at the beginning; that's why the size is one cross six. And that's why when you pass the label zero, cross-entropy loss will work. Finally, I plotted the loss, which is not very meaningful, just for fun.

That's all about the working of PIRL. Let's see the actual PIRL in action and how to train your model, as well as the exercise for this segment, in the next video.

44 - Network and Training NPILD & Pearl Code English
====================================================

See the code [here](./13.ipynb)

Welcome to the full code of NPID and PIRL. I have kept the paper and the original repo here, from where most of the code has been taken. As usual, mount the drive, we have our imports. We'll be using CelebA, so let's check if we have the data. Now we have our jigsaw loader, and we visualize the jigsaw images. These are some of the jigsaws which should be passed to the CFN. As you can see, some of them are extremely hard. Now, this is our memory bank, as we have seen before.

The only thing is that we can initialize the memory bank with a pretrained ResNet. So if you pass all the images through this ResNet, you take the output, convert it to CPU and then store it in the memory. Then we have the NCE loss, which we have seen before. Let's look into the network. So as usual, we have our pretrained ResNet as a backbone. We take the network up to the L minus one layer, and then we have two linear layers: one is for the original image, if you remember, which is 2048 cross 128 dimensional, and one more layer for the concatenated features to pass through, which is one one five two cross 128 dimensional.

Now let's look into the forward function. In the forward function they have given two modes. Mode zero is the one that you can use for NPID, where it will return only the representation of the image. For the transformation of the image, in mode one, they do something like return reduced image features, which is written here. So the original representation will come from the same function, return reduced image features, which just takes the output from the network, flattened to a 2048 dimensional vector, then passes through this linear layer, which is 2048 cross 128 dimensional, to get this 128 dimensional feature. And for patch features, what they do is iterate through all the patches, and all these patches go through the same function to get 128 dimensional patch features, which get appended to this list. And at the end, they return the concatenation of all these features together, a one one five two dimensional vector, which then passes through this connect_patches_feature layer to get a 128 dimensional vector.

And then you return all the original features as well as the patch features. Then we initialize the memory. I have kept changing all the files, so I am initializing the memory randomly, and we have our negative batch size of 4096, learning rate 0.001. We are using SGD and the noise-contrastive estimator. You can also use Adam as the optimizer. Then we start training for any number of iterations. We calculate loss one and loss two. Loss one is between the memory representation and the representation of the jigsaw transformation of the same image.

And loss two is just NPID, where we compare the memory representation with the neural representation; the memory representation and neural representation of a particular image are compared. So if you are training for NPID, make sure you make this mode equal to zero, and no need to calculate loss one; make it equal to zero. The loss is nothing but lambda, which is 50 percent, so the final loss is 50 percent loss one plus fifty percent loss two.

Then finally we do the backprop, we update the memory with the latest representation, and we save the model. I have given this model along with the resources, which is only for two epochs, which can be found in the models folder. As an exercise, why don't you guys try training NPID or PIRL for a robust face representation system using the CelebA dataset, and also see the results. I think it would be better if you do face detection using MTCNN before passing through the neural network for the representation.

Thank you. And that's all for NPID and PIRL.

## 12 - SimCLR

45 - SIMCLR Overview English
============================

![277.png](./images/277.png)
![278.png](./images/278.png)
![279.png](./images/279.png)
![280.png](./images/280.png)
![281.png](./images/281.png)
![282.png](./images/282.png)

Welcome to the section on SimCLR: A Simple Framework for Contrastive Learning of Visual Representations. SimCLR stands for simple contrastive learning. If you notice, in our last section, which is PIRL, there also we were doing contrastive learning, where we try to maximize the agreement between I and I_t, where I is the image and I_t is a transformation of that image. SimCLR is a seminal idea in the area of self-supervised visual representation learning, and most of these ideas are carried forward further in SupCon.

One of the improvements you can think of: SimCLR doesn't use any memory bank. But we know in any kind of contrastive learning, the longer you train and also the larger the batch size, that helps the network to learn robust representations. There are some ablation studies which have been done in this area. We'll see that in the results. These images are taken from the paper, where the paper does an ablation study of different kinds of augmentations and their effect on the performance.

Let's look into it in more detail. Let me give you an overview of SimCLR. Point number one: SimCLR does not use any memory bank. If you remember the loss function with the I and the transformation from the last section, PIRL, which uses a memory bank, the loss is governed by these two losses, where the memory representation from the memory bank is used. SimCLR removes the need for this memory bank. Point number two: SimCLR doesn't use a jigsaw transformation; rather than that, it uses an augmentation policy, which is random crop with resize, color distortion

and Gaussian blur. Point number three: in the ablation study we have seen before, using the last 128 dimensional vector after the nonlinear layer improves the performance of the classification further, as well as it improves the semantic quality of the image representation learned by the neural network. Also, this paper argues that the normalization and temperature factor, which is used in the NCE loss, plays a key role. Point number five: any kind of contrastive learning benefits as you have larger and larger batch sizes.

So here you need to have a very large amount of memory, which is specifically mentioned in the training section. This figure is taken from the paper, which shows the overall process of training. You have an image; you apply two different kinds of transformations, t and t dash, and you get two augmented versions of the same image, x_i hat and x_j hat. You pass them to the shared neural network, get the representations z_i and z_j, maximizing their agreement in a noise-contrastive approach, as we have seen in PIRL. If this much detail is good enough for you, you can definitely jump to the code section. In the upcoming slides we'll see this in more detail.

46 - SIMCLR & Multiview Batch English
=====================================

![283.png](./images/283.png)
![284.png](./images/284.png)
![285.png](./images/285.png)
![286.png](./images/286.png)
![287.png](./images/287.png)
![288.png](./images/288.png)
![289.png](./images/289.png)
![290.png](./images/290.png)

Before we jump into the algorithm and loss, let's understand what an unsupervised multiview batch is. One thing: SimCLR is still completely unsupervised visual representation learning. This is an example of a multiview batch. For a particular image, we have two augmentations of the image x_i, and with a batch size of 8, we get 16 augmented images. These two transformations are different: one is t and one is t dash, which are taken from a set of transformations, which is represented by T. Don't confuse it with the temperature.

When you see the dataset in the code, all we need to do is define a class which is called TwoCropTransform, which does two augmentations for a single image, using transformation t and transformation t dash. Also in SimCLR, what we want is: let's see, this particular example of this particular image, the representations of these two should come close to each other. So this will be a positive pair. And for this particular pair, everything else in the batch is negative.

So you see, you don't need to sample the negatives explicitly, as we do in PIRL or NPID training. And also a batch size of N, which here is 8, will result in 2N minus 2 negatives. So basically for this particular pair, there are 14 negatives. Let's see all of SimCLR in a single slide. So as usual, for a particular index i, we have two augmentations of that image: one is x_i and one is x_j. We pass it to ResNet-50, and we call its 2048 dimensional representation h_i.

We pass it through one more layer, which is also 2048 dimensional, which is governed by this W1, which is 2048 cross 2048. Then we apply a nonlinear activation function, which is very important in this case. And we have the last layer, which is 128 dimensional, governed by this W2, which will be 128 cross 2048. Finally we get z_i, the representation of x_i. The same thing goes for the other augmentation, which is x_j:

z_j is the representation of x_j, which is the positive for this particular pair. And the loss function, as usual: we want these to be very close to each other, maximizing agreement, and for this particular pair, we want all the negatives to be far from this representation. Finally, this is the loss between the representations of x_i and x_j, which are represented as z_i and z_j. One thing to notice is the loss is symmetric: we not only do it between i and j, but we also do it between j and i.

We'll see the loss in more detail in the next slide.

47 - SimCLR Algorithm and Loss English
======================================

![291.png](./images/291.png)
![292.png](./images/292.png)
![293.png](./images/293.png)
![294.png](./images/294.png)
![295.png](./images/295.png)

Finally, let's see the loss. We want to minimize the negative log likelihood over the whole dataset. You compute the similarity between z_i and z_j, the exponential of that, divided by tau, divided by the sum of the exponentials of the similarity between z_i and z_k, for k from one to 2N, divided by tau. So basically, rather than one pair, we contrast z_i with every other negative; that is what is mentioned here. We compute this loss not only between i and j, but also between j and i.

This is also something called self-supervised contrastive loss, or self-SupCon. The similarity between z_i and z_j, if they're normalized, is nothing but the dot product, which measures the cosine similarity, and it is simply scaled by tau. The algorithm is very simple: for a batch of N images, and a set of transformations, which are mentioned as T. Then for all these N images, we apply two different augmentations, one is t, one is t dash, applying these transformations,

we get x_2k minus 1 and x_2k, which is the same as x_i and x_j, if you refer to the previous slide. Then h is the original representation, and then you get the projection z. Then we calculate the pairwise similarity between i and j, which is nothing but the dot product. Notice one thing: they normalize the values of both. Then we define this function. And finally we calculate the loss between i, j and j, i, which is mentioned as l of 2k minus 1, 2k. Then we take the sum of this loss for the whole batch, divided by 2N, and then we minimize this loss. One thing mentioned in this paper is that they throw away the projection layer if doing classification or object detection kinds of downstream tasks; then we want to do that on h, the representation. In that case, you can throw away the projection. But if you are doing something like image retrieval or image search, this z actually is the semantic representation of images, and this 128 dimensional vector is what you use for similarity or image search.

That's all about the algorithm and the loss. Next, let's see the training details and the results.

48 - Training Details English
=============================

![296.png](./images/296.png)
![297.png](./images/297.png)
![298.png](./images/298.png)

Let's talk about the training details that are mentioned in the paper. Point number one: they don't use any memory bank. They train the network by varying the batch size from 256 to 8192. One thing to note: specifically, with a batch size of 8192, you get 16382 negative examples per positive pair. So you need a very large amount of memory for a very large batch size.

There's a specific optimizer that is being used, which is LARS. This is very useful when you have a very large batch size; you cannot use standard SGD anymore. They train the model using Cloud TPUs, with 32 to 128 cores depending on the batch size. With 128 TPU cores, it takes only one point five hours to train ResNet-50 with a batch size of four zero nine six for 100 epochs. I would recommend you do it on TPUs if you are going for any production-level application. Find out if TPUs are available in your zone from this link, which are available in Google Cloud.

49 - Softmax is invariant under translation Important English
=============================================================

![299.png](./images/299.png)
![300.png](./images/300.png)
![301.png](./images/301.png)
![302.png](./images/302.png)
![303.png](./images/303.png)

So before we end this SimCLR section, I want to talk about one more thing, which is: softmax is invariant under translation. This is useful because we'll see this idea being applied in the code of SimCLR and SupCon for numerical stability. So what does that mean? This is our classic softmax, whether these are weights or it could be neural representations, it doesn't matter. This is our traditional softmax. Now, if you translate each of these w_i transpose v by some constant c, as well as for all the w_j transpose v,

so if you translate like this, the probability of feature vector v belonging to class i will remain the same. So translation will not affect the probability; that is, it will not affect the joint probability, as well as your loss function, which is the log likelihood of your joint probability. Why is that so? We can verify very easily, because e to the power x plus c is nothing but e to the power x into e to the power c. So in both numerator and denominator, the constant comes out and they cancel each other. As a matter of fact, in the coding exercise, you should be able to verify this same idea. For more details, visit this softmax function link. You can see other interesting properties of softmax. That's all. Thank you!

## 13 - SupCon & SimCLR Code

50 - Supervised Contrastive Learning English
============================================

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
![319.png](./images/319.png)

Welcome to supervised contrastive learning. This is primarily done by Google Research and published in April 2020. If you understand SimCLR, supervised contrastive learning you can cover very quickly. All of this course talks about unsupervised visual representation learning. This is the only section where, in case you have the semantic labels of the images, you can do contrastive learning in a supervised manner. That's why this is called supervised contrastive learning.

We have already seen in SimCLR self-supervised contrastive learning, where for a particular image we draw two augmentations. We call them anchor and positive, and everything else in the batch is negative. Supervised contrastive learning, or SupCon, extends this particular idea. So let's say along with the images, you also have the labels. So for each image you generate two augmentations: for this particular dog there are two augmentations, for this

also there should be two augmentations, and you also know the labels of all these images. So these are all cats. So for a particular anchor, not only this is a positive, this also is a positive, and everything else is negative. I have taken both of these pictures from the paper. I think there should be two augmentations for all the images if you care about perfection. Also in the paper, they say SupCon loss consistently outperforms cross-entropy with standard data augmentation. We'll also see the comparison between SupCon and SimCLR.

I have covered my preferences in the tips and tricks section. On ResNet-200, SupCon achieves a top-1 accuracy of eighty-one point four percent on the ImageNet dataset, which is 0.8 percent above other methods which have been tested on this particular architecture. I would like to add one thing. As we have seen so many results, and everyone seems to outperform the previous one, but when they say they outperform, that is for a certain architecture or a certain dataset.

So you have to take the results with a little grain of salt. Also, whenever someone says they are outperforming something, it is always constrained with certain conditions. We have already seen the unsupervised multiview batch. Now we also have the labels, so we'll have a supervised multiview batch, which is the same as the unsupervised multiview batch, except we have the labels. If you see carefully, for a particular image, what are the positives? All the cats in this batch are positives.

So for this particular cat, there are three positives and everything else is negative. So as usual, for a particular image we draw two augmentations; let's call them x tilde. We pass both of them, same as we have seen in SimCLR, and we generate z_i and z_p, the anchor and the positive, and we want to maximize the agreement between these two. So for this particular cat, it will also be contrasted with other cats, or other z_p's, which are in the batch. Finally, this is the loss, which is exactly the same as SimCLR; the only thing is that it is summed over all the p's and divided by the cardinality of P_i, and in the denominator it is summed over all the a's.

So let's see what this P_i means in the next slide. So this is the setup. I'm taking the equation from the paper itself. So the first part: it is the summation of the loss over the whole dataset. Let's get into this. This is the log probability between z_i, which is the representation of x_i tilde, with z_p, which is the positive. In case of our cat, there are three positives, as we have seen; we have to do this three times, if we refer to our previous slide, for the particular cat example.

And now we need to see what this A_i is: A_i is basically everything in the batch except x_i. So we take this log, sum it over p, divide by this cardinality, then you sum it over the whole dataset, or the whole batch. They have one more loss, which is SupCon-in. I'm not getting into the details of this more, because even in top-1 classification, SupCon-out always outperforms SupCon-in in a significant manner. That's all about SupCon. Let's see the SupCon code next.

51 - Mocking SimCLRCode English
===============================

See the code [here](./14.ipynb)

Before we jump into the code of SimCLR and SupCon, let me give you a little background on how to calculate the dot product in two dimensions. So basically we have to calculate this loss. This is specifically taken from supervised contrastive loss. SimCLR also has the same loss; only you don't have this one divided by P_i, because in SimCLR, for each anchor, there's only one positive, and it doesn't use any label information. So when you calculate z_i dot z_a in a batch,

let's see how to do that. So let's say your batch size is two and your feature dimension is three. So if you do two transforms or augmentations of these images, your features will be four cross three, which will come out of the neural network. Now, if you transpose this four cross three matrix, you'll get a three cross four matrix, which will look like this. And if you do a matmul, what will happen: we'll multiply this row with this column to get this one. So if this particular vector is the representation of the image, then this top-left-most value is nothing but z_i dotted with z_i itself.

Similarly, the way matrix multiplication works, this value will be the multiplication of this row with the column two, four, five, which will tell us how close the images are, to be more specific, how close the representation of the first image is to the representation of the second image, which is two, four, five. And that value will come in this particular cell. This is the way you calculate the dot products. Now let's see the actual code. So this one is named mock SupCon, or SimCLR loss, which looks like this, where we don't have the P_i, as I have mentioned. Let's assume your feature dimension is three and your batch size is four. Let's see the output first before we look into the code.

So your batch size is four and feature dimension is three. So what will come out of the neural network is eight cross three dimensional vectors. So then we have our anchor feature, which is eight cross three dimensional, and we have our contrast feature, which is the transpose of this, which is three cross eight dimensional. So as we have seen in the slide, if you do a dot product between these two, you get an eight cross eight dimensional matrix, which is nothing but how close the representation of each image is to all the other images in the batch, which are represented vertically here as three dimensional vectors.

Remember, our feature dimension is three. I have only printed the shapes; I did not print the actual matrix which comes out of the dot product between the anchor and contrast features. All these variable names are as they are present in the official repo; I did not change them. After that, what we need to do is calculate something like logits max, which is nothing but the maximum value across the row in this eight cross eight matrix, which is represented by this.

And then what we do is we subtract this maximum value from this anchor dot contrast along this axis. This is nothing but what we have seen: that softmax is invariant under translation. This is done for numerical stability. So once this is done, we create a mask. This mask is nothing but an identity matrix, the shape of which is four cross four; remember our batch size is four. Then we repeat this mask along the rows and along the columns to get this eight cross eight matrix.

And then we create something like the logits mask. If you see, in this logits mask, all the diagonal elements are zero. What this means is the anchor is never going to be contrasted with itself. That's why you can see zeros across the diagonal. Then we create something like mask into logits mask, which looks like this, which tells us the first image will be contrasted with the augmentation of the image which is present in the fourth location. Similarly, for the second image,

it will be contrasted with the fifth location image, which is the augmentation of the second image. Then what we do: we take the exponential of the logits and multiply it with the logits mask. So this is nothing but exp of z_i dot z_a, so along the diagonal we'll see all the elements will be equal to zero. Then we take the exponential sum across this axis, which looks like this, which will be eight cross one dimensional. And then we have to calculate the log probability, which is nothing but logits minus the log of this exponential sum.

We have seen this before. If you remember, log of exp of z_i dot z_p divided by the sum over all the z_a such that a is not equal to i; that's all that is happening below. So log of something divided by the sum becomes this particular dot product divided by this temperature, minus this whole sum. That is what is being done here. After that, we have to calculate the mean log probability, which is nothing but the mask into the log probability. And then we sum this mean log probability along this axis.

So this particular axis is calculating the loss of a particular image across the batch. And then we have the sum, as we see in the formulation, and then we divide by mask.sum. This will always be equal to one for SimCLR, because there are no labels; for every anchor there is only one positive. This is what the cardinality of P_i is. So for supervised contrastive loss, we'll see this mask.sum will be equal to the number of images whose label is the same as the anchor image.

Finally, we calculate the loss by multiplying this whole thing by something like self.temperature by self.base_temperature, mostly. This is the base temperature and this is tau. And then we take the average. So now let's look into the code line by line. So we create this artificial feature, which is eight cross three dimensional. Then we have anchor count and contrast count, and then we have our anchor feature and contrast feature. When we calculate anchor dot contrast, we do torch.matmul of anchor feature and contrast feature transpose. And then the whole thing is divided by the temperature. Then we have logits max, which is taking the maximum across dimension one of anchor dot contrast. Then we have this whole numerical stability, as we have discussed. Then we create this mask, repeat the mask, and we create the logits mask. And the final mask is nothing but mask into logits mask. Then we have exp logits, which is torch.exp of logits into logits mask, and log prob, which is nothing but logits minus the log of the exponential sum.

Then we have the exponential sum, calculate the log probability, mean log probability, the average, calculate the final loss, and take the average loss for the batch. That's all on the working of SupCon. The only thing that gets added to this concept is the concept of labels. So let's see the actual SimCLR and SupCon in the next video.

52 - SimClr and Supervised Contrastive Learning Code English
============================================================

See the code [here](./15.ipynb)

Let's look into the code of SupCon and SimCLR. I have included the paper and the original repo. As we have seen, SimCLR loss is the same as the supervised contrastive loss; the only thing that gets added is the cardinality of P_i, where P_i is all the positives with which i is contrasted. So as usual, mount the drive, then let's check if we have the data. Then we do this TwoCropTransform. So the transformation pipeline I'm using is very simple, which is just random resized crop, random horizontal flip, and then convert to tensor.

And I'm not normalizing here, to see the effect of this transform. So all I need to do, as we have discussed, is you have to create this TwoCropTransform class, which takes the transformation that could be applied on the images, and the call is the magic function in Python. So in the call, given an image, it will return two transformations of the same image, which is just calling this transform on the input twice. As we have seen before, we cannot use the PyTorch built-in CelebA, so we have this class, which we have seen before.

We define a batch size, the image size and the image folder. Then we define the train dataset using that class, CelebA dataset, and the train loader. And let's visualize some of the results. So as you can see, for a batch of eight, it will generate 16 images; these two images are transformations of the same original image, same as this, same as this. Then let's say we are using a model, and we are using ResNet as a backbone, which is nothing but from torchvision models, and we are using a feature dimension of 128 as of now. We'll train the system using either SimCLR or supervised contrastive loss, and the dimension of the second last layer is 2048 dimensional. This is the network for supervised contrastive, as well as SimCLR. So we take the backbone and the dimension. We have the state dictionary; you're not using it right now, but if you have pretrained the model, using the state, you can load or update the state of the model with the pretrained weights of SimCLR or supervised contrastive loss. So we take the backbone up to the second last layer. If freeze_param is true, the backbone will be frozen. Then we have the average pool to get the 2048 dimensional vector.

This is not really necessary; you can do minus one here and don't do this. Then there are two kinds of projection here. One is a linear projection, which is 2048 cross 128 dimensional, or you can do a multilayer perceptron, and in the SimCLR paper they've shown the MLP always outperforms this linear 2048 cross 128 dimensional layer. Rather than that, what you do is you put a linear 2048 cross 2048 dimensional layer, as we have seen in the theory part.

Then we have a nonlinear activation like ReLU, and then we have a 2048 cross 128 dimensional projection. Remember, this 128 dimensional projection layer is very important for image similarity or faces. So we have a forward function: we pass it to the backbone, then we get the 2048 dimensional vector, then we pass it through this linear head, then we immediately normalize the vector, which is very important, and we return this 128 dimensional vector, which is used by the supervised contrastive or SimCLR loss. We initialize the model,

.cuda. You can also put model.cuda, rather than .to(device); .to(device) is always preferable. Then we have also supervised contrastive loss, which is exactly the same as what we have seen in our last video. The only thing: here we can pass labels, and if we pass labels here, this mask will change, as well as when you do mask.sum, this will vary based on the batch, how many cats are there, if you remember the theory. Then we have our criterion, which is SupConLoss,

and the optimizer, which has learning rate, momentum and weight decay, and we start training. We iterate through the train loader, with images and labels. So I'll be using SupCon loss with labels. If you don't pass labels, the SupCon loss will be like SimCLR. I get the images and labels. We need to get the features out of the model, the features as we have seen in our last video, then pass the features through the loss function with the labels and the features,

and calculate the loss, and based on this loss, we do backprop. So let's run this. As you can see, the training is starting, but you'll see it will fluctuate a lot, especially in the beginning, before the loss stabilizes. You can go for TPUs if you have a very large batch size, or you can fall back to other options like PIRL or NPID. That's all about SimCLR and SupCon. Let me know if you have any questions. I'll be happy to answer them in the Q&A section.

Thank you.

## 15 - Few More ideas in Visual Representation Learning

53 - Vissl & Albumentations English
===================================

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

Before we talk about these ideas being applied in the areas of speech and NLP, et cetera, I wanted to talk about one library by Facebook Research, which is called VISSL. As you can see here, this library offers multiple seminal ideas in the area of unsupervised visual representation learning. Let me show you what is in the page. You will see here they have given the code as well as 60-plus pretrained unsupervised model weights. The claim is that you should be able to reproduce the results of some of these ideas:

SimCLR, NPID, PIRL. I think the spelling is wrong here; in the paper it is PIRL. Also ClusterFit, DeepCluster, Jigsaw, RotNet. Also the code supports single-GPU, multi-GPU, as well as multi-node training, as well as large-scale training with very large batch sizes. They have provided ZeRO, FP16, LARC, all these different optimizers. There is one more library I wanted to talk about, especially in terms of data augmentation perspective for visual representation learning, which is called Albumentations.

This is also open source and mostly done by Kaggle Masters and Grandmasters. As you know, torchvision does not support all the transformations that are required. That's why we have seen a lot of usage of PIL and its transformations. Albumentations can help in that aspect. The supported transformation list is very big, as you can see here: some of them are RGB shift, hue saturation value, channel shuffle, random contrast, random gamma, etc. You can still use torchvision along with Albumentations; all you need to do is, in the transformation pipeline,

you use the Albumentations transformations. Also, there are some very interesting ideas which Albumentations supports. Let me show you one. One of the tasks which Albumentations supports is image segmentation, so it will transform the image, and Albumentations can automatically transform the segmented image. One very interesting use case is Albumentations supports keypoint augmentation. If you're training a neural network for landmark detection and you want to generate additional data, Albumentations can help a lot.

This is an example of keypoint augmentation. That's all I wanted to mention on VISSL and Albumentations. Once you use these libraries, let me know your experience. Thank you.

54 - Tips From My Expeience English
===================================

![330.png](./images/330.png)
![331.png](./images/331.png)
![332.png](./images/332.png)
![333.png](./images/333.png)
![334.png](./images/334.png)
![335.png](./images/335.png)
![336.png](./images/336.png)

Welcome to the tips and tricks section. I'll try to cover some tips and tricks which I found useful in my long professional career of putting these ideas in production. First, let me cover some of the tricks for triplet networks. A triplet network performs as good as your triplets are. So basically it gives you control for choosing the positives and negatives, not like other approaches like SupCon, SimCLR. So it is very useful in some tasks like fashion, where you want to do some clothing retrieval or street to shop.

Given this street image, you want to find out the top k products which are very similar to this product. So when you're generating the triplets, you can generate triplets based on your requirement of similar products. Also, when training initially, don't start with hard positives and negatives. If you do that, the triplet network very quickly gets stuck in a local minimum. There are mathematical proofs for this point, and I have personally seen this happening. The best way to train a triplet network is to train it gradually.

Start with easy triplets, then retrain the system with medium triplets, and then retrain the system again with hard triplets. FaceNet is a great example of triplets, and if you look into the FaceNet paper in detail, you can also get an idea of how to generate this training data gradually, and you will be able to learn very robust representations. I want to share a few more tips and tricks in the SimCLR and SupCon domain. In my personal experience, I have always found SimCLR, or self-SupCon, superior in terms of semantic representation than supervised contrastive loss.

My work primarily involves an information retrieval kind of environment. This particular point I'm making is from that perspective. Also, note supervised contrastive loss requires semantic labels, so we cannot completely say it is unsupervised. For large batches, use the LARS optimizer as of 2021, which is a kind of learning rate scaling; you can find more information regarding this in the SimCLR paper. Now, SimCLR and SupCon: both of these ideas you can put into production only if you can handle a very large batch size.

So you need very high-memory GPUs, or you have to do some distributed training mechanism. But as a matter of fact, even if you look at the constraint of GPU memory as of 2021, you cannot train the system optimally on GPUs, so you have to go for TPUs. So what to do if you don't have a very large amount of GPU? Should you train them with a small batch size? I would say don't do that. You can always fall back to approaches like PIRL, which is awesome. I have personal experience with PIRL.

It can give you competitive results in production. As we already know, the memory bank is very optimized: for ImageNet, one point two million images, it only needs six hundred MB of RAM. So based on your data requirement you can scale accordingly. Just remember one point: all these ideas are very useful in tasks where the test-time data is different from your training-time data, as we have mentioned before. So you don't have to continuously train a system and make it overfit on your training data.

Finally, I would say it's not possible for me to share all the tips and tricks in the slides, but in case you have questions, please feel free to ask; I'd be happy to answer. Then finally, I would like to thank you again and appreciate your time. I'd really appreciate some feedback and a review of this course, for me to improve the course further as well as to create more courses in the future. Thank you very much. I hope you apply these ideas in your career and your production-level products.

55 - Few More ideas English
===========================

![337.png](./images/337.png)
![338.png](./images/338.png)
![339.png](./images/339.png)
![340.png](./images/340.png)
![341.png](./images/341.png)
![342.png](./images/342.png)
![343.png](./images/343.png)

First of all, I'd like to congratulate all of you for completing the course. If you have gone through all the code and you understand all the concepts, you have learned quite a lot. If you are thinking what next, I would say the possibilities are immense, irrespective of the domain you were working on. Before we finish the course, I want to give you a few more interesting ideas. First of all, depending on the domain you're working on, you should definitely try these ideas.

I have personal experience with all of these ideas in building some of the production-level products. And I guarantee you, the results are amazing. You can build applications like image search, which is available in Amazon, or you can build very robust face recognition systems. There are a few papers I could not cover, but you should definitely look into them. One of them is DeepCluster. In this paper, what they do: they get the representation, then cluster it, and try to find the optimal clusters through an iterative process.

This paper also talks about visual representation. This can also work for other domains. One more paper from Facebook AI Research, which is called SwAV, which is very similar to this paper: rather than contrasting individual image representations, they try to contrast clusters to generate very robust representations. There is one more paper called MoCo. I think we have seen multiple references to MoCo in our videos. This is called Momentum Contrast for Unsupervised Visual Representation Learning,

by Facebook Research. This is also sometimes referred to as MoCo v1, and this is MoCo v2; both of these ideas are very similar. There is one more paper, which is contrastive learning of sentence embeddings, by Google. This paper talks about contrastive learning in the space of NLP for generating better sentence embeddings. There is one more paper, which is called ContraGAN, where they use contrastive learning for conditional image generation, or conditional GANs.

All these ideas are very interesting. You should definitely have a look, and this can give you very good ideas for your next product. Finally, there is one more paper, which is in the area of speech. This diagram is taken from the paper; I think it is very easy to understand. If you have a large amount of audio data which is completely unlabeled, let's say you take the raw waveform, generate two transformations of that raw waveform, and then you pass it to your network, which we call the encoder network.

As we have seen in vision, we also get the projection, which is the representation, and we can maximize agreement the same way as we have done for vision tasks. This can make you learn very good representations of speech waveforms without any kind of labeling. Then you can use this network for further downstream tasks such as speech recognition, sentiment, etc. That's all for this section. There are many more promising ideas; I'll try to add some of these ideas in this course.

## 16 - DeepFakes & Beyond Second Part of the courseInProgress

56 - Introduction to DeepFake & Beyond English
==============================================

![344.png](./images/344.png)
![345.png](./images/345.png)
![346.png](./images/346.png)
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

Welcome to the next part of the course, which primarily includes generative networks as well as variational autoencoders. We'll start with the darker side of generative networks and variational autoencoders, with deepfakes and beyond. I kept the link of the DeepFakes and Beyond survey paper. This survey provides a thorough review of multiple techniques for manipulating face images, including deepfake methods, as well as methods for facial attribute manipulation, et cetera. In this course, we'll talk about multiple methods, including deepfakes, as well as various applications of GANs, as well as we'll talk about controllable generation using GANs, VAEs, etc. This particular survey paper talks about four types of deepfakes. One is entire face synthesis. The second one is identity swap. The third one is attribute manipulation; this can also be achieved by controllable generation using GANs or VAEs. As well, this paper also talks about expression swap. Let's see each of these cases in a little more detail.

So let's first talk about entire face synthesis. As you can understand here, given random noise as an input to a neural network, we are able to achieve face images which are very close to real images. But these images are fake; this person does not exist. So to do this, what you need: you need a GAN or VAE. Sorry, I did not mention that here, but we can also do the same thing with a VAE. You need a bunch of real images, which is really easy to get. You can generate any kind of faces, even with controllable attributes.

And of course, you need very good compute power. Now, given these two images, can you tell who is real? Think of this as a game. I hope you made a hunch, but this person does not exist. This person is created using something like StyleGAN, which you'll see in upcoming videos. Visit the site This Person Does Not Exist to see more cool pictures like this. The second kind of fake would be attribute manipulation. You take a real person image and you feed in some noise, which is controllable, for simplicity

let's assume that as of now, and you can generate a fake image with this fake attribute on the image. You can see the change here, as well as you can put some attributes here. Let's see some more examples of controllable generation by GANs. I have kept the paper link here; we'll study this paper in more detail in upcoming videos. But as you can see, these two are original real images, and we're able to control hue, eyeglasses, gender, age, et cetera, in a fine-grained manner.

So given the input image with eyeglasses as a controllable parameter, you can just put glasses on the real image, but this image is fake. One more cool application of these generative networks is identity swap. This application can be used for both good and bad. Doing this without the consent of the person is a crime. But imagine you want to see a movie where the original actor is someone else. What if you want to see how Radcliffe would look in that movie, in a face-off manner?

Although primarily it is seen as a bad application of deepfakes, there are other possible good applications, as I mentioned one of them. So what happens in identity swap is the target face is getting implanted on top of the source image to create a fake image. Similar to identity swap, we can also do expression swap. So you have a source image and you have a target image, and the target expression gets added to the source image.

Before we end this section, please have a look into some deepfake videos, as well as the Obama video, which is very popular in this space, made by BuzzFeed. With this fun video, we'll be jumping to generative neural networks in the next video. Thank you.

57 - Generative Vs Discriminative AI With VAE Example will be separate course English
=====================================================================================

![360.png](./images/360.png)
![361.png](./images/361.png)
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

Before we deep dive into generative networks, let's have a quick understanding of the difference between generative AI and discriminative AI. So here I am taking a subtask from computer vision, which is object detection, which requires you to perform two things: one is object classification, as well as object localization. So given an input image, in this task you need to identify all the objects and the bounding boxes, as well as the class of the bounding box, like this particular green bounding box is a car.

So to train this kind of network, you are given a bunch of X and Y pairs, where X is nothing but a bunch of images and Y is the annotation of all those images. So in a sense, using this dataset, let's say you're trying to train a neural network, and the parameters of the neural network are governed by two vectors, W and B, for simplicity. So in a conventional probabilistic sense, what are you trying to do? Make your neural network learn a conditional probability distribution,

which says, given the input image x, how well it can predict the class of the object, as well as the bounding box of that particular object. Let's talk about one more task, which is object segmentation. As in the object detection task, here in object segmentation you're given the fine-grained, even semantic-level segmentation of each of the objects. So given the input image, you have to do the bounding box prediction of each of these objects, as well as the semantic segmentation of all those objects along with their classes. Like, this is a person bounding box,

this is person segmentation, and this is a cycle segmentation. So here also, from a conditional probabilistic sense, you're trying to do the same thing as we have seen in the object detection task. Now let's talk about face synthesis. This is a task of a generative neural network. So you have a neural network which is trained using, say, a GAN or VAE. The task of this neural network is to generate realistic face images. Now you might be thinking, what is the input to this? The input of this neural network can simply be a vector, or a noise sample from any normal distribution with certain mean and variance, as well as you can also input to this neural network

what kind of person you want to generate, maybe a female person with eyeglasses with a smiling face. So in a conditional probabilistic sense again, in this kind of neural network generative task, you are basically trying to make your neural network learn a distribution, which is P of X given certain class. In case you don't have any class, you're trying to make your neural network learn a probability distribution of X, which is nothing but how well your face images match actual face images in this sense.

Let's quickly think about VAE. So this is a typical architecture for a variational autoencoder, taken from Wikipedia. To train a variational autoencoder, let's say you are doing face synthesis purposes. You need a bunch of real faces, which is this X. So you pass it through the encoder network, which is typically a CNN like we have seen, a ResNet, where you pass in an image and it returns you a 128 dimensional vector, or latent space. Let's assume for this particular X, this is the vector Z that comes out of this encoder.

And then this particular Z goes through the decoder network, which tries to reconstruct this input image X, which is mentioned as X prime. Then you train this with a certain loss, et cetera. We'll talk about this VAE as well as see the code of VAE in much more detail in upcoming videos. Now, let's assume you have trained this VAE with perfection. Then you can forget about this encoder. We'll only be using this decoder network. And let's say we sample a random vector from a standard normal distribution and pass it to this decoder network, and through this decoder network, it will generate a real face image.

So in a way, this particular decoder network has learned a way to generate these X's, or the probability distribution of X's, in a fine manner. Let's look into some of the early results of VAE from this paper, Auto-Encoding Variational Bayes. These are some of the black and white face images learned by this very basic VAE as early as 2013. Also, these are some of the handwritten digits data generated by the VAE, and if you see here, it mentions the latent space dimension.

They go up to a twenty latent space dimension, and with that, they compare the results of the generated handwritten digits. If you compare the results with the release of VAE in 2013, it is quite amazing. Let's deep dive into VAE in the next video. Thank you.
