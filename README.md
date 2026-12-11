# Lung segmentation app: course template

Template repository for the hands-on session of **Advanced topics in Machine Learning and Neural Networks:
Models, Operations, and Management**, a course of the **Master's Degree in Health Informatics**, the joint
degree of Università Vita-Salute San Raffaele and Politecnico di Milano. Academic year 2026/2027.

During the session the students train a U-Net that segments the lungs in CT slices (on Kaggle). In this repository
they take the trained model out of the notebook: they load it on their laptop, use it on new images, wrap it in a
Streamlit web app and publish the app on Streamlit Community Cloud.

> Teaching material. The app is a student exercise, not a medical device. Do not use it on patients and do not
> upload patient data to it.

## For students of the course

This is the right repository for day 5. Do not clone it directly: click **Use this template -> Create a new
repository** to get your own copy, then follow [GUIDE.md](GUIDE.md) step by step.

You need uv, Git, Visual Studio Code, a GitHub account, an account on Streamlit Community Cloud and the model
`lung_segmenter.pth` that you trained on Kaggle.

## Contents

| | |
|---|---|
| `model.py` | The network, the preprocessing and the prediction. The students complete three steps. |
| `app.py` | The Streamlit app. It uses the functions of `model.py`. |
| `samples/` | Three CT slices with their reference lung masks. |
| `pretrained/` | A model trained by the teaching staff, for students without their own. |
| `pyproject.toml`, `uv.lock`, `.python-version` | The environment: Python 3.12, PyTorch 2.9.1, MONAI 1.6.2, Streamlit, at pinned versions. |
| `Dockerfile` | The same app as a container image. |
| `GUIDE.md` | The step-by-step guide of the session. |

## How it works

With `model.py` completed and a model saved as `lung_segmenter.pth` next to `app.py`:

```
uv sync                           # create the environment from uv.lock
uv run python model.py            # check the model on samples/case_0010.nii.gz
uv run streamlit run app.py       # the app, at http://localhost:8501
```

`uv run python model.py` prints the lung area and the Dice score against the reference mask of the sample.
Streamlit Community Cloud installs the same environment from `uv.lock`: deploy with `app.py` as the main file.

The PyTorch build has no CUDA on Linux and Windows. The environment works on Windows (x64), Linux and
macOS on Apple silicon (macOS 14 or later). Recent PyTorch versions do not support Macs with an Intel processor.

## Data and model

The images in `samples/` come from LUNA16 (https://luna16.grand-challenge.org/), licence CC BY 4.0, a subset of
LIDC-IDRI (CC BY 3.0). Reference: A. A. A. Setio et al., *Validation, comparison, and combination of algorithms for
automatic detection of pulmonary nodules in computed tomography images: the LUNA16 challenge*, Medical Image
Analysis 42, 2017. The reference masks are the automatic lung masks distributed with LUNA16.

The model in `pretrained/` is a 2D U-Net (MONAI) trained on axial slices of LUNA16 with the notebook of the
course: 256 x 256 input, Hounsfield window -1000 to 400 HU, two output classes (background, lung).
