set -euo pipefail

mkdir -p results

NUM_QUERIES=16

for i in {1..$NUM_QUERIES}; do
    echo "Executing query[$i]"
    mysql -u root Assignment_One < "queries/$i.sql" > "results/$i.tsv"
    echo "Query[$i] results saved!"
done