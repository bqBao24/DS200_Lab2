data = LOAD '/user/Lab2/data/hotel-review.csv' USING PigStorage(';') AS (
    id:int, 
    review:chararray,  
    aspect:chararray,
    category:chararray, 
    sentiment:chararray
);

pos_data = FILTER data BY sentiment == 'positive';

pos_group = GROUP pos_data BY aspect;
pos_count = FOREACH pos_group GENERATE 
    group AS aspect, COUNT(pos_data) AS count_p; 
pos_sorted = ORDER pos_count BY $1 DESC;
-- LIMIT kết hợp với ORDER..BY bị lỗi
--top_pos = LIMIT pos_sorted 1;


data = LOAD '/user/Lab2/data/hotel-review.csv' USING PigStorage(';') AS (
    id:int, 
    review:chararray,  
    aspect:chararray,
    category:chararray, 
    sentiment:chararray
);

neg_data = FILTER data BY sentiment == 'negative';

neg_group = GROUP neg_data BY aspect;
neg_count = FOREACH neg_group GENERATE 
    group AS aspect, COUNT(neg_data) AS count_n; 
neg_sorted = ORDER neg_count BY $1 DESC;
-- LIMIT kết hợp với ORDER..BY bị lỗi
-- top_neg = LIMIT neg_sorted 1;

STORE pos_sorted INTO '/user/Lab2/output_bai3_positive' USING PigStorage(';');
STORE neg_sorted INTO '/user/Lab2/output_bai3_negative' USING PigStorage(';');