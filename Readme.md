# CS 738 @UW - Assignment 1

This repository includes the code and solution queries for Assignment 1.

## Quick Guide (Docker installation)

1. **Install Docker** following the instructions in the  
   [official Docker installation guide](https://docs.docker.com/engine/install/).

1. **Start the MySQL service** :

```bash
docker compose up -d
```

3. **Check if MySQL server is up and running:**
```bash
nc -zv 127.0.0.1 3306
```

4. **Start a shell in the container:**
```bash
docker compose exec -it -w /cs738 mysql bash
```
5. **Initialize database:**
```bash
# inside the container
mysql -u root -p < create.sql
```
> When prompted for a password, press Enter (leave it empty).

6. **Run queries:**
```
# inside the container
mysql -u root -p Assignment_One < queries/1.sql
```

6. **Cleanup:**
To cleanup and delete the container exit the current shell and then use the following command:
```bash
docker compose down -v
```




