import streamlit as st
import pandas as pd
import pymysql
import os
from dotenv import load_dotenv

load_dotenv()

DB_USER = os.getenv('DB_USER')
DB_PASSWD = os.getenv('DB_PASSWD')
DB_HOST = os.getenv('DB_HOST')
DB_PORT = int(os.getenv('DB_PORT'))

conn = pymysql.connect(
    user = DB_USER,
    passwd = DB_PASSWD,
    host = DB_HOST,
    port = DB_PORT,
    db = 'box_office'
)

SQL = "SELECT * FROM movies WHERE seq_id <= 100"
df = pd.read_sql(SQL, conn) # pymysql.connect() 를 넘김

st.header("2025년 11월 기준 영화 개봉 순위")

st.subheader("곧 다시 리뉴얼 됩니다.")
st.dataframe(df)