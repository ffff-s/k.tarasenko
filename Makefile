db:
	psql -U postgres -v ON_ERROR_STOP=1 -d "k.tarasenko" -f db/schema.sql
	psql -U postgres -v ON_ERROR_STOP=1 -d "k.tarasenko" -f db/seed.sql

dump:
	pg_dump -U postgres --no-owner --no-privileges --clean --if-exists --create -d "k.tarasenko" > k.tarasenko.sql

check:
	psql -U postgres -v ON_ERROR_STOP=1 -f k.tarasenko.sql postgres
