# SQL Murder Mystery

## Overview

This project uses SQL to investigate a fictional murder case in SQL City.

The objective was to identify the murderer by analyzing and cross-referencing information from multiple relational tables, including crime reports, witness interviews, gym memberships, gym check-ins, people, and driver's licenses.

The investigation was conducted by progressively narrowing down suspects based on the clues provided by the witnesses.

## Investigation Process

The investigation followed these steps:

1. Identify the murder case in SQL City.
2. Identify the two witnesses from the crime scene report.
3. Analyze the witnesses' interview transcripts.
4. Identify potential suspects based on the Get Fit Now Gym membership clue.
5. Cross-reference gym attendance on January 9.
6. Identify vehicles matching the license plate clue.
7. Cross-reference the vehicle information with the potential suspects.
8. Determine the murderer based on the combined evidence.

The complete SQL investigation can be found here:
[View the investigation.sql file](https://github.com/andrespalazuelos-data/sql-murder-mistery/blob/main/investigation.sql)

## SQL Techniques Used

- `SELECT` and `WHERE` for data filtering
- `LIKE` for pattern matching
- `AND` / `OR` for combining conditions
- `ORDER BY` for sorting and identifying relevant records
- `IN` for filtering against multiple values
- `JOIN` for combining related tables
- Relational data analysis
- Data filtering and cross-referencing

## Data Sources

The investigation uses information from several relational tables:

![SQL Murder Mystery Database Schema](https://github.com/andrespalazuelos-data/sql-murder-mistery/blob/main/schema.png)

## Investigation Results

The investigation narrowed the potential suspects down by combining evidence from:

- Witness statements
- Gym membership status
- Gym attendance records
- Vehicle license plates
- Driver's license information


