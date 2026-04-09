data = LOAD '/user/Lab2/output_bai1' USING PigStorage(';') AS (
    word:chararray, 
    category:chararray, -- Em bị nhầm chỗ này ạ
    aspect:chararray, 
    sentiment:chararray
);

-- count 
group_word = GROUP data BY word;

word_counts = FOREACH group_word GENERATE 
    group AS word, 
    COUNT(data) AS total;

freq_words = FILTER word_counts BY total > 500;
freq_words_sorted = ORDER freq_words BY total DESC;

--Category
group_category = GROUP data BY category;

count_category = FOREACH group_category GENERATE 
    group AS category_name, 
    COUNT(data) AS count_result;

--Aspect
group_aspect = GROUP data BY aspect;

count_aspect = FOREACH group_aspect GENERATE 
    group AS aspect_name, 
    COUNT(data) AS count_result;


DUMP freq_words_sorted;
DUMP count_category;
DUMP count_aspect;

STORE freq_words_sorted INTO '/user/Lab2/output_bai2_words' USING PigStorage(';');
STORE count_category INTO '/user/Lab2/output_bai2_category' USING PigStorage(';');
STORE count_aspect INTO '/user/Lab2/output_bai2_aspect' USING PigStorage(';');