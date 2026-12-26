# Blood Donor Registry

A PostgreSQL database that connects blood donors, donation centers and hospitals, and helps find compatible donors for urgent requests.

## Features

- Find donors who are compatible with a hospital request in a given city
- Check donor eligibility by age and by the interval between donations
- Store donation history
- Track request status: `open`, `partially_filled`, `completed`
- Show the most requested blood types and the most active donors and centers

## Tables

| Table | Description |
|---|---|
| `blood_types` | The 8 blood types |
| `compatibility` | Red cell compatibility, 27 donor-to-recipient pairs |
| `donors` | Blood donors |
| `donation_centers` | Donation centers |
| `hospitals` | Hospitals |
| `blood_requests` | Blood requests from hospitals |
| `donations` | Donation history |

## ER Diagram

![ER diagram](er_diagram.png)

## How to Run

Create an empty PostgreSQL database and run the files in this order:

1. `01_create_tables.sql`: creates the tables
2. `02_insert_data.sql`: inserts the test data
3. `03_queries.sql`: 12 queries
4. `04_view_index_transaction.sql`: view, index and transaction
5. `05_constraint_tests.sql`: constraint tests

Run the commands in file 05 one at a time. Nine of them fail on purpose to show that the constraints work.

## Project Assumptions

- Donor age of 18 to 65 and a 56-day interval between donations are assumptions made for this project, not legal requirements
- One donation equals one unit of blood
- All people and phone numbers are fictional
