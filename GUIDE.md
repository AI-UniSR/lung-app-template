# Guide - Your model in a web app

Day 5 of the hands-on session. Today the model leaves Kaggle. First you use it on your laptop, on images it has never seen. Then you put it in a
small web page and publish it on the internet.

| Part | What you do | Time |
|---|---|---|
| 1 | Your copy of the project, on your laptop | 15 min |
| 2 | The environment, with uv | 10 min |
| 3 | Your model on new images (`model.py`, STEP 1 to 3) | 40 min |
| 4 | The web app | 15 min |
| 5 | Save your work on GitHub | 10 min |
| 6 | Publish the app | 20 min |

Before you start you need:

- uv, Git and Visual Studio Code installed on your laptop, as in the setup guide;
- a GitHub account, and VS Code signed in to it;
- an account on Streamlit Community Cloud (https://share.streamlit.io, **Continue with GitHub**);
- your model `lung_segmenter.pth`, downloaded from Kaggle at the end of STEP 11 of the project.

Do the parts in order. Each one ends with a check.

---

## 1. Your copy of the project

The course project is a **template** on GitHub: a project ready to be copied. You make your own copy of it, then
you download your copy on your laptop.

1. Open https://github.com/AI-UniSR/lung-app-template and click **Use this template -> Create a new repository**.
2. Owner: your username. Repository name: `lung-app`. Leave it **Public**. Click **Create repository**.
   You now have `https://github.com/<your username>/lung-app`.
3. Download it. Open VS Code, then the terminal (**Terminal -> New Terminal**), and type, with your username:

   ```
   git clone https://github.com/<your username>/lung-app.git
   ```

4. Open the folder: **File -> Open Folder**, choose `lung-app`.
5. Copy your model `lung_segmenter.pth` into the folder `lung-app`: drag it from your Downloads folder onto the
   left panel of VS Code. If you do not have your model, copy the one in the folder `pretrained`.

Check: in the left panel of VS Code you see the folders `pretrained` and `samples`, and the files `app.py`,
`model.py`, `lung_segmenter.pth`, `pyproject.toml` and `uv.lock`, with a few others.

## 2. The environment

The packages of the project (PyTorch, MONAI, Streamlit) go in a **virtual environment**: a folder called `.venv`,
private to this project, that does not touch the rest of your computer.

The list of the packages is in `pyproject.toml`. The exact versions are in `uv.lock`, so everybody gets the same
ones: you, your classmates, and the server that will publish the app.

1. Open a new terminal in VS Code (**Terminal -> New Terminal**). It opens in the folder `lung-app`.
2. Type:

   ```
   uv sync
   ```

   uv creates `.venv` and installs everything in it. The first time it downloads about 200 MB.

Check: the folder `.venv` appears in the left panel.

From now on, every command starts with `uv run`: it runs the command inside the environment. There is nothing
to activate.

## 3. Your model on new images

In the notebook, the model, the data and the GPU were all in one place. Now you have only a file of weights and
an image. Open `model.py`: you complete three steps.

| Step | What you do |
|---|---|
| 1 | Build the same network as in the notebook and load your weights into it |
| 2 | Prepare a new image exactly as in the training |
| 3 | From the path of a file to the predicted mask |

After each step, save the file (`Ctrl + S`, on macOS `Cmd + S`) and check it in the terminal:

```
uv run python model.py
```

It prints one line for each step that works, and at the end it compares your prediction with the reference
mask of the image (the files in `samples` have one). When the three steps are done you see

```
STEP 1 ok: model loaded
STEP 2 ok: image of shape (1, 256, 256), values from 0.00 to 1.00
STEP 3 ok: mask of shape (256, 256), lung area 361.0 cm²
Dice with the reference mask: 0.996
```

The numbers may change a little with your model. Check: the Dice is above 0.9. Try the other images too:
`uv run python model.py samples/case_0002.nii.gz` and `samples/case_0020.nii.gz`.

**Why it matters.** The network in the file and the network in the code must be the same, and a new image must
be prepared exactly as the training images. If they are not, the model gives wrong masks **without any error
message**. Try it: in STEP 2 put a `#` in front of `ScaleIntensityRange(...)` and run `uv run python model.py`
again. It still says `STEP 3 ok`, with a lung area that looks normal. Only the comparison with the reference mask
shows the problem: the Dice falls to about 0.5. Remove the `#` before you go on.

## 4. The web app

1. In the terminal:

   ```
   uv run streamlit run app.py
   ```

2. The browser opens `http://localhost:8501`. Upload `samples/case_0010.nii.gz`.

Check: you see the image, the mask, the overlay and a lung area of about 360 cm².

Open `app.py` and read it: it is short. The model and the prediction come from your `model.py`; this file only
shows them on a page.

**How Streamlit works.** An app is a normal Python file. Streamlit runs it from the first line to the last and
draws on the page what the `st.` commands ask for. Every time the user does something, such as uploading a file,
Streamlit runs **the whole file again** from the top. Two consequences:

- `@st.cache_resource` keeps the model in memory, otherwise it would be loaded again at every click;
- `st.stop()` ends the run: with no file uploaded, nothing below it is shown.

Make the app yours: change the title, and write your name in `st.caption(...)`. Save. In the browser click
**Rerun** (or **Always rerun**) and look at the change.

To stop the app: click in the terminal and press `Ctrl + C`.

## 5. Save your work on GitHub

The service that publishes the app reads the files from your repository on GitHub. Send it your work.

1. In the left bar of VS Code click **Source Control** (the icon with three dots joined by lines).
2. You see the changed files: `model.py`, `app.py`, `lung_segmenter.pth`. Write a short message in the box, for
   example `My model and my app`, and click **Commit**. If VS Code asks whether to stage all the changes, answer
   **Yes**.
3. Click **Sync Changes**. The first time VS Code asks you to sign in to GitHub: accept.

Check: on `https://github.com/<your username>/lung-app` you see `lung_segmenter.pth` and your `model.py`.
You do **not** see `.venv`: the file `.gitignore` leaves it out, because everybody can rebuild it with `uv sync`.

## 6. Publish the app

1. Go to https://share.streamlit.io and sign in with GitHub.
2. Click **Create app**, then **Deploy a public app from GitHub**.
3. Fill the form:
   - Repository: `<your username>/lung-app`
   - Branch: `main`
   - Main file path: `app.py`
4. Click **Deploy**. Leave Python at 3.12, the version of the project.

The first time it takes a few minutes: the service installs the packages of `uv.lock` on its own computer.
You can follow it in the panel on the right.

Check: the app opens at an address that ends with `.streamlit.app`. Send it to a classmate and ask them to
upload a file from `samples`.

From now on every change you send to GitHub (part 5) updates the published app by itself.

**Never upload real patient data to a public app.** Use only the files in `samples`.

---

## If you have finished

- **Dice in the app.** Add a second upload button for the reference mask (`key="mask"`), and show the Dice score
  between `pred` and the mask, as the end of `model.py` does.
- **Transparency.** Add a slider (`st.slider`) to choose how strong the red of the overlay is.
- **Download.** Add a button (`st.download_button`) to download the predicted mask.
- **Docker.** The file `Dockerfile` is the recipe for an image with the app and everything it needs. If Docker
  Desktop works on your laptop: `docker build -t lung-app .` then `docker run -p 8501:8501 lung-app`, and open
  `http://localhost:8501`.

## If something goes wrong

| Problem | What to do |
|---|---|
| `uv` or `git` is not recognised | Close VS Code and open it again. If it still fails, install it again (setup guide). |
| `streamlit` is not recognised | You forgot `uv run` in front of the command. |
| `No pyproject.toml found` or `Failed to spawn` | The terminal is not in the folder `lung-app`: open the folder in VS Code (part 1, point 4) and a new terminal. |
| `lung_segmenter.pth not found` | The model is not in the folder `lung-app`, or it has another name. |
| `Error(s) in loading state_dict` | The network of STEP 1 is not the same as in the notebook: check the three numbers. |
| The Dice printed by `model.py` is low | The preprocessing of STEP 2 is not the same as in the training: compare it with the notebook. |
| **Sync Changes** fails or asks for a password | Sign in to GitHub in VS Code: the accounts icon at the bottom of the left bar. |
| The deploy fails while installing packages | Open the log, read the last lines, and call a teacher. |
| The published app says it is asleep | Normal after some hours without visitors: click the button to wake it up. |

## To go further

- uv: https://docs.astral.sh/uv/
- Streamlit documentation: https://docs.streamlit.io/
- Streamlit Community Cloud: https://docs.streamlit.io/deploy/streamlit-community-cloud
- GitHub, first steps: https://docs.github.com/en/get-started/start-your-journey/hello-world
- Git cheat sheet: https://education.github.com/git-cheat-sheet-education.pdf
- Docker, getting started: https://docs.docker.com/get-started/

## Data

The images in `samples` come from LUNA16 (https://luna16.grand-challenge.org/), licence CC BY 4.0, a subset of
LIDC-IDRI (CC BY 3.0). Reference: Setio et al., Medical Image Analysis, 2017.

What we build here is a student project, not a medical device.
