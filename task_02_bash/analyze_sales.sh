#!/bin/bash

if [ ! -f "sales.txt" ]; then
        echo "Файла нету"
        exit 1
fi


summa=$(awk '{sum += $4 * $5} END {print "Общая сумма продаж:", sum}' sales.txt)
echo "$summa"

maxday=$(awk 'max < $4 * $5 {max = $4 * $5; date = $1; day = $2} \
END {print "День с наибольшей выручкой:", date," ",day, \
"(Сумма продаж:", max,")"}' sales.txt)
echo "$maxday"

popular=$(awk '{quantity[$3] += $5; sum_pop = $4 * $5} END {for(p in quantity) \
print "Популярный товар", p,"(Количество проданных единиц:" quantity[p],", сумма продаж:", sum_pop}' \
sales.txt | sort -nr | head -1)
echo "$popular"
