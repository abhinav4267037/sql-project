                         EASY MODE
Q1: who is the senior most employee based on job title?


select * from employee
ORDER BY levels desc
limit 1

Q2: which country have the most invoices?

select COUNT(*) as c, billing_country
from invoice
group by billing_country
order by c desc

Q3: what are top 3 values of total invoice

select total from invoice
order by total desc
limit 3

Q4: which city has the best customers? we would like to throw a promotional music festival in the city we made the most money. write a query that returns one city that has highest sum of invoice totals. Return both the city name & sum of all invoice totals

select SUM(total) as invoice_total, billing_city from invoice
group by billing_city
order by invoice_total desc


Q5: who is the best customer? The customer who has spent the most money will be declared the best customer.Write a query that returns the person who has spent the most money.


select customer.customer_id, customer.first_name, customer.last_name, SUM(invoice.total) as total
from customer
JOIN invoice ON customer.customer_id = invoice.customer_id
GROUP BY customer.customer_id
order by total desc
limit 1

						 MODERATE MODE

Q1: Write a query to return the email, first name, last name, and genre of all rock music listener. Return your list ordered alphabetically by email starting with A.

SELECT DISTINCT email, first_name, last_name from customer 
JOIN invoice ON customer.customer_id = invoice.customer_id
JOIN invoice_line ON invoice.invoice_id = invoice_line.invoice_id
WHERE track_id IN(
SELECT track_id FROM track
JOIN genre ON track.genre_id = genre.genre_id
WHERE genre.name LIKE 'Rock'
)
ORDER BY email;


Q2: Lets invite the artist who have written the most rock music in our dataset. Write a query that returns the artist name and total track count of the top rock bands.

SELECT artist.artist_id, artist.name,COUNT(artist.artist_id) AS number_of_songs
FROM track
JOIN album ON album.album_id = track.album_id
JOIN artist ON artist.artist_id = album.artist_id
JOIN genre ON genre.genre_id = track.genre_id
WHERE genre.name LIKE 'Rock'
GROUP BY artist.artist_id
ORDER BY number_of_songs DESC
LIMIT 10;
)

Q3: Return all the track names that have song length longer than the average song length. Return the name and milliseconds for each track ordered by the song length with the longest songs listed first.


SELECT name,milliseconds FROM track
where milliseconds >  (


       SELECT AVG(milliseconds) AS avg_track_length
	   FROM track
	   )
ORDER BY milliseconds DESC;


                                 ADVANCE MODE


Q1:We want to find out the most popular music genre for each country. We determine the most popular genre as the genre with the highest amount of purchases. Write a query that returns the each country along with the top genre. for countries where the maximum number of purchases shared return all genres.



with popular_genre AS
(
SELECT COUNT(invoice_line.quantity) AS purchases, customer.country, genre.name, genre.genre_id,
ROW_NUMBER() OVER (PARTITION BY customer.country ORDER BY COUNT(invoice_line.quantity) DESC ) AS RowNo

FROM invoice_line
JOIN invoice ON invoice.invoice_id = invoice_line.invoice_id
JOIN customer ON customer.customer_id = invoice.customer_id
JOIN track ON track.track_id = invoice_line.track_id
JOIN genre ON genre.genre_id = track.genre_id
GROUP BY 2,3,4
ORDER  BY 2 ASC , 1 DESC 
)
SELECT * FROM popular_genre WHERE RowNo  <= 1




Q2:Write a query that determines the customer that has spent the most on music for each country. Write a query that returns the country along with the top customer and how much they spent. For countries where the top amount spent is shared, provide all the customers who spent this amount.



WITH customer_with_country AS(
SELECT customer.customer_id, first_name,last_name,billing_country,SUM(total) AS total_spending,
ROW NUMBER()OVER(PARTITION BY billing_country ORDER BY total_spending DESC) AS RowNO
FROM invoice
JOIN customer ON customer.customer_id = invoice.customer_id
GROUP BY 1,2,3,4
ORDER BY 4 ASC, 5 DESC),
SELECT * FROM customer_with_country WHERE RowNo   <=1


