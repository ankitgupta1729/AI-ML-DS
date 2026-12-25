## 1 - Introduction

1. Agentic AI Introduction
==========================

![1.png](./images/1.png)
![2.png](./images/2.png)
![3.png](./images/3.png)
![4.png](./images/4.png)

Let's talk about what AI agents actually are, how are they different from automations, and when would you actually use them? The simplest way to think about an AI agent is that it's like a smart minion. You give this minion a goal, maybe some memory, and a few tools, and it's going to go off and do the work for you. Now, unlike a chatbot where you send a text and it replies with a text, an AI agent can think, decide, and act. And the thinking part and the deciding part on its own is where it differentiates from other things.

AI agent can hold context, follow up, call APIs, and adapt based on what it's seeing, all without hard coding every single step. Now, how is it different from traditional automation? Because if you think of something like Zapier, where you can automate a bunch of your tasks, or even like Cron jobs, where you could automate and get a script to run at a specific time period. The main difference is that automations are rule-based. When this happens, do that.

They're great for repetitive, predictable flows. But AI agents are different. They shine when the task is more open-ended, messy, or decision-heavy. For example, in our case, the code review. Whenever we want to review code and point out subtle bugs, give more personalized advice or feedback, then in that case, you would use AI agents. Or even adapting how they help based on who's asking, you would use AI agents for that. Automations won't be able to do this type of work.

The other question you may have is, well, if you just go to ChatGPT.com, you can just ask ChatGPT. And ChatGPT also feels like quite open-ended and it's going to do the same thing. Well, like I said, because AI agents build on top of context, memory, it will call APIs and so on. It has access to a bunch of different tools. And you can sort of think of that if this is an AI agent, then we're going to give it context. We're going to give it memory. We're going to give it access to APIs, but also we can give it access to a bunch of tools that it can use to, let's say, search the web and so on as well.

So all of this makes AI agent special. So here's my question for you. Now that you know the difference between what automations are versus agents, where would you use AI agents and so on. What kind of agent would you like to build?

## 2 - Architecture of Agentic AI

2. Getting Started with Agentic AI
==================================

![5.png](./images/5.png)
![6.png](./images/6.png)
![7.png](./images/7.png)
![8.png](./images/8.png)
![9.png](./images/9.png)
![10.png](./images/10.png)
![11.png](./images/11.png)
![12.png](./images/12.png)

It could be something very simple or something ambitious. I would love to hear what you would create. Now for example, the Convex is the open source reactive database for application developers. It is fully open source. So it's really freaking awesome. And it is a reactive database, which means that whenever you update a row, remove a row, add a row and so on in the Convex database, it is automatically going to remove that from your front end because of the provider that it comes with.

It's fully type safe. And these are a few reasons I also think Convex is really useful for us, especially when we're building AI agents. It's fully type safe. So whenever you update a type and update a row type or anything like that in your database, then your UI is automatically going to have updated types. So you're never going to be in a spot where your backend is not synced with your front end, which is really cool. And like I mentioned, it's fully open source.

And lastly, and more importantly, it is really ideal for AI. AI agents because of a bunch of different packages and components that it provides us. For example, Convex provides us agents as well as workflows that we'll take a look at, that makes it really seamless for us to use and build AI and AI agents. So let's bootstrap our application. First of all, let's just head over to the documentation for Convex and they have a bunch of quick start guides for a bunch of different front end tooling that you like.

We're going to go with next.js because that's the framework we are going to use to build our application.

3. Architecture of Agentic AI
=============================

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

It has a loading state. It has a handle review handler and it's setting loading to true forever. And then if it's loading, we're showing a loader. Otherwise, we're showing the text review file. And this is a function we need to use to invoke our AI functionality. But let's take a look at the agent architecture now. So let's take a look at the agent workflow and then build it piece by piece. First step, the client, which is our user, is going to press the review file button, which will then create a new code review thread.

This is a trigger to call our Convex action called as create thread. Now, remember I said that Convex has three types of functions, query, mutations, and actions. This is going to be an action that we are going to use. And an action means that whenever you want to make a call to a third party API, third party code, then you would use an action. Then this specific Convex agent is going to send the code review prompt that say, Hey, here's some code, please review it to the OpenAI model called as text embedding.

The OpenAI model is going to use its memory or semantic search, whatever we have asked it to do. We'll use the text embedding model. And then it will use, this will enable and help the agent to understand the meaning across messages. And then that specific model is going to respond with feedback, suggestions, best practices, and any sort of bug alerts that it has found. Convex bundles this into a structured result and returns it. The Convex agent then returns the feedback to the client and the user then sees the code review results in the UI.

And all of this is automatically handled. The backend part of it is automatically just handled by Convex. And we'll take a look at how. So first, let's just go ahead and create a thread and create some sort of a way for us to interact with the model. So we are going to use the AI agent with Convex, which is a really powerful platform that you're going to take a look at to build an AI agent. For example, the AI agent has two core components. It has an agent component and a workflow component.

In this case, each one has its own purpose. A Convex agent is a structured way or you can think of it like a wrapper that is going to turn OpenAI into a stateful memory capable agent that you can call anywhere you like, more likely inside of your buttons. For example, it allows you to maintain memory across conversations, which is why we are going to invoke the create thread function. It will automatically store and retrieve message history and so on.

And Convex is going to do all of that because it gives us this package to us and maintains all of that. On the other hand, workflow is useful to build these long running multi-step background logic. So whenever you want to run multiple AI steps in sequence, you would want to do that. So you can think of it like an async task manager for your agent's brain. You want to run logic over time with retries and so on, then you want to use workflow. In our case, we are going to need agent because we when we click a button is when we want things to happen versus an async task manager that runs for in your age in our agent's brain.

So if we take a look at the documentation, so let's create our AI agent. Now, now let's just click on AI agent and this is a package called @convex-dev/agent that will allow you to automatically store the chat history. Convex is going to manage all of that. You can think of this as an AI agent framework built on top of Convex. So it's going to do all the data manipulation for us. For example, it's going to remember the history, search for messages, generate all the steps necessary, and we're going to walk through this step by step.

But if we scroll down, we need to install the package. We go back here, stop the server and paste it. Let's just install that. Then we need to create a new file inside of the Convex folder called convex.config.ts file. Let's copy this. This is where we are going to define an agent. For example, the config for agent. So let's create a convex.config.ts file and paste that. Now that we have defined this, let's go ahead and configure our agent. So as you can see, we can define an agent.

We can pass in whatever context we want. We can pass in the storage options here and start the thread, continue the thread and expose the agent as a convex action. That's exactly what we are going to do. So let's go ahead and configure our agent. So first, let's just copy all of this. Go back here, go to the agent file and paste it. Now we definitely need the @ai-sdk/openai. For example, if you don't have that already, go back to the terminal and npm install it.

So we can say npm install @ai-sdk/openai. After we do, we just need to define an agent and then declare it. And there's a bunch of options here. So again, I'm going to walk you through it step by step. Now over here, let's just create a support agent. And then let's call this new agent. And this is where we are going to basically say components.agent. And this comes directly from Convex because this is the components architecture we talked about. We are going to use gpt-4o-mini.

This is a much way cheaper model compared to a lot of other ones. And this is the embedding that we are going to use. And this is literally the steps that we essentially are following based on this diagram. So now instead of saying you are a helpful assistant, we need to give it a prompt saying that you are a code review assistant. You are acting as a senior software engineer. So copy this prompt from the cheat sheet. And this will give you a really good starting point for a prompt to give constructive feedback and for how your code review agent can give you feedback.

## 3 - Agentic AI Components

4. Components in Agentic AI
===========================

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

We have created our first Next.js application together. Before we dive deeper into the build, let's take a moment to really understand how Next.js works under the hood. Because once you get the architecture, such as routing, rendering, caching, everything else you build just flows more naturally. This foundation is what separates a project that works from one that's truly production ready. So to start off, let's take a look at the routers in Next.js. Next.js has two routers.

The Pages router and the app router. In this specific crash course, we are going to focus on the app router. And here's why. Because app router is the recommended router by the Next.js team. It has all the latest capabilities such as the server components, client components, partial pre-rendering, and so on. While Pages router is being supported by many companies still, app router is the best way to stay up to date with Next.js. In the app router, every folder in the app directory becomes a route.

It uses a file-based routing system. Each folder contains a page.tsx which renders the UI for that route. And different files mean different things. For example, page.tsx. This will render the UI for that route. For example, if you go to localhost:3000, it in fact points to page.tsx. And that's because it's in the root of the app directory. Similarly, if we go to about and add a page.tsx inside there, so that means there's a new folder called about. And inside that, there is a page.tsx.

And you could easily just navigate to localhost:3000/about. And that is going to render the UI for that specific route. The file system files equals routes. We don't need any configs. No imports. It's just going to work provided we follow the naming convention. The next file is the layout file. Now, for example, layout is what wraps your entire application. This specific route layout has the HTML and body elements, and all the children inside of this means all the routes, such as the about page or the root page that we talked about and so on.

This specific layout will wrap your entire application. But layouts are more than just a wrapper. If you want to add a component that needs to be visible in every page inside the application, then you can add them in a layout. For example, let's say this is a web page. And if you want a header as well as a footer to show up in every single page inside of your website, then you could just simply add header and footer component inside the root layout. And it will automatically be visible throughout your application.

Now, Next.js also gives you smooth app-like transitions with the link component. So let's say you want to go from this card to another page. And instead of using the browser anchor tags, you could simply use the Next.js link component here. Whenever you hover over that link, Next.js actually prefetches the target route. So when you click on it, the page will load instantly right here. That's why the navigation inside of Next.js feels very native is because it's doing the heavy lifting.

Now I'm going to use cursor, which is a AI code editor, but feel free to use whatever code editor you may like. One of the most popular ones are VS Code or WebStorm or whatever you like. Now I've opened up the project inside of cursor. Let's close this AI pane because we won't need it. And now you can see these are all the files and folders that Next.js has bootstrapped for us. We are going to use the Next.js app router because when you pick the default settings for bootstrapping your Next.js application, you are saying yes to the app router.

Let's go over these files one by one. First off, if you go to the page.tsx, this is the default file in your application. Next.js uses file-based routing system. So you simply create a new file whenever you want to route to it. In this case, whenever you want to expose a route publicly and you want to tell the Next.js app router that, hey, I want you to expose this specific page, then you can simply create a page.tsx file. Now you can see this is the default page.

So let's just go ahead and remove all of this. And now let's say div and h1 and let's just say hello world or let's just say hello Next.js. Let's remove this unused import because we don't need it. And now if we go back to the application, you're going to see hello Next.js right here. Now this is the default page. This is the index page. But if you go to the layout file, this is a root layout file for a reason because it has the HTML and body elements. This wraps your entire application.

Anything that you add here will be shown in the entire application. So for example, if I say I want to add a header but let's say I Build This is going to be here and as well as a footer that I Build This Inc. As we do that, you can see we have I Build This as a header, but also I Build This as a footer. Now, if I go slash a route that does not exist yet, you will see that I Build This as the header and if you scroll down, I Build This Inc. is the footer because all the routes now will have a header and a footer simply because we added in layout.

As the

5. Search Engine Optimization in Agentic AI
===========================================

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

SEO, that is Search Engine Optimization is extremely important. It is the language that we use to tell the browsers what our website is all about. Just like you and I study English, we need to use a language using the OpenGraph protocol to tell the website exactly what the website is all about. And that is simply adding specific tags and using pure HTML. Now, every route defines its own metadata, for SEO, specific tags, for social sharing, and so on. Simply just add title and description, which will automatically change the title and description inside of your page.

The layout file also exposes this metadata tag. This allows you to extend the browser metadata head element and add more information to it simply by changing this. For example, I'm going to say I Build This is the title and the description is a platform for building and sharing your own projects with the world for now. So now, as I do that, go back to home and open up our browser developer tools. And let's take a look at the head element and you're going to see if we take a look at the title, it has now changed to I Build This as well as you could also take a look at this title here.

The description with the metadata name description has also been updated. You could also update the favicon as we like as well because this is the favicon that it points to. But inside of layout or any of the pages, we could simply expose this specific const metadata and it's just simply going to work for us. And then we'll be able to update the SEO tags as we like. And we'll talk about SEO a bit later. Next.js layout file also allows us to set up fonts.

So this way we could change whatever fonts we like. And it also has this package called next/font. And it has a /google path, which allows us to import any Google fonts as well. For instance, if I want the font, let's say Inter, then I could just import that, remove all of this. And now I could just say I want Inter with subsets latin. And right now we have two options with the font. We could just say variable is going to be font Inter. And here we can say inter.variable.

Or if we want the font to be applied to the entire application, then you could remove this variable altogether. And now simply add inter.className. And now the same font will be applicable to the entire application. So for instance, if I go back here, let's inspect element. You're going to now see Inter as the font now versus the other font. Next we have the globals.css file. This is where Tailwind is in fact set up. Now we have these different attributes.

So there's the theme attribute, these media elements. So we could pass in the necessary colors and so on, as well as a body tag here. Globals.css is your global file for CSS configuration. We're going to always revisit this file whenever we want to update any styling. We already talked about favicon. This is the favicon that's currently being used. But we could update it to whatever favicon we like by simply dragging and dropping a new favicon in this folder.

Next is the public folder. This allows us to expose any public assets that we like. For example, whenever we have any images or specific files that are okay to be accessed publicly, we can simply drag and drop them here. Then we have the gitignore file, which tells git to ignore all these files and not to check them in. We have eslint.config file, where you could simply add more information for how you want your project to be set up and leave it as is. We have the next.config file and next.config file is a TypeScript file, which means if you click on it, you can already see all the different options you could pass in in your next.config file.

next.config file is your nextjs configuration file. So anytime you want to tell nextjs to perform a specific way, you could simply come to next.config file and see the different options that are available. And we will be coming here for a few things, such as updating URLs for images to tell nextjs that hey, it's okay to use a specific URL and so on. So at this point, we have the React compiler as true, because remember, we said yes to React compiler. So now over here, if we go ahead and look for React compiler, then you can already see the documentation here for it, and you could read more information there as well.

Then we have the package.json file and these are the different scripts in the package.json file, which allows us to run a development server with npm run dev, run a build server with npm run build, start the already built files inside of the build with npm run start, and to link our project with npm run lint. We have the postcss.config file that Tailwind uses to basically convert Tailwind code into CSS code, and it needs a specific package to convert that.

You have the readme file, which includes all the information about how this specific project should be set up as soon as you onboard other developers, as well as the tsconfig.json file, which tells how we should be able to configure TypeScript in our project. Now, these are all the different files and folders inside of nextjs. Thank you.

6. Server Components in Agentic AI
==================================

![95.png](./images/95.png)
![96.png](./images/96.png)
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


So now the real magic begins. Server and client components. By default, every single file inside of Next.js is a server component. So if we take a look at this diagram, this entire page is a server component. But what about this Add to Cart button? This definitely requires the browser as the user is going to interact with it and there needs to be some sort of JavaScript that needs to run. But in that case, we can mark that specific button as a client component.

So by default, everything in Next.js is a server component that's rendered on the server and then it's going to be streamed to the browser. And client components are only for interactive pieces, things like forms, modals, animation, these buttons that need specific interactivity and so on. So let's take a look at when things need to be rendered on the server, can be server components versus what things need to be client components. By default, in Next.js, all components are server components.

They don't re-render. That means whenever you want re-rendering, if you want specific data to change dynamically, then you definitely need to opt into client components. Server components are not included in the browser bundle, which means that you could store your API keys in server components because they won't get exposed to the browser. Server components has something called as the React server component stream, which is a special stream that may look like JSON, but it's a special stream that React uses to basically figure out what needs to be server components rendered on the server versus what needs to be in the client side.

And you cannot pass a function as a prop inside of a server component. You cannot also use any browser APIs as well. Whenever you use server components, because think about it, server components are getting rendered on the server, so they don't have access to the browser, which is why no browser APIs. In order for you to use the client component, you need to use the directive, use client. Client components can re-render, which is amazing for interactive applications, but you want different interactive pieces, things like modals, forms, animations, and so on.

Client components definitely get included in the browser bundle, which is why any expensive library that you are using needs to be extracted out as a server component. And don't worry, you will learn all of that in this specific course. Any type of lifecycle hooks such as useEffect, useState, all of those need the client that is the browser because they are part of the re-rendering cycle inside of React, which is why they need to be client components.

You cannot have server component as a child of a client component, which we'll take a look at a bit later, but that is also one of the limitations. So you have to always make sure that client components are the leaf node inside of the tree and browser APIs are allowed inside of client components. So whenever you need to access the window object, perform anything that needs the browser, you could use a client component. So these are a few differences.

Now, obviously, we're going to go through all of this in depth inside the course, but this is what you need to know about server and client components. Now, let's talk about data fetching. Next.js has extended the browser fetch API. Next.js has three different types of data fetching. static site generation, incremental static regeneration, and server side rendering. With static site generation, you could essentially cache your entire data by using a property called cache: 'force-cache'.

With incremental static generation, you could add this property, next: { revalidate }, and the time. So you could say how long you want this data to be cached. So that means any time a user makes a request, the first time the user is going to see the stored data, but the next time is going to see the fresh data. Then we have server side rendering, wherein you don't need any caching. It's going to fetch every single time. And this is for the specific fetch API request.

So all of this gives us a flexible rendering spectrum. Static means you can pre-build and cache forever. Dynamic means you could re-render per request. Revalidated means it can be re-built periodically. Streaming means you get progressively streamed chunks. So the client components that get shown to the browser are progressively streamed in. Now we talked about how Next.js uses special file names such as page.tsx whenever we want to expose a public route.

The fact that page.tsx is inside the app folder makes this specific page the default page. However, if we go ahead and add a new folder and let's just call this folder products. And let's add another file called as page.tsx. This means we would be able to route to this specific route. And whatever we add in here will automatically get exposed. The fact that we have called this page.tsx. So now we can just say products and if we head back we can say localhost 3001 slash products.

And this time you can see products text has already appeared here. But also notice that I Build This header with I Build This Inc. footer also there. Because we have added header and footer in layout. Alrighty, so that's how named routes work inside of Next.js. But if you want to create dynamic routes, for example, instead of products, if you want to say, hey, I want a dynamic product ID, you would use something called as a box bracket and create a ID here.

And inside that again, we can create a page.tsx file. And again, we can expose that and now it becomes h1 product. Now, if you want to access this specific ID, then you could just simply add params, params with ID. However, params is in fact a promise. So, in order to access it, we need to await the params. And now, in order to access it, we need to await the params. And this means we need to turn this specific page into a async function. And now, we could simply just say product ID.

Let's take a look. This time, if I say /product /1, you're going to see product 1 or product 2 and so on. If I say product Anki, then you're going to see product Anki there. Because now, it becomes a dynamic route because of the fact that we have used these box brackets with ID inside of it. Now, there's a lot more to routing that we will cover throughout this Next.js crash course. But these are just the basics that we would need to learn a bit more about routing inside of Next.js.

But Next.js has another way that you could simply interact with your data and cache it. And which is what Next.js 16 introduced, called as the cache components and partial pre-rendering. First, let's talk about the cache components. If you add the specific property, cache components as true inside of next.config file, you could essentially cache any of your components at different levels. Either at the base level, component level or at a function level.

These let you wrap your entire sections of your UI in a persistent cache boundary. For example, you can cache it as a file level by adding use cache or at a component level or at a function level right here. Depending on this directive, use cache, you could cache anything you like inside of Next.js. And partial pre-rendering is huge because cache components, the minute you enable them, you also get partial pre-rendering by default. And this is huge because it allows Next.js to pre-render the static content and when the dynamic content is ready to be streamed in, it is automatically going to show that to you.

For example, the static content showing up and when the dynamic content is ready here, it's going to show up as well. This is huge because it allows Next.js to pre-render most of the page statically as you can see over here, but then keeping small parts dynamic like user specific data, user analytics, counters and so on. You can think of it as the perfect middle ground between static site generation and server side rendering. The app is going to load fast, but still feel alive.

And we'll be using this later for things like real time updates, which we'll take a look at later for a counter inside of Next.js. Anytime you want to cache the data, you could add the use cache directive. But anytime you want to mark the data to be partially pre-rendered, then you could wrap it inside a suspense boundary here. So in this specific example, we have cached the page, but we still have this dynamic component data, which we have wrapped around a suspense boundary.

## 4 - Create Applications with Agentic AI

7. Build the application with Agentic AI
========================================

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
![162.png](./images/162.png)

And now let's just extract this whole thing out and create a new component here and paste it. We need that wrapper div here so let's paste it. And also let's grab these imports here as well. There we go. Let's add the hero section here and import it. You're going to see we're still back to where we were. Now back to the hero section. This one is going to be a section semantically. So let's create a section here. And in terms of class name, we're going to have relative overflow-hidden bg-linear-to-b from-background via-background.

And this just adds the different color stops to Muted 20. And this just reduces the opacity. You can already see there's this nice little background here for the hero section. And now let's talk about the badge. Before we do, let's also create a wrapper div. And this specific wrapper div is already provided in the globals.css. So if you look for wrapper, you're going to see wrapper is already here. So you don't have to worry about it. So we can just wrap this entire thing around with the wrapper div.

This will give us the padding necessary as well. Now let's also add more padding to the top and to the bottom because it's looking too tight right now. So we can say flex flex-col items-center justify-center. Also, let's give it, whenever it's larger devices, let's give it a padding vertical of 24. Otherwise, py-12. And also align the text to be centered as well. Let's close this div here too. There we go. It's looking way better. Now let's talk about styling the badge.

Now we're going to have a lot of styling here. So we could extract this into a little tiny live badge function. And here we can say exactly this and use live badge here. Simply just extracting it out. There you go. And now this badge is not going to have any background. So we could just use variant outline here. And let's give it a class name because again, we want a bit more padding. So we can say px-4 py-2 mb-8 text-sm backdrop-blur-sm. And that's it.

You can already see it's looking so much better. Now let's add another span. And the span is going to be for this element right here, which lets you show this ping animation. And for that Tailwind does provide us with the utility that we will leverage. But first off, let's create the necessary circle for it. So here we can say you're going to have two things. We are going to have two spans here. One span would be a circle. And the other one will also be a circle.

So that we could give that animate ping effect. Both of them would be absolute position, inline-flex, h-full, w-full. And this is where we are going to see a rounded full. And bg, primary. And opacity is going to be 75. And if we go here, you can already see the ping animation. And the other one is going to be relative positioning, inline flex, rounded full as well, which gives it the round shape. And h2 is going to be h2 and w2. Height and width are going to be h2 and w2.

And again, bg, primary. There we go. And let's remove this. So since it doesn't have any element, we can just close it right away. Alrighty. And now, for this one specifically, for joining thousands of creators, this text, we could also give it a text muted foreground color. There we go. It's looking way better. Now our badge is ready to go. So now we could focus on h1. For h1, we can say text 5xl, small text, 6xl, large text, 7xl. So for different breakpoints, the text is going to be bigger and bigger.

Tracking is going to be tight, mb6. So you can already see the changes over here. And then it's going to have a max w5xl. So this way it does, it's not too big. It's not too wide. Then you're going to have another class name of text large, sm text xl. Text muted foreground, mb10, max w2xl. Leading is going to be relaxed. There we go. Next, let's style the buttons. Obviously, we need to give it some styling so that it's not so tight. Right next to each other.

So we can say on mobile, it's going to be column. But on desktop or bigger devices, it's going to be row. MB is going to be 16. And that's it. And let's wrap it up right here. You can already see it's looking so much better. And this specific button is not necessarily a button, right? To click on Explore Project, you are seeing that it's more so a link than it is a button. So what we could do is use the variant link. Use a property called asChild. This allows you to render a link inside a button.

So we can, but it still looks like a button. So you can say size is large. And class name is going to be textbase px8 and shadow is going to be large. There we go. And since we said it's going to be a child, we still need to render that child. So it's going to have a Link component from next/link. And wrap it up. Now obviously, it needs an href. That's what it's complaining about. Here we can say it's going to go to /submit. Similarly, let's copy this whole thing.

Explore Projects as well, which we can go to /explore. All righty. But the second button is not going to be exactly the same. So we could just use a different variant here. Now we don't need to use the variant outline. We could use the variant secondary. There we go. All right. So now you also see that there are these icons here, right? There's an icon here. So for that, we're going to use the Lucide React icons. So we could simply just use SparklesIcon and class name is size 5 or the icon.

Similarly, for Explore Projects as well, we don't need an icon here, but we need an icon after. So we can just say arrow right icon and class name is size 5. There we go. So you can already see it's looking so much better. Now we have the badge, we have the text, we have these elements too. But now you can already see that the font doesn't match to what we have. So we could head to layout and change the font. And the font that I really like is called Outfit with Next.js fonts.

You could just simply use Google fonts inside of Next.js by using the package next font/google and simply import the font. The font that you end up using is the only one that's going to be included. Here we could simply add Outfit and then wrap it with Outfit. This could be Outfit as well. Now let's use that directly. There we go. You can already see it's looking so much better simply by using a different font. And in order for us to use any font inside of Next.js, you could just simply do outfit.className.

And if you have multiple fonts that you want to use, then you could also expose a variable that you could simply use that variable in other places. So you could just say this specific text will have that one variable, where the other text has some other variable. So now that we are in layout, let's also update this. To be Share, Your Creations, Discover, New, Launches. And then in terms of description, it's simply we can just use this. Now you can already see that the title has automatically changed because we updated the metadata.

8. Git ignore Functions in Agentic AI
=====================================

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
![180.png](./images/180.png)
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

So now going back to our hero section, we already have a lot done, but we still need the stats here, which is the last part of our hero section. So let's create a simple component here called as StatsCard.tsx. This component will have all the information about the StatsCard because then we could have additional styling as hero section is already getting a lot longer. So let's create a StatsCard. Add that to the hero section. So right underneath here, we could just add the StatsCard.

There we go. Now, if you go back here, you're going to see the StatsCard here. Now for StatsCard, we're going to need three things, the icon, the text, and this other text. So we could just create a constant here called as StatsData, which is going to have three elements, an icon, which is going to be referencing the React icon, so we could say Rocket icon. Then it's going to have a value, which is going to be 2.5K plus, and it's also going to have a label, which is going to be Projects Shared.

Then we're going to have another element so that we could loop through through all of these later and render the StatsCard component. So here we are going to have User icon or User's icon and instead of 2.5K, it's going to be 10K plus, and this one is going to have Active Creators. Similarly, we are going to have another object here, which is going to be an eye icon. This one is going to be 50K plus, but this time it's going to be monthly visitors. Well, I really hope that all our projects are this successful.

Alright, so now let's just loop through it. So we can just loop through this item and map through it, give it a key, then spread the rest. Now, as we do here, we need to define that. So here we can say icon is going to be LucideIcon. So here it's going to be icon, value, and label. And then the type for this is going to be icon, which is going to be LucideIcon. Let's remove this. So we could import based on Lucide React. And the value is going to be string, label is going to be string as well.

And then we could simply render it. Now we're going to have div within a div and this div will have a flex, item center, justify, center, gap two. Again, we're rendering all of that over here. But since we're not rendering anything yet, we're not seeing any data. But this is where we'll render the icon from Lucide React. So we cannot declare a React element or a JSX element to be just a lowercase. So we could just give it an alias called as icon. This way, we could just simply use it.

And here we can say size 5, text primary, and that's it. Three icons I've entered. Now we need to give it a P tag, which is going to be text-3xl. Small is going to be text-4xl. Fonts, bold. And what we're going to render here is the value. There we go. So we have a div here. And now we're going to have another P tag, which is going to be label. There we go. And this P tag will have a styling of text SM, text muted foreground. There it is. You still need to give it some sort of a grid.

So we could say grid, grid cols 1, but small onwards, it's going to be grid cols 3, gap 8, small onwards. There we go. It's looking so much better now. But stats card also has this border, which only the second element has. So we could just introduce a has border equals true. This automatically gets passed since we are passing it in, but we just define it and make it optional. The fact that this is a boolean value has border will always be false. And over here in this div, we could use the cn function from shadcn/ui that allows us to merge a bunch of Tailwind styles.

This is how it's going to work. We can say space Y2 is going to be the default style, but we could also just pass in comma and any condition that we want. So we can see if it has border, then it's going to have a border X, which is border horizontal. And then this is going to be the color of it. That's it. That's all we need. And our hero section is ready to go. Now let's go ahead and build the featured section. Next, it's time to build our featured section.

So this specific section has a similar title to this one. It has the same design. Icon, text, some description. Icon, text, description. So you can already see we could extract it out into a common element, but it also uses these cards. If we go here and look for card, that's exactly what we need to render that specific card. So we don't have to build anything. Let's copy it and stop the server. Add the card and restart the server. That's it. Let's close all of this.

And now let's go to page. And here let's create a new component called as our featured products. And for now, let's just move this inside featured-products.tsx, create the component, import it and so on. Go back to the page. We have featured products rendered right there. Now when it comes to featured products, this is going to be a section and I have it. I have a class name here. py-20 bg-muted/20. For example, I guess we have to change the background color of this one, but we'll tweak that in a second.

And then we also need a wrapper div like we did in the other cases. So we have a wrapper div here. For the top section, which is going to be item center. This entire section here is going to be flex item center justified between MB8. And let's wrap that up entirely. Then we need to build the icon, the text, the description. So let's add that. Like I said, this is going to be a section header. So we could create a common folder here and move all the common components there.

Here we can say section header.tsx. This is going to have, keep it simple. Let's return it for now. And this is going to be a section header. And don't worry, we have not worked on the styling for that yet, but we will. So title is going to be featured today. And now in the section header, let's see. So first off, this is not going to be any of the flex elements, but we can just do the MB12. You're going to have a title for sure, but it's going to be an H2, not an H1.

You're going to have another div, which is going to be flex, item center, gap two, and MB3. Wrap that up around the title. On top of this, we're going to have a icon. Again, same idea like we did in the other case, the stats card. We are going to pass the icon here. So here you're going to say it's going to be an icon like the star icon. For example, you're also going to pass the description here as well, which is going to be top picks from our community this week.

So now let's render the icon, which is going to be size 6, text, primary. Wrap that up. Now icon is not necessarily created yet. So we just need to declare it. So here we can say icon is going to be icon like we did earlier. And this is going to be an import from Lucide React.
