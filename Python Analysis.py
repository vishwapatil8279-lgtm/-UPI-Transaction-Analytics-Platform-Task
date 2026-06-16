Python 3.14.6 (tags/v3.14.6:c63aec6, Jun 10 2026, 10:26:10) [MSC v.1944 64 bit (AMD64)] on win32
Enter "help" below or click "Help" above for more information.
import pandas as pd
import numpy as np

df = pd.read_csv("upi_transactions.csv")
SyntaxError: multiple statements found while compiling a single statement

df.drop_duplicates(inplace=True)

df['status'] = df['status'].str.upper()
... 
... df = df[df['amount'] > 0]
... 
... df['transaction_time'] = pd.to_datetime(
...     df['transaction_time']
... )
SyntaxError: multiple statements found while compiling a single statement
>>> 
>>> 
>>> 
>>> success_rate = (
... (df['status']=='SUCCESS').sum()
... /
... len(df)
... )*100
... 
... print(success_rate)
SyntaxError: multiple statements found while compiling a single statement
>>> 
>>> df['hour'] = df['transaction_time'].dt.hour
... 
... hourly = (
... df.groupby('hour')
... .size()
... .reset_index(name='count')
... )
SyntaxError: multiple statements found while compiling a single statement
>>> 
>>> df['FraudFlag'] = np.where(
...     (df['amount'] > 50000) |
...     (df['status'] == 'FAILED'),
...     1,
...     0
... )
Traceback (most recent call last):
  File "<pyshell#10>", line 1, in <module>
    df['FraudFlag'] = np.where(
NameError: name 'np' is not defined
>>> 
>>> 
