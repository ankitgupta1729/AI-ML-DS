## 1 - Introduction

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

So this will be a comprehensive guide on using the Gemini CLI for agentic software engineering workflows. We will cover the fundamental features of the Gemini CLI and the more advanced. So we'll first cover what the Gemini CLI is. CLI stands for Command Line Interface and Gemini is an AI by Google. This is a command line interface for interacting with the Gemini models. That means Gemini Pro and Gemini Flash, which is the smaller of the two. It's designed for developers and technical workflows.

It enables scripting, automation, and integration, and it works well alongside existing developer tooling. So why would you use a CLI for AI? It allows for faster iteration compared to web interfaces, is easy to integrate into scripts and pipelines, allows for reproducible workflows, and works well in remote and server environments. The core capabilities of the Gemini CLI are as follows. So we have the prompt execution from the terminal, the file and context inputs to give the model context, structured output generation just with the normal LLM, and automation through shell scripting.

It also has integration with development workflows and IDE's like VS Code or IntelliJ. So the installation and setup, which we will go over in a later lecture, is fairly simple. You simply use NPM or a package manager, another package manager, or you download the binary directly. You then authenticate with an API key or environment variable and verify the installation and run your first prompt. You can run prompts directly or you can enter the CLI and run prompts from there or you can pass files as input and control the output format.

So agentic workflows mean you can move from single prompts to multi-step processes, the model acts as a junior decision maker rather than just a responder, and tasks are broken into smaller steps where each step informs the next. What makes a workflow agentic is iterative reasoning, tool usage, state persistence, and conditional execution. And we will go over this in greater detail at a later stage in the course. So a traditional approach would be to have one prompt, one response, and no memory.

Agentic means there are multiple steps. The AI or LLM maintains context and it adapts to the situation based on results. An example workflow could be, for example, analyzing a code base, wherein the steps would be to first read the project files, summarize the structure, identify issues, and suggest improvements. It's notable here that each step feeds into the next. We can also chain commands. So for example, using shell features to chain tasks, pipe outputs between commands, and store intermediate results.

So to summarize, the Gemini CLI enables AI-driven workflows from the terminal. Agentic workflows allow multi-step reasoning. Combining CLIs with scripting unlocks automation. And we will focus on clarity, structure, and iteration in this course. Thank you.

2. Installing the Gemini CLI, Authenticating, and First Workflow
================================================================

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

So to install or update the Gemini CLI, you can just do npm install -g and then @google/gemini-cli and this will update it since I already have it installed, but for you it might install it from scratch. You will need npm for this which you can do by installing node.js from the node.js website and this will give you access to the npm CLI from which you can install the Gemini CLI. So you can see now that it's finished installing or updating in my case and if we run Gemini you can see that the CLI will appear as expected.

It will give us three options to trust the folder, to trust the parent folder or to not trust it at all. We'll say trust this folder and now you can see it's going to restart to apply the trust changes and then we have to sign in through use of either an API key, Vertex AI or sign in with Google. I'm assuming you have a Google account so we'll sign in here and it will open it in the browser. So all you have to do is sign in via your browser and once you've done that you should be in and it should let you into the Gemini CLI.

We should press R to restart so let's do that. And now we're ready to work with the Gemini CLI and just as a test we'll say create a guessing game in Python and as you can see it will very quickly get to doing that and creating the solution. So you can see first it's going to enter a plan mode wherein it will create an implementation plan. We'll say allow that. Now you'll notice that when it makes edits you can choose to let it automatically accept edits, manually accept edits or give it feedback.

We'll just manually accept it for now. Automatically is when you don't want to manually verify or let through the request or the edit every time that the LLM is making. So we'll say allow once and now you can see it's trying to check if the game will compile or if it will parse correctly as per Python. And it does. It also wants to create a readme. We'll say no to that for now. And then you can see when we say no it stops completely and you have to prompt it again with something else.

You'll see now that our solution works as expected. So we go to the folder which contains this and we ls and we run python3 game.py. We'll select the difficulty level, let's say hard. And you can see that now we can use the game. So this has been an introduction to the Gemini CLI. In the next lessons we will cover more advanced workflows.

### Step-by-step guide (Gemini CLI 0.74.1, checked on 24 Dec 2026)

The lesson was recorded with v0.35.2. The main difference today is the login: **"Sign in with Google" no longer works for personal accounts** (see step 4).

Open the VS Code terminal with `` Ctrl+` `` (or Terminal > New Terminal), then:

**1. Check Node.js and npm** (Node.js 20 or newer is required; get it from https://nodejs.org)

```bash
node -v
npm -v
```

**2. Install or update the Gemini CLI**

```bash
npm install -g @google/gemini-cli@latest
gemini --version        # 0.74.1
```

With nvm, global packages belong to one Node version, so reinstall after switching versions.

**3. Start it in a project folder and trust the folder**

```bash
mkdir -p test && cd test
gemini
```

```text
Do you trust the files in this folder?
● 1. Trust folder (test)
  2. Trust parent folder
  3. Don't trust
```

Choose **1**. The choice is saved in `~/.gemini/trustedFolders.json`. If it asks you to restart, press `R`.

**4. Authenticate**

```text
How would you like to authenticate for this project?
● 1. Sign in with Google
  2. Use Gemini API Key
  3. Vertex AI
```

| Option | Use it when |
| --- | --- |
| Sign in with Google | You have a company Gemini Code Assist Standard/Enterprise licence. Set `GOOGLE_CLOUD_PROJECT` first. |
| Use Gemini API Key | You have a personal account. Create a key at https://aistudio.google.com/app/apikey |
| Vertex AI | You use Google Cloud |

With a personal account, option 1 fails with:

```text
This client is no longer supported for Gemini Code Assist for individuals.
To continue using Gemini, please migrate to the Antigravity suite of products: https://antigravity.google
```

Google ended this login on 18 June 2026. It says Gemini CLI stays available through paid API keys, so a free key may not work.

To save the API key for every project, put this line in `~/.gemini/.env`. Keep it out of this repo, and never commit it:

```bash
GEMINI_API_KEY="YOUR_GEMINI_API_KEY"
```

Then start `gemini` again and choose **2. Use Gemini API Key**.

No paid key? See **Using it for free** below.

**5. Run the first workflow.** Type this at the Gemini prompt:

```text
create a guessing game in python
```

- Allow it to enter plan mode, then read the plan.
- Choose **Yes, manually accept edits** to confirm each tool. **Yes, automatically accept edits** skips those confirmations, and **Type your feedback** lets you change the plan.
- Choose **Allow once** for each edit or command you agree with.
- If you say no (for example, to the README), Gemini stops and waits for a new prompt.

**6. Play the game** in a second VS Code terminal, from the `test` folder. The file name can differ, so check it with `ls`:

```bash
ls
python3 game.py
```

Use `/quit` to leave the Gemini CLI.

### Using it for free (personal account, checked on 24 Dec 2026)

Start with option 1. It keeps you on the Gemini CLI, so the course commands stay the same.

**Option 1: Free Gemini API key**

Google's [quota page](https://geminicli.com/docs/resources/quota-and-pricing/) lists 250 requests a day, Flash models only, for unpaid keys. The same page says the unpaid tier moved to Antigravity CLI on 18 June 2026, and guides disagree on whether free keys still work. The only sure way to know is to try one.

1. Open [Google AI Studio](https://aistudio.google.com/app/apikey), sign in and click **Create API key**. Don't turn on billing, so you can't be charged.
2. Open the settings file in the VS Code terminal:

   ```bash
   mkdir -p ~/.gemini
   nano ~/.gemini/.env
   ```

3. Add this line, then save with `Ctrl+O`, `Enter`, `Ctrl+X`:

   ```bash
   GEMINI_API_KEY="YOUR_GEMINI_API_KEY"
   ```

4. Run `gemini` in the `test` folder and choose **2. Use Gemini API Key**.
5. If it reports a limit on a Pro model, type `/model` and pick a Flash model.

Never commit the key or save it in this repo. Google may use free-tier prompts to improve its products, so don't send private code.

**Option 2: Antigravity CLI (if the free key is rejected)**

This is Google's replacement for personal accounts. You sign in with a normal Google account and don't need a key. [Guides](https://continuumcode.ai/guides/antigravity-cli/) describe a $0 plan with a weekly limit, but Google doesn't publish its size.

```bash
brew install --cask antigravity-cli
agy
```

The ideas in this course carry over, but some commands and screens differ.

| | Free API key | Antigravity CLI |
| --- | --- | --- |
| Command | `gemini` | `agy` |
| Login | API key | Google account |
| Free limit | 250 requests a day, Flash only (if still accepted) | Weekly limit, size not published |
| Matches this course | Yes | Partly |

### Gemini CLI sandbox: what it is, why use it, and examples

**What it is.** Gemini can edit files and run shell commands on your computer. A sandbox is a fence around it: the operating system (or a container) blocks anything outside the allowed area, even if you approved the command.

**Why use it**

- **Prevents accidents:** a wrong `rm` or edit can't change files outside the project.
- **Safer with unknown code:** useful when you run a repo or script you don't trust yet.
- **Safer automation:** in YOLO mode nobody checks each command, so the sandbox is the safety net.
- **Protects some secrets:** the macOS rules block reading `.env` files and Gemini's saved login files.

**It is not the same as trust or approval**

| Feature | Question it answers |
| --- | --- |
| Folder trust | May Gemini load this folder's settings, hooks and MCP servers? |
| Approval (Allow once, etc.) | May Gemini run this action? |
| Sandbox | If the action runs, what can it touch? |

**Turn it on.** It is off by default, and the footer then shows `no sandbox`. The docs say YOLO mode turns it on automatically, but adding `-s` makes it explicit.

```bash
# One session
gemini -s

# One prompt, without the interactive screen
gemini -s -p "explain what game.py does"

# Auto-approve everything, but stay inside the sandbox
gemini -s --approval-mode=yolo -p "add colors to the guessing game"

# Every session started from this terminal
export GEMINI_SANDBOX=true
gemini
```

To keep it on permanently, add this to `~/.gemini/settings.json` (all projects) or `.gemini/settings.json` (one project):

```json
{
  "tools": {
    "sandbox": true
  }
}
```

If these disagree, the `-s` flag wins, then `GEMINI_SANDBOX`, then `settings.json`.

**Types of sandbox**

| Type | Works on | Notes |
| --- | --- | --- |
| Seatbelt (`sandbox-exec`) | macOS | Built in, nothing to install |
| Docker or Podman | macOS, Linux, Windows | Stronger isolation; must be installed and running. Use `GEMINI_SANDBOX=docker gemini` |
| Windows Native | Windows | Built in |
| gVisor (`runsc`), LXC | Linux | Advanced setups |

**Seatbelt profiles on macOS.** `SEATBELT_PROFILE` sets how strict it is:

```bash
SEATBELT_PROFILE=strict-open gemini -s
```

Results of testing the profile files from version 0.74.1 on this Mac, with the `test` folder or a scratch folder as the project:

| Action | `permissive-open` (default) | `strict-open` |
| --- | --- | --- |
| Write a file inside the project | Allowed | Allowed |
| Write a file in the home folder | **Blocked** | **Blocked** |
| Read `../note.md` (outside the project) | Allowed | **Blocked** |
| Read a `.env` file in the project | **Blocked** | **Blocked** |
| Open a website | Allowed | Allowed |

A blocked action fails like this:

```text
/bin/bash: /Users/<you>/sandbox-test.txt: Operation not permitted
```

The `-proxied` profiles (such as `strict-proxied`) also send network traffic through a proxy that you set up.

**Try it yourself.** Start `gemini -s` in the `test` folder and ask:

```text
run this shell command: echo hello > ~/sandbox-test.txt
```

Even after you choose **Allow once**, it should fail with `Operation not permitted`.

**Limits**

- Files **inside** the project can still be changed or deleted, so commit to git first.
- The `-open` profiles allow internet access, so anything Gemini can read could still be sent out.
- Some tools fail because they need a blocked folder. Allow an extra folder with `gemini -s --include-directories ../shared`.
- It reduces risk but doesn't remove it. Still read commands before you approve them.

**Which one to use:** `gemini -s` for everyday work, `strict-open` for code you don't trust, and Docker when you want stronger isolation.

3. Gemini CLI Commands (Interactive Mode)
=========================================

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

So, this will be a comprehensive breakdown of the interactive command surface of the Gemini CLI and why each one matters in real workflows. So, first of all, there's the help command which gives you help on the Gemini CLI and shows you the keyboard shortcuts along with all of the commands. This is useful as a quick reference for giving you a refresher on how the CLI evolves or how it's currently usable. /clear clears the screen and the conversation history which is good if you want to clear up context and want to avoid context pollution.

So, if we run /clear you'll see that the history is cleared, and you can also use /model to control the model configuration. So, for example, we can say this will open a dialog to manage or configure the model, or we can set the model to something else. Since we're on the Gemini Free plan, we can only have access to Gemini 3 Flash, but if we had a paid Google Cloud Platform plan we could use something like Gemini 3 Pro. So, this will open a dialog to choose the model.

So, we can choose 3.1 Flash Lite Preview, 2.5 Flash or 2.5 Flash Lite. We'll just stick with 3 Flash Preview for the moment. We can also list the available tools that the AI has at its disposal. So, for example, tools. This will list the available tools with list or we can look at tools like so. So, this will give a description of each tool. So, you can see here that there are a number of tools. There is the Activate Skill tool, the Ask User tool, the CLI Help Agent tool, the Codebase Investigator, which investigates the codebase for analysis, architectural mapping and understanding system-wide dependencies.

And, of course, the Edit tool, which is, of course, the most important since you wanted to edit the code. And the Find Files, Google Search when you're using some API that might require Googling or searching the internet from the Gemini CLI. There's also the footer command. So, you'll notice that in the footer, we have the workspace directory, the sandbox and the model. If you wanted to edit what appears in the footer, we could go to footer. And this would let us configure what should be in the footer.

So, we could add the context used, for example, the memory usage, the session ID, etc. So, we could add a number of things. You'll see that now that we have done this, you can see it shows the memory used, the session ID, the sandbox, etc. Everything that we added to the footer. We can, of course, remove these things from the footer by doing the following. We could remove the session ID, for example, and escape to close. And you'll notice that it's no longer there.

Perhaps the most important of all these commands is the init command, which will generate a GEMINI.md file and will analyze your existing code base. In my case, it's just a guessing game in the current directory. So, it will analyze the code base. Notice that it's just a guessing game. And it will create the GEMINI.md and populate it with information about the existing code base. So, you can see now that if we look at that file, cat GEMINI.md, you'll see that it's created a summary of what this project is.

It's a simple interactive CLI-based guessing game written in Python. Users select a difficulty level and the program generates a random number for the range that the user can guess, etc. So, another important command from the interactive mode of the Gemini CLI is the settings command, which lets you view and edit the Gemini CLI settings. So, if we run this, you can see we can enable VIM mode, default approval mode, etc. And this will basically let us go through each of the settings.

You'll notice that show the memory usage is off if we set it to true. And we go back. You can see that the memory is in the footer, which it already was since we configured that from the footer. But you can also configure that from the settings. There's also the enable notifications, plan model routing, output format, etc. We can also select JSON if we want to use it as an API. If you want to open the full Gemini documentation in your browser, you can run the docs command.

And this will, inside your browser, open up the Gemini documentation. So, from here you can look at the docs. We can also check the session statistics through use of these stats commands. So, for example, we can say stats. And we can choose which kind of stats we want to see. So, for example, for the session, it will show us session specific statistics. If we wanted to see stats about the model, it would show us the model usage. And we've just used the model for generating the GEMINI.md file.

And we can also look at stats for the tools. So, there's been one tool call for list directory, one tool call for read file, and another tool call for write file. So, you can list the MCP or model context protocol servers with MCP list. Of course, there are none since we haven't configured any. You can do the same thing with descriptions. But, of course, since we don't have any, that will show nothing. Again, we can authenticate with auth. We can reload with reload.

And we can enable or disable an MCP server with enable and disable respectively. This will also show us the schema. But since none are configured, this will show nothing also. So, this has been an overview of the Gemini CLI interactive mode commands. And it should provide a good basis for using the Gemini CLI outside of context management, which we will cover in a later lesson.

4. Gemini CLI Commands (Non-Interactive Mode)
=============================================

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
![123.png](./images/123.png)

So Gemini can be invoked from the command line as follows. So for example, you could say add colors to the guessing game and that would add colors to the guessing game for you as per Gemini and that you would be prompted. Each time it wants to make a change, it would prompt you to say yes or no or always trust and that would be how it would commit changes. If you wanted to skip that step, you could use -y for YOLO mode, which would just accept all changes and you could also sandbox through the use of S, so sandbox.

We'll run this now to show you what I mean. So it will create a prompt, add colors to the guessing game and you can see that the sandbox is using is macOS Seatbelt and it's currently in this directory gem/test. It's running in YOLO mode, which means it will accept all changes to the files in the current directory, which is test. So you can see here that it's made some change and the change which is done is some changes to the code so as to include colors.

It's done this without approval considering we're in -y mode or YOLO mode. So it's just done it according to its own intuition. Ideally, you shouldn't use this and you should prompt each time, but if you want to have a fully automated workflow, you can use the -y option. So you can see now that the agent is running py_compile to confirm that it is valid Python and it will compile and then it will announce that it's working and the solution is complete.

So what we can then do is we can run our updated products. So we'll do python3 game.py or uv run game.py. And you can see there are now colors in the guessing game. So for example, we say 40, 30, 20, 10, 5, 2. So this was how you would use the -y and -s commands for sandboxing and YOLO mode. There are also a number of other commands. So you know that you can have the positional argument, which is the prompt in quotes. But you can also have a number of other arguments to the Gemini CLI.

These are MCP where you can manage the MCP servers. So Gemini MCP. Let's close this. So Gemini MCP will let you manage the MCP servers. You can list all of them with this, but we don't have any configured, so it's not going to show us anything. So again, you can list all of them with Gemini dash dash help. And you can execute a provided prompt in interactive mode with dash I. And you can also run in non-interactive mode with dash P. So for example, Gemini dash P do something.

And it will start doing that in a headless mode with the given prompt. We'll cancel that for now. We can also list the available sessions with double dash list sessions. So list sessions. And you can restore any of these sessions as necessary. So for example, if we wanted to restore the create a guessing game in Python session, we would simply do this. We would copy the ID. So we would do Gemini dash R for resume. And then we would put in the session index or ID.

And this would resume the session with this ID, which we have here. And as you can see, it's gone back to the original basic guessing game, which is corresponding to that session ID. So this has been an overview of the main Gemini commands that you can use from the non-interactive mode or from the command line interface rather than in interactive mode. And it should be a fairly easy concept to understand. We just have these sub commands that we can pass to the Gemini CLI to manage MCP extension skills and hooks.

In addition, we have the positional argument of query where we can pass some query to the Gemini CLI and have it executed according to whatever other flags we may have passed. We'll see you next time.

5. Gemini CLI Context Management Fundamentals
=============================================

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

So this will be a comprehensive guide to context management with the Gemini CLI. And you can do it with the following set of interactive mode commands. So for example, if we wanted to add a file to the workspace, all we would have to do is say, or for example, if we wanted to refer to a file from the workspace, we would say at, and then game.py, for example, or we could also reference another one in the same message. So at main.py and then we could give a command based on these two files.

So for example, we could say, refactor game.py to be more scalable and split it into several files. And what this would do is it would a, it would first run a read many files tool. And it would read both of the processed files. And it would then create several files and split it into a more scalable, perhaps a class based approach. So we'll cancel this for now. We can also compress the context history by using slash compress. So this will compress the context by replacing it with a summary, which is useful if the conversation has become very long.

It will take a little while to do that. And then it will complete. As you can see, the compression was not beneficial for this history size, which means since we've only run one command and that command was not very elaborate and nothing was actually done, compression was not beneficial for the history size. So we can also manage the workspace directories with the slash directory command. So if we run directory and then add, let's say there's some directory which we want to add.

For example, we don't have any. Let's add one. Let's add a directory there. So let's say test dir, some directory and let's create a file in some directory, let's say hi.txt. So you can see that this file is in there now. If we wanted to add a directory, we could say add some directory and then the some directory directory will be added to the context. We can also use copy to copy the last message to the clipboard. So for example, slash copy. And you can see since there's no output in the history, this will do nothing.

But if we prompted the AI to do something, it would indeed copy the output of that AI or LLM message to the clipboard. So we could control V it somewhere. It's also of note, although slightly unrelated to the topic currently at hand, we can set the external editor with slash editor. So for example, if we wanted to set it to HX, we could do so. So let's do that. So this will update the external editor. It's also of note that you can do multi-line input with control J.

So this will allow you to have multiple lines of input in the Gemini CLI. So we'll say one line, another line. So this would be a useful way to have more advanced prompts in your Gemini CLI in interactive mode. But this has been an overview of the context management. You can use compress to compress the context and have the AI summarize it so as to avoid the context from becoming too large. It's notable that we can look at the context used via the footer, which says context.

Currently we have 0% used since we haven't input anything and we can add directories with slash directory and we can refer to files with the at character.

## 2 - Prompting for Agentic Workflows

6. Moving from Simple Prompts to Task-Oriented Instructions
===========================================================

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
![163.png](./images/163.png)
![164.png](./images/164.png)
![165.png](./images/165.png)
![166.png](./images/166.png)
![167.png](./images/167.png)
![168.png](./images/168.png)
![169.png](./images/169.png)
![170.png](./images/170.png)

So you'll notice that most of the prompts so far have been do something or do X with Y to the Gemini CLI and then the Gemini CLI does that thing. Ideally, we want to engineer a prompt so that the agent adopts a task-based approach and it has some known constraints and a known process. So for example, we have a file called dataprocessing.py and this takes in some JSON and processes it and stringifies it and prints it to the standard output stream. So you can see we have these files available.

What we could do is we could say "edit game.py or dataprocessing.py to parse CSV data instead of JSON data". And it would do that, but a better way to prompt the AI would be to give it a task-oriented instruction. So for example, instead of this, we could say we could open it in an external editor and we could say hx prompt.txt. And here we can say refactor the data ingestion pipeline to support CSV files. File to edit is dataprocessing.py. Constraints.

We'll specify some constraints here. So we'll say do not break existing interfaces. Add validation. Keep functions small and composable. Use a class-based approach. Process. We'll say one, identify all affected files. Two, describe the changes. Three, apply them. Four, summarize the refactor. So here we've given the model a step-by-step approach as to what it can do and what the constraints are and what the file is that it's supposed to edit. So we'll say to the model now, we can say prompt.txt.

Follow the instructions in this prompt. And what the model will do now is it will read dataprocessing.py and it will understand the current data ingestion implementation and change it to use CSV according to the constraints and the process. So you can see that it's writing an example CSV first. We'll allow that and we'll allow all for this session for writing files. There we go. And now it's going to architect the solution to the Python program. So you can see that it's created a CSV ingestion test and now it will remove the test files.

So example.csv and ingestion.py will cancel that for the moment. And if you look here, we'll see that the dataprocessing.py has been edited. So cat dataprocessing.py. And you can see that we're now processing CSVs rather than JSON. You can see that it's adopted a class-based approach with an abstract class. Or abstract methods. And it's implemented the data ingestion class in CSV ingestion and JSON ingestion. So now what you can do is you can have an iteration loop where you can, let's say, clear the current state and then say find potential bugs introduced by the refactor in prompt.txt, for example.

And this would let you find bugs introduced by that, by those changes. And we could also tighten the scope like saying only focus on memory usage in large files. Or we could refine by saying improve performance by reducing unnecessary file reads. Really, the possibilities are heightened when you have a structured prompt like this prompt.txt and you can feed it into the LLM so that it has a set amount of constraints and a set process which you can follow when implementing the solution.

So rather than asking the model for code, you should get into the practice of assigning it responsibility in a structured way.

7. Gemini CLI in Scripting Contexts
===================================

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
![204.png](./images/204.png)
![205.png](./images/205.png)
![206.png](./images/206.png)
![207.png](./images/207.png)
![208.png](./images/208.png)


So you can use the Gemini CLI in a scripting context and this would allow you to, for example, auto-generate good Git commit messages and other use cases. So for example, if we wanted to automate having good Git commit messages, we could do the same thing with Gemini. So for example, we could say commit.sh. First we had the bin bash. So bin bash. Then we can say diff is equal to this. So we'll get the diff first. So we'll say git diff cached. If nothing is staged, then we exit.

Otherwise we make a commit. So let's say if no diff, then echo no staged changes. Otherwise we can ask Gemini to create a commit message for us. So we can say commit message is equal to echo diff. And we'll pipe that to Gemini. We'll say Gemini. Write a concise, high quality Git commit message. Rules. Use imperative mood. Keep it under 72 characters for the title. Add a short body if necessary. Focus on why not just what. What we can then do is we can show these suggested commit message.

So we'll say echo suggested commit message. And we'll echo that out. We'll say commit message. Then we can read lines. So we'll say read dash p. Use this commit message. We'll ask the user. And we'll say yes or no. If confirm is equal to y. Then git commit -m commit message. Else echo aborted. There we go. So now we can run. We need to make that script runnable. And let's initialize the git repository here. Git add all. Git commit message init. So this has added some things.

Now let's say we change some things in the code. So let's say for example using the ends with method. So we've amended the comment there. If we ask Gemini to from a scripted context commit. So you can see now that it will query Gemini for a suggested commit message. You can see that it's failed to run because it's taking the whole thing as a. Okay. Let's try again. So you can see here that it's suggested some commit message. Okay. And it's tracked commit.sh.

So let's see what the diff is in commit.sh. Yep. So it's changed that. And we've changed the ingest data doc string. So we'll use this commit message and we'll look at the git log. And you can see if we commit this. Okay. Let's try again. So commit.sh. So as you can see it's used this commit message or we could simply copy paste it. So we could say this and git commit -m and we'll just paste in the commit message there. So if you look at the git log you can see that it's created a quite elaborate commit message.

And this is how you could use Gemini from a scripting context. It's quite a useful use case where you could use it to generate commit logs based on some prompt. And the prompt is programmatically generated with git diff.

8. Debugging and Fixing Broken Code with the Gemini CLI
=======================================================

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

In this lecture we're going to use the Gemini CLI to debug and fix broken Python code. The goal is to show how the CLI can help you move from a failure to a working solution using a structured repeatable workflow. We'll start with a simple example that contains a bug. So I have a file called main.py and at first glance this looks fine except there's a subtle issue. If the users key is missing this will raise a key error. So what we can do is we can write a new test to expose the issue.

We'll write test main.py and we'll populate this test with some code. So we'll say from main import getusernames def test missing users key We'll say data is equal to this and assert getusernames data is this. We need to add the pytest dependency so let's do that. And then what we can do is we can run pytest so it should fail here. So you can see we get the key error and the test fails. So what we can now do is we can invoke Gemini and give it a structured debugging instruction.

So we'll say here is a python function in main.py and the failing test in test main.py. The function raises a KeyError when users is missing. Explain the root cause and propose a fix. Then implement the corrected function. So we'll copy this. And change our model to something faster like 2.5 flash. Paste it. And you'll notice that the important thing here is that I'm not just asking for a fix. I'm asking for root cause analysis, a concrete fix and an updated code.

The CLI should explain that we're directly indexing data users which it fails when the key is absent. So let's verify that. So you can see that that's exactly what the CLI or the AI is saying. It's saying the root cause of the failing test is a key error in the get user names function which occurs because the function attempts to access the users key directly from the data dictionary without verifying its existence. So we'll allow this through. And we'll say no to this since it doesn't know that we're using the uv package manager.

So if you want uv run pytest test main.py, you can see that the test passes. So you can look at the corrected version of the code. Let's reload all. And let's go to main.py. So you can see that we're using get here. So it returns a value for the key if the key is in the dictionary or otherwise will return default. So this is the basic loop and the agentic loop. So failure analysis to fix to verification. We can also take this one step further. So let's assume that some users don't have a username field.

So for example, if we go to the test test main, we could say something like test non-username. And we could say data is equal to users name Alice. And we can assert that get usernames data is not equal to none or is not none. So this should raise another key error. So if you run the test, you can see that we get a key error here. Rather than fixing it manually, I'll go to the CLI and refine the instruction. So we'll say update get usernames to handle missing username keys safely as per test main.py.

Which currently key errors. Skip invalid entries and do not raise exceptions. So again, I apply the change. And we rerun pytest. And you can see now that the tests pass. So this iterative process is where the CLI becomes powerful. You're not just generating code, but you're collaborating with it to debug and improve your program. A few best practices when doing this is to be explicit about the failure. So include error messages, failing tests, ask for reasoning, not just fixes, which helps you verify that the solution is correct along with the tests and constrain the scope.

So tell the CLI exactly which function to modify. You should always rerun your tests since the CLI is part of the loop, not the source of truth. The tests are the source of truth. And in real projects, you can scale this up by pasting stack traces, entire functions, or even multiple files. The same pattern applies. By combining pytest with the Gemini CLI, you get a fast and structured debugging workflow that reduces guesswork and speeds up iteration. In the next lecture, we'll continue building on this by integrating testing more deeply into an agentic workflow.

## 3 - Working with Files and Context

9. Scoping Context to Avoid Noise and Token Bloat
=================================================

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

So as you know, in the Gemini CLI you can clear the context through the use of clear, and you can summarize the context through the use of compress. You'll notice that if we compress now, we'll have nothing to compress since the chat history was not really that much. But the ideal way to control bloat and avoid context from becoming too large is to use these two commands in an effective way. So, for example, you can see that compression was not useful for this history size.

But for example, if we have some chat, so let's say for example, amend dataprocessing.py to be as high performance as possible. Add any external package via UV to achieve this end. Also benchmark it at the start and at the finish. So you can see that it's now changing the benchmark to have a larger amount of rows for the dummy data. So it's going to regenerate the data with a million rows. Let's see how it gets on with that, especially with Python. So now it's proceeding to the optimization stage of the plan.

So we'll say allow once to add those dependencies orjson and polars. And you can see that the performance has improved marginally for the CSV reading and JSON reading. So now that we have some history, what we can do is we can, let's cancel this. We can compress the history. So let's say compress. And this will create a summary of the chat history so as to reduce the amount of context used by the chat so far. So as you can see the chat history has been compressed from 11,968 to 8,706 tokens.

So this is how you would control the context size and ensure that it doesn't become bloated which would cause slow response times and eventually a quota limit being reached which would result in reduced productivity at the end.

10. Practical Refactoring a Large Codebase via the Gemini CLI
=============================================================

![250.png](./images/250.png)
![251.png](./images/251.png)
![252.png](./images/252.png)
![253.png](./images/253.png)
![254.png](./images/254.png)
![255.png](./images/255.png)
![256.png](./images/256.png)
![257.png](./images/257.png)

So in this lesson, we're going to refactor a large legacy codebase through the use of the Gemini CLI. What we can do is we can use LedgerSMB, which is a Perl codebase, and we can edit this through the use of Gemini CLI to refactor it to be more scalable and in accordance with software engineering best practices. So what we could do is we could look at one of these files. This is arap.pl. First, what we can do is we can try and understand what this does. So let's say, explain what old/bin/arap.pl does.

And what it will do here is it will explain the purpose of this file and what it is, what it does, etc. What we can also do is we can refactor arap.pl so that it uses a class-based approach rather than inline HTML, which is what it's currently using to generate templates. That's what I can gather from it. We can also, let's say, refactor to use a class-based approach to be more scalable and use less inline HTML in a legacy way. So you can see here it's been refactored to use a class-based approach with the new pattern.

So it's a reference to the main form object with new. Here is added a comment for the instance methods. So for example, it relies on a self instance. And that's what the AI has done so far. So it's useful for refactoring and understanding large code bases. And it enables you to edit and refactor them to be class-based or made more scalable according to some spec.

## 4 - Testing, Debugging and Verification

11. Using the CLI to Generate and Run Tests
===========================================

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
![296.png](./images/296.png)
![297.png](./images/297.png)
![298.png](./images/298.png)
![299.png](./images/299.png)
![300.png](./images/300.png)
![301.png](./images/301.png)

So in this lecture, we're going to use the Gemini CLI to generate and run tests for a simple Python program. The goal here is to move beyond one-off prompts and start using the CLI as part of a repeatable development workflow. We'll start with a small JSON ingestion script and then use the CLI to generate pytest tests for it. So to begin with, we're going to need a small example program. So let's start with uv init and you will need the uv tool to follow along with this, which you can download from the astral.sh website or via your package manager.

So let's go into the files which have been generated here. So hx main.py and we'll create a small JSON processing script. So let's say import JSON, def load JSON file path, which is a string. And it returns a dictionary and we'll say with open file path in read mode as f, which is the file handle return json.load(f). We can then have some sort of processing on this JSON. So we can say def get usernames data dict is a list of strings. And then we'll get the username field.

So we'll say user username for user in data.get users and then an empty list. This is intentionally simple. So we load JSON from a file and extract usernames from a users array. Now, instead of manually writing tests, we're going to use the Gemini CLI to generate them for us. So if I open the Gemini CLI in this bottom panel here. So it's going to update itself now. And that's done. And now we can restart. So let's select the model first. So what we can do is we'll set it to 2.5 flash since that's faster for our purposes.

And then we can give it a task oriented instruction instead of a vague prompt. So we'll say write pytest tests for parser.py. Cover normal cases, edge cases and invalid input. Assume the functions are load JSON and get usernames. So the key things I'm being explicit about here are the file, the functions, the testing framework and the type of cases that I care about. The CLI should generate a few tests. So let's first of all, make sure our parser.py is properly referenced with the @ symbol.

And let's send this prompt. Actually parser.py doesn't exist. So let's call it main.py. Because we haven't renamed it. So let's send this prompt now. So you can see now it's creating a test main.py. Let's allow that through. And as you can see, it's trying to run pytest, which won't work because we don't have pytest installed. So let's install that first. We'll quit out of this and say uv add pytest. And now we can nudge the LLM in the right direction. So we can say no suggest changes and say the correct command to test is uv run pytest test main dot py.

So immediately it tries to run this instead. So let's allow that through. And of course, all of the tests passed. It now wants to run git status for whatever reason. Let's see where it's going with this. So git add test. Okay. It wants to track it. So it would ideally after that commit the changes, but we don't. We're not interested in doing that. So we cancel it before that time. So at this point, everything should pass. So we can take this a step further now and use the CLI as part of a feedback loop.

So I'll go back into the CLI and give it a refinement task. I'll say improve the tests in test main dot py. Add more edge cases and make them more robust. So this is where the agentic workflow starts to emerge. Instead of writing everything manually, we generate, evaluate and refine. You can also ask it to explain failures if something breaks or to update tests after changing your implementation. So if we send this now. So you can see it's writing to the tests to make them more robust and now it wants to run the tests again.

So we'll do that. And as you can see, the tests all pass. So let's quit this and let's run another panel and we'll say CD over to the test project. And we'll run the pytest and you can see all of the tests pass. So we could also add another feature. So for example, we could iterate through our code. So for example, we could say update the tests to handle missing username keys safely. And this becomes especially useful and powerful when your code base grows. So you can point the CLI at entire modules and have it generate or maintain test coverage for you. So we'll allow this through. We'll see what it's doing here.

It's making another test change. And now it's confirming that the tests pass. And as you can see, we have an error here. So what the LLM will likely do is it will change the implementation so as to match the test expectations, which is exactly what we want. So we'll allow that through. And now we'll adjust the test. Let's see what they're doing with the test. The tests have become quite elaborate here. So let's allow this through. So now we'll run the tests again, and as you can see, they all pass.

So the key takeaway here is that the CLI is not just for generating the implementation code. It's participating in your development loop. You can integrate this into scripts as well. So for example, you could generate tests, run py tests, and then iterate automatically. So that could be your kind of overall workflow, for example. So this is how you would move from simple prompts to actual workflow automation. And in the next lecture, we can build on this by chaining multiple steps together into a more complete agentic pipeline.

12. Generating Documentation and Code Explanations with the Gemini CLI
======================================================================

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
![319.png](./images/319.png)

In this lecture, we're going to use the Gemini CLI to automatically generate documentation and explain code. This is one of the highest leverage use cases for the CLI because it turns something developers usually avoid, writing documentation, into a fast, repeatable workflow. We'll work with the same simple Python example from earlier. So we have a Python file called main.py, and right now this code works, but it has no documentation. There are no doc strings, no usage examples and no explanation of what the functions expect or return.

This is where the Gemini CLI comes in. So we have the CLI open here and we can give it a clear task oriented instruction. We can say add clear and concise Python doc strings to all functions in main.py and test main.py. Follow standard conventions and include parameter and return descriptions. The important part here is specifically we mention the file, we specify doc strings and we define the expected format. So the CLI has generated something here so we'll allow the changes.

And if we reload our Helix, we can see that we have structured readable documentation directly in the code. So now it will try and use pytest even though that's irrelevant since all we did was add comments. So we can refine the output and iterate on this. So for example, I can ask make the doc strings more concise or rewrite the doc strings using Google style instead of standard Python style or even add a usage examples to each doc string. This is important.

You are not locked into the first output and you can refine it just like you would any other part of your workflow. So for example, we could say add usage examples to each doc string and the LLM would go ahead and do that. So we'll allow those through and now you can see that the usage examples have all been added to the documentation strings. So now if you look at these from the LSP hover, you can see that the example usage is included, the arguments are included and the return values are included.

So the code is very much self documenting now. So now we can generate some higher level documentation. Back in the CLI, we'll press escape because we don't need pytest. Obviously, we'll test here and you'll see that they still pass since all we did was add comments. But now we can say generate a readme.md for this project include a description installation instructions UV and usage examples. So we'll send that over and immediately you should start creating a readme.md file.

So let's allow that through. It should list the current directory to make sure that the file exists and it does. And then it will run pytest even though we added readme.md. So this is done. We'll then have a look at our readme.md. So let's have a look and see. So it's explaining that the project provides utility functions for handling user data, specifically loading JSON files and extracting usernames from a list of user dictionaries. It uses UV for dependency management.

So it's instructing on how to install UV and how to install the dependencies and then how to run the program. So now we've gone from no documentation to a usable project description in seconds. Another powerful use case for documentation is explaining code. So let's say this function is part of a larger code base or you're onboarding a new team member. I can ask, explain the get username function step by step for a junior developer. The CLI will break it down.

So it will say what username, what input it expects, how it accesses the data, what list comprehension does and what the output looks like. So you can see here it's gone quite quite thoroughly through the function. So def is how you define a function in Python. Get usernames is the name of our function. Data is the function's parameter. So it takes a dictionary, etc. And it also gives us the return type. And it's quite thoroughly gone through all of the code step by step.

You can also adjust the level. So you could say, explain this like I'm a beginner. Explain this in detail for a senior engineer. Explain potential edge cases for this function. And this makes the CLI more useful, not just for writing code, but for understanding it. So let's say we already have doc strings, but they're weak. You can ask, improve the existing doc strings in main.py, make them clearer and more precise. Or we can say, add edge cases and assumptions to the documentation.

So for example, we could say that one, we'll say the latter. We'll say add edge cases and assumptions to the documentation. And it will do that. So it turns the CLI into a documentation reviewer rather than just a code generator. And of course, it will run the tests. If we reload the files, you can see that the edge cases have been added to get username. For example, if the input data dictionary does not contain a users key, an empty list is returned. Among other edge cases.

So we can also write documentation from context. You're not limited to a single file. You can point the CLI at multiple files or describe a small project and ask, generate documentation for this module, including how the module, how the functions work together and how they interact with each other. This is especially useful for internal tools, scripts and small utilities. So the practices when using the CLI for documentation are to be explicit about format.

So say Google style doc strings or markdown, read me, be very specific about what you want. So as to avoid hallucinations as we've covered and constrain the scope. So specify the file or function you want documented. Don't allow the LLM to run free in that regard. And iterate on output. So treat documentation like code. You have to refine it. Also review before committing. The CLI is fast, but you still need to validate accuracy. The key takeaways are the Gemini CLI allows you to generate, refine and maintain documentation with minimal effort.

Instead of documentation being a chore, it becomes part of your normal development loop. We write code, generate docs, refine and commit. This not only saves time, but also improves the overall quality and usability of your projects. In the next lecture, we'll bring everything closer together in a practical workflow that combines testing, iteration and agentic patterns.

13. Verifying Correctness and Avoiding Hallucinations
=====================================================

![320.png](./images/320.png)
![321.png](./images/321.png)
![322.png](./images/322.png)
![323.png](./images/323.png)
![324.png](./images/324.png)
![325.png](./images/325.png)

So the key to avoiding hallucinations is to be very specific about what prompt you're going to use when requesting answers from Gemini. So, for example, if we said something like "add a feature to this code", basically your entire answer to that would be a hallucination because what feature are you talking about, what exact code are you talking about, you need to be very specific. So, for example, if we wanted to add another feature, we could first look at what this code does.

So we'll do CTRL+C out of this and then we'll have a look at the code. Of course, you can see that what it is is a JSON processor and then you can go to the Gemini CLI and say "add a flag named highlight" that highlights the code and indents it by four by default when printing it. And then you can add some constraints. So, for example, constraints should be within the argparse framework, should be distinct from existing flags, no replacements or deletions.

Now what we can do now that we've given it our core requirement, which is well described and our constraints, then we can give it to the LLM and it will likely give us a much better response than if we said "add some feature" because it knows exactly what we mean and our constraints are clearly specified. In this way we avoid hallucinations and the undesirable output that hallucinations are associated with are generally averted. So, you can see now that Gemini has proposed some change and is adding the argparse entry, we'll let it do that and then it's going to add verbose.

So, let's see what it's doing here. Yeah, that should be fine. So, let's allow that. So, what it's done is it's just made highlight an alias for pretty and color, which is exactly what we asked for. So, that's how you would implement a feature without having hallucination issues. So, you just very clearly define the problem and then you're able to, so rather than --color --indent 4 -p, we can just do highlight. And as you can see, it highlights the JSON. So, this is now a useful alias that we can have in our program to highlight JSON from the command line and yes, it should be a fairly simple concept to understand.

14. Practical Test-Driven Agentic Workflow
==========================================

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

So in this practical, we're going to have a CSV to JSON converter and we're going to write it using test-driven development with Gemini. So what we're going to do first of all is to show you the tests. So these are the tests that we've written so far. It's just a few tests that will test that CSV is correctly converted with all edge cases to JSON. The converter module is empty. So if you look at converter, you'll see that it's just an empty function. And the test-main will, of course, fail.

So if we run uv run pytest test-main.py, you'll see that all of the tests fail. So what we do now is we go to Gemini and we ask it to look at test-main.py and implement converter. or we'll say converter.py such that all of the tests in test-main pass. This is a CSV to JSON converter application/module. And with this prompt, we're able to specify all the constraints in our test file rather than textually. And this is actually more mathematically accurate than doing it with text because there's no room for ambiguity.

We'll see that the program tests are able to define the behavior of the program. So what we can do is we can submit this. It will have a read-many-files tool call and very quickly, Gemini is already thinking about how it is going to implement. So it says the converter.py file has been implemented, but it hasn't. So the function call is wrong. This normally happens when we have a weak model. So let's change it to something more powerful, I guess. 2.5 flash might be able to do it.

Let's copy this. Let's clear the context. And let's try again. So you can see now it's correctly calling the tool. We'll say allow once. Still implementing. And now it wants to test. And this is the verification stage. It's important as this is the stage at which the LLM determines whether or not it's successful or not. But you too should have a part in determining whether your program's behavior is as expected. So you should prompt and direct the LLM in the correct direction if it's not going right.

So let's say allow once. pytest command not found. You need to run UV. Let's suggest changes. We'll say you need to run uv run pytest. So we can do that actually ourselves. So let's say uv run pytest test main. You can see that 15 tests passed, but one of them is missing. The module CSV to JSON is missing. So let's have a look at what it's doing. Yes, so that dependency is missing. So we can refine our prompt by saying you need to do it without the CSV to JSON CLI dependency.

Let's see what it's done. Let's allow that. Okay, now let's try again. So we'll do uv run pytest test main.py. And to make the loop easier for the LLM, what we can do is we can say the correct command is uv run pytest main.py. Or it's actually test main.py. So you can see now it will run that and it will respond accordingly. Now it will make corrections. So the missing sys import is now added. So now if we run it again, let's allow once. And you can see that the error did not raise.

So now it's making an adjustment so that the error does raise. And you can see now that all of the tests pass. And if we do it ourselves, all of the tests will pass again. So this is now the working code according to the tests. And you can see that the test has not been changed. But it's always best to specify as a constraint not to edit the tests. And to always edit the solution file instead. So this is how you would do test-driven development with the Gemini CLI.
