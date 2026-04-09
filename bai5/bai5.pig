data = LOAD '/user/Lab2/output_bai1' USING PigStorage(';') AS (
    word:chararray, 
    aspect:chararray, 
    category:chararray, 
    sentiment:chararray
);

grouped_data = GROUP data BY (category, word);

word_counts = FOREACH grouped_data GENERATE 
    FLATTEN(group) AS (category, word), 
    COUNT(data) AS occurrence;

nested_data = GROUP word_counts BY category;
top_5_related = FOREACH nested_data {
    sorted = ORDER word_counts BY occurrence DESC;
    top_limit = LIMIT sorted 5;
    GENERATE FLATTEN(top_limit);
};

STORE top_5_related INTO '/user/Lab2/output_bai5' USING PigStorage(';');