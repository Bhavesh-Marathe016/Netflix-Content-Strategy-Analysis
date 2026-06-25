use netflix_data;
truncate netflix_titles;
 LOAD DATA LOCAL INFILE 'D:\Data analysis\mysql\Netflix data analysis\netflix_titles.csv'
 INTO TABLE netflix_titles
CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' 
 ENCLOSED BY '"'           
LINES TERMINATED BY '\r\n'  
 IGNORE 1 ROWS;
