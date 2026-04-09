data = LOAD '/user/Lab2/data/hotel-review.csv' USING PigStorage(';') AS (
    id:int, 
    review:chararray,  
    aspect:chararray,
    category:chararray, 
    sentiment:chararray);

stopwords = LOAD '/user/Lab2/data/stopwords.txt' USING PigStorage() AS (sw:chararray);

data = FOREACH data GENERATE
    LOWER(review) AS review,
    aspect,
    category,
    sentiment;

data = FOREACH data GENERATE
    REPLACE(review, '[,.&@!%+/\\\\:?><*\']','') AS review,
    aspect,
    category,
    sentiment;

data = FOREACH data GENERATE
    REPLACE(review, '[0-9]+','') AS review,
    aspect,
    category,
    sentiment;

data = FOREACH data GENERATE
    REPLACE(review, '[-^]',' ') AS review,
    aspect,
    category,
    sentiment;

data = FILTER data BY NOT review IS NULL;
data = FILTER data BY NOT review == '';

words = FOREACH data GENERATE
    FLATTEN(TOKENIZE(review)) AS word,
    aspect,
    category,
    sentiment;

joined_words = JOIN words BY word LEFT OUTER, stopwords BY sw;
no_stopwords = FILTER joined_words BY stopwords::sw IS NULL;

final_result = FOREACH no_stopwords GENERATE 
    words::word AS word, 
    words::aspect AS aspect, 
    words::category AS category, 
    words::sentiment AS sentiment;

STORE final_result INTO '/user/Lab2/output_bai1' USING PigStorage(';');