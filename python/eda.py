import pandas as pd
import numpy as np

import matplotlib.pyplot as plt

import seaborn as sns

import warnings

warnings.filterwarnings("ignore")

df = pd.read_csv("../data/processed/SupplyChain_Final.csv")

print(df.head())
print(df.info())
print(df.describe())

numeric_df = df.select_dtypes(include=np.number)

corr = numeric_df.corr()

plt.figure(figsize=(15,10))

sns.heatmap(corr,
            annot=True,
            cmap="coolwarm")

plt.title("Correlation Matrix")

plt.show()

plt.figure(figsize=(8,5))

sns.histplot(df["sales"], bins=30)

plt.title("Sales Distribution")

plt.show()


print(df.columns)
print('profit' in df.columns)

monthly = df.groupby("month_name")["sales"].sum()
months = [
"January","February","March",
"April","May","June",
"July","August","September",
"October","November","December"
]

monthly = monthly.reindex(months)

plt.figure(figsize=(12,6))

plt.plot(monthly.index,
         monthly.values,
         marker="o")

plt.xticks(rotation=45)

plt.title("Monthly Sales")

plt.show()

category_sales = (
df.groupby("category_name")["sales"]
.sum()
.sort_values(ascending=False)
)

plt.figure(figsize=(12,6))

category_sales.plot(kind="bar")

plt.title("Sales by Category")

plt.show()

top_products = (
df.groupby("product_name")["sales"]
.sum()
.nlargest(10)
)
top_products.plot(kind="barh")
plt.show()

segment = (
df.groupby("customer_segment")["sales"]
.sum()
)
segment.plot(
kind="pie",
autopct="%1.1f%%"
)
plt.show()

market=(df.groupby('market')['sales'].sum().sort_values(ascending=False))
market.plot(kind='barh')
plt.show() 

shipping = (
df["shipping_mode"]
.value_counts()
)
shipping.plot(kind='bar')
plt.show()


delivery = (
df["delivery_category"]
.value_counts()
)
delivery.plot(kind='pie')
plt.show()

sns.boxplot(
x="category_name",
y="profit_margin",
data=df
)
plt.show()

sns.scatterplot(
    x='discount_amount',
    y='profit',
    data=df,
)
plt.show()

sns.scatterplot(x='sales',y='profit',data=df)
plt.show()

weekend = (
df.groupby("is_weekend")["sales"]
.sum()
)
plt.show()

weekend.plot(kind='bar')
quantity = (
df.groupby("quantity_category")["sales"]
.sum()
)
quantity.plot(kind='barh')
plt.show()