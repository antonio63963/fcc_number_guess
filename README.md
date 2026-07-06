dump db
pg_dump -cC --inserts -U freecodecamp number_guess > number_guess.sql

rebuild dump
psql -U postgres < number_guess.sql