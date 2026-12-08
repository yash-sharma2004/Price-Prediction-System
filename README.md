                                Price Prediction System

A multipage Streamlit-based machine learning application that
predicts the estimated prices of used bikes, cars, and laptops from
user-provided specifications.

The project includes separate prediction pages, trained machine-learning
pipelines, data preprocessing, model comparison, and
exploratory/model-training notebooks.
Features

- Bike Price Prediction -- estimates a used bike's price using
  details such as brand, model, age, kilometres driven, power, owner,
  and city.

- Car Price Prediction -- estimates a car's price using brand,
  model, engine, transmission, fuel type, seats, kilometres driven,
  age, ownership, and EV status.

- Laptop Price Prediction -- estimates a laptop's price using
  company, laptop type, RAM, weight, touchscreen, display, CPU, GPU,
  storage, and operating system details.

- Separate Streamlit pages for each prediction task.

- Saved preprocessing-and-model pipelines are used for predictions.

- Notebooks contain data cleaning, exploratory analysis,
  preprocessing, model training, and model evaluation.

Tech Stack

- Language: Python
- Web application: Streamlit
- Machine learning: Scikit-learn, XGBoost, Category Encoders
- Data handling: Pandas, NumPy
- Model persistence: Joblib / Pickle
- Environment and packaging: uv
- Containerization: Docker (Dockerfile is included; container
  build and runtime have not yet been verified)
                    
                                Project Structure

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
├── bike.ipynb
├── pyproject.toml
├── uv.lock
├── .python-version
├── Dockerfile
├── .dockerignore
└── README.md
The tree shows the main application, model, data, and notebook files.
Some training and duplicate artifacts may also exist in the working
directory.
Machine Learning Models
The saved models identified in the project audit are:

  Prediction task   Saved model                      Reported test (R^2)
  Bike              BaggingRegressor pipeline                      0.8797
Car               ExtraTreesRegressor pipeline                   0.9322
Laptop            XGBRegressor pipeline                          0.8961


Important notes about these results:
- For bikes, RandomForestRegressor had a higher observed test (R^2)
  of 0.8888 in a separate experiment. However, the model currently
  saved for the application is the BaggingRegressor pipeline, with
  test (R^2 = 0.8797).
- Laptop metrics were calculated in log(Price) space, not directly
  in Indian rupees.
- The audit identified evaluation limitations in some notebook
  experiments, including target-encoding leakage in part of the car
  comparison and duplicate records in the car and laptop datasets.
  Treat the figures as the results recorded in the notebooks, not as a
  fully independent benchmark.
Datasets
The project uses separate datasets for each prediction task.
  Dataset                           Raw records   Cleaned records used by
the application/training
artifacts
  Bike                                   32,648                     7,324

  Car                                     5,512                     5,504
Laptop                                  1,303                     1,302
The bike dataset had 25,324 exact duplicate rows removed. The audit
found 567 exact duplicate rows remaining in the car dataset and 30 in
the laptop dataset. Dataset cleaning and validation are areas for
further improvement.
Installation and Run
1. Clone the repository
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd Price-Prediction-System
Replace the placeholder with your repository URL.
2. Install uv
If uv is not already installed, follow the installation instructions
at:

https://docs.astral.sh/uv/
3. Install project dependencies
uv sync --frozen
This uses the dependency definitions and lock file included in the
project.
4. Run the Streamlit application
uv run streamlit run Homepage.py
Then open the local URL shown in the terminal.
Alternative: activate an existing virtual environment
If dependencies are already installed in your environment, run:
streamlit run Homepage.py
Docker
A Dockerfile and .dockerignore are included in the repository. The
Docker configuration has not yet been verified with a successful local
build and run, so use it only after testing it in your environment.

Typical commands after Docker is installed and the configuration is
verified:
docker build -t price-prediction-system .
docker run -p 8501:8501 price-prediction-system
Current Limitations and Future Improvements
The project audit identified the following items for improvement:
1. Fix the laptop page input issue that can occur when a selected brand
   has only one available weight value.
2. Repair the local XGBoost installation and align the Scikit-learn
   version used to load saved models with the version used to train
   them.
3. Remove duplicate records from car and laptop datasets before
   splitting into training and testing sets.
4. Ensure preprocessing, especially target encoding, is fitted inside
   cross-validation pipelines to prevent data leakage.
5. Improve bike model generalization and review the difference between
   training and test performance.
6. Tune and evaluate the laptop model using a consistent validation
   process; also report error metrics in rupees.
7. Add model-loading cache and prediction error handling to the laptop
   Streamlit page.
8. Add MLflow experiment tracking for model parameters, metrics, and
   artifacts.
9. Build and test the Docker image in a working Docker environment.
Project Status
The Streamlit application, prediction pages, saved model artifacts,
notebooks, and Docker configuration are present in the audited
workspace. Some compatibility, validation, and application issues remain
to be fixed. MLflow tracking and Docker runtime verification are not yet
complete.
Author
Yash Sharma
- Course: B.Tech -- Data Science
- College: \(Add College Name\)
- Project Guide: \(Add Guide Name\)