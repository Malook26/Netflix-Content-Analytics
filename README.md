# Netflix Content Analytics System (Project #9)

Data Wrangling and Visualization course project.

**Team:** Malek Hossam, Zein Eldin Amr, Mariam Tamer, Jomana Sherif

**GitHub:** https://github.com/Malook26/Netflix-Content-Analytics

We cleaned and analyzed the Netflix Movies and TV Shows dataset (8,807 titles) to see how Netflix grew,
which countries and genres lead, who the top directors and actors are, and who the content is made for.

```
Netflix_Project/
├── data/netflix_titles.csv                 raw data (Kaggle)
├── Netflix_Project.ipynb                   Python: cleaning, transformation, SQL, charts
├── sql/netflix.sql                         3 CREATE TABLE + 16 queries
├── netflix.db                              SQLite database: netflix, people, genres (made by the notebook)
├── outputs/                                8 charts + netflix_clean.csv, people.csv, genres.csv
├── tableau/Netflix_Dashboard.twbx          Tableau dashboard (6 pages)
├── presentation/Netflix_Presentation.html  presentation slides
├── Report.docx                             project report (Word)
├── Report.md                               the same report as text
└── TABLEAU_GUIDE.md                        how the Tableau dashboard is built
```

## How to run
1. `pip install -r requirements.txt`
2. Open `Netflix_Project.ipynb` and choose **Run All**.
3. Open `tableau/Netflix_Dashboard.twbx` in Tableau.

## Presentation
Open `presentation/Netflix_Presentation.html` in any browser (it works offline).
Press play, then use the arrow keys to move between slides. Press **F** for full screen.

## Tools
Python (Pandas, NumPy, scikit-learn, Matplotlib), SQL (SQLite), Tableau

Data source: Shivam Bansal (2021), Netflix Movies and TV Shows, Kaggle: https://www.kaggle.com/datasets/shivamb/netflix-shows
