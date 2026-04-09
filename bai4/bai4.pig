data = LOAD '/user/Lab2/output_bai1' USING PigStorage(';') AS (
    word:chararray, 
    aspect:chararray, 
    category:chararray, 
    sentiment:chararray
);

pos_data = FILTER data BY sentiment == 'positive';
neg_data = FILTER data BY sentiment == 'negative';


pos_grouped = GROUP pos_data BY (category, word);

pos_counts = FOREACH pos_grouped GENERATE 
    FLATTEN(group) AS (category, word), 
    COUNT(pos_data) AS occurrence;

pos_nested = GROUP pos_counts BY category;
top_5_pos = FOREACH pos_nested {
    sorted = ORDER pos_counts BY occurrence DESC;
    top_limit = LIMIT sorted 5;
    GENERATE FLATTEN(top_limit);
};

neg_grouped = GROUP neg_data BY (category, word);

neg_counts = FOREACH neg_grouped GENERATE 
    FLATTEN(group) AS (category, word), 
    COUNT(neg_data) AS occurrence;

neg_nested = GROUP neg_counts BY category;
top_5_neg = FOREACH neg_nested {
    sorted = ORDER neg_counts BY occurrence DESC;
    top_limit = LIMIT sorted 5;
    GENERATE FLATTEN(top_limit);
};

STORE top_5_pos INTO '/user/Lab2/output_bai4_pos' USING PigStorage(';');
STORE top_5_neg INTO '/user/Lab2/output_bai4_neg' USING PigStorage(';');