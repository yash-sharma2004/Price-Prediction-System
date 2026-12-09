# Price Prediction System

A multipage **Streamlit** application that estimates the price of used **bikes**, **cars**, and **laptops** from user-provided specifications. Each category has its own prediction page, a trained scikit-learn pipeline, and a notebook documenting the cleaning, analysis, and modelling work.

---

## Screenshots

All screenshots are stored in the [`screenshots/`](screenshots/) folder.

| Homepage | Bike Page |
|:---:|:---:|
| ![Homepage](screenshots/homepage.png) | ![Bike page](screenshots/bike_page.png) |

| Car Page | Laptop Page |
|:---:|:---:|
| ![Car page](screenshots/car_page.png) | ![Laptop page](screenshots/laptop_page.png) |

> Update the file names above if yours differ from `homepage.png`, `bike_page.png`, `car_page.png`, and `laptop_page.png`.

---

## Features

- **Bike price prediction:** uses brand, model, age, kilometres driven, engine power, owner type, and city.
- **Car price prediction:** uses brand, model, engine, transmission, fuel type, seats, kilometres driven, age, ownership, and EV status.
- **Laptop price prediction:** uses company, laptop type, RAM, weight, touchscreen, display, CPU, GPU, storage, and operating system.
- **Dedicated Streamlit page** for each prediction task.
- **Saved preprocessing + model pipelines** so the app applies exactly the same transformations used during training.
- **Notebooks** covering data cleaning, exploratory analysis, preprocessing, training, and evaluation.

---

## Tech Stack

| Area | Tools |
|---|---|
| Language | Python |
| Web app | Streamlit |
| Machine learning | Scikit-learn, XGBoost, Category Encoders |
| Data handling | Pandas, NumPy |
| Model persistence | Joblib / Pickle |
| Environment & packaging | uv |
| Containerization | Docker (Dockerfile included, not yet verified) |

---

## How It Works

1. The user enters specifications on a prediction page.
2. The inputs are assembled into a single-row DataFrame.
3. A saved pipeline applies preprocessing (encoding, scaling) and then the trained model.
4. The estimated price is displayed in the app.

---

## Project Structure

```
Price-Prediction-System/
│
├── Homepage.py
├── pages/
│   ├── 2_car.py
│   ├── 3_bike.py
│   └── 4_laptop.py
│
├── models/
│   ├── car_pipeline.pkl
│   ├── Cleaned_car_data.csv
│   ├── bagging_pipeline.pkl
│   ├── bike_data.csv
│   ├── laptop_model.pkl
│   └── laptop_cleaned_data.pkl
│
├── data/
│   └── Used_Bikes.csv
│
├── car/
│   ├── car_predicter.ipynb
│   └── data/
│
├── laptop/
│   ├── laptop.ipynb
│   └── data/
│
├── screenshots/
│   ├── homepage.png
│   ├── bike_page.png
│   ├── car_page.png
│   └── laptop_page.png
│
├── bike.ipynb
├── pyproject.toml
├── uv.lock
├── .python-version
├── Dockerfile
├── .dockerignore
└── README.md
```

The tree shows the main application, model, data, notebook, and screenshot files. Some training and duplicate artifacts may also exist in the working directory.

---

## Machine Learning Models

| Task | Saved model | Test R² | Metric space |
|---|---|:---:|---|
| Bike | BaggingRegressor pipeline | 0.8797 | Price |
| Car | ExtraTreesRegressor pipeline | 0.9322 | Price |
| Laptop | XGBRegressor pipeline | 0.8961 | log(Price) |

**Notes on these results**

- For bikes, `RandomForestRegressor` reached a higher test R² of 0.8888 in a separate experiment. The model currently saved for the app is the BaggingRegressor pipeline (R² = 0.8797).
- Laptop metrics were computed on log(Price), not directly in Indian rupees, so they are not directly comparable to the bike and car scores.
- Some notebook experiments have known evaluation limitations, including target-encoding leakage in part of the car model comparison and duplicate records in the car and laptop datasets.
- Please treat these figures as the results recorded in the notebooks rather than a fully independent benchmark.

---

## Datasets

| Dataset | Raw records | Cleaned records used |
|---|---:|---:|
| Bike | 32,648 | 7,324 |
| Car | 5,512 | 5,504 |
| Laptop | 1,303 | 1,302 |

- The bike dataset had 25,324 exact duplicate rows removed.
- 567 exact duplicate rows remain in the car dataset and 30 in the laptop dataset.
- Further cleaning and validation is planned (see below).

---

## Installation and Usage

### 1. Clone the repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd Price-Prediction-System
```

### 2. Install uv

Follow the instructions at <https://docs.astral.sh/uv/>.

### 3. Install dependencies

```bash
uv sync --frozen
```

### 4. Run the app

```bash
uv run streamlit run Homepage.py
```

Open the local URL shown in the terminal.

### Alternative: existing virtual environment

If the dependencies are already installed (use the Python version listed in `.python-version`):

```bash
streamlit run Homepage.py
```

---

## Docker

A `Dockerfile` and `.dockerignore` are included, but the configuration has **not yet been verified** with a successful build and run. Please test it in your own environment first.

```bash
docker build -t price-prediction-system .
docker run -p 8501:8501 price-prediction-system
```

---

## Known Limitations and Future Work

1. Fix the laptop page input issue that occurs when a selected brand has only one available weight value.
2. Repair the local XGBoost installation and align the scikit-learn version used for loading models with the one used for training.
3. Remove duplicate records from the car and laptop datasets before the train/test split.
4. Fit preprocessing (especially target encoding) inside cross-validation pipelines to prevent data leakage.
5. Improve bike model generalization and investigate the gap between training and test performance.
6. Tune and evaluate the laptop model with a consistent validation process, and report error metrics in rupees.
7. Add model-loading cache and prediction error handling to the laptop page.
8. Add MLflow experiment tracking for parameters, metrics, and artifacts.
9. Build and test the Docker image in a working Docker environment.

---

## Project Status

The Streamlit app, prediction pages, saved model artifacts, notebooks, screenshots, and Docker configuration are all present. Some compatibility, validation, and application issues remain, and MLflow tracking and Docker verification are not yet complete.

---

Author
Yash Pandit

Final-Year B.Tech Student (computer science engineering)

GitHub: yash-sharma2004

---

⭐ If you find this project interesting, consider giving it a star!
