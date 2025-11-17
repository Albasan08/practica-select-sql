-- PRIMERA PARTE --
-- Ejercicio 1: Obten los clientes de Brazil --
SELECT  firstname, lastname, country FROM customers WHERE country = 'Brazil'

-- Ejercicio 2: Obten los empleados que son agentes de ventas --
SELECT firstname, lastname, title FROM employees WHERE title = 'Sales Support Agent'

-- Ejercicio 3: Obten las canciones de 'AC/DC' --
SELECT name FROM tracks WHERE composer = '%AC/DC%' -- Por si hay canciones en las que colaboran --

-- Ejercicio 4: Obten los campos de clientes que no sean de USA: Nombre completo, ID, País --
SELECT customerid, firstname, lastname, country FROM customers where country != 'USA' -- Se puede usar WHERE NOT o <> como operador de desigualdad <>

-- Ejercicio 5: Obten los empleados que son agentes de ventas: Nombre completo, dirección (Ciudad, Estado, País) y email --
SELECT firstname || ' ' || lastname AS nombre_completo , city || ' ' || state || ' ' ||  country as direccion_completa, email FROM employees WHERE title = 'Sales Support Agent' -- Para crear una nueva columna con datos de 2 columnas --

-- Ejercicio 6: Obten una lista con los países no repetidos a los que se han emitido facturas --
SELECT DISTINCT billingcountry FROM invoices

-- Ejercicio 7: Obtén una lista con los estados de USA no repetidos de donde son los clientes y cuántos clientes en cada uno --
SELECT DISTINCT state, COUNT(*) as clientes_totales 
FROM customers 
WHERE country = 'USA'
GROUP BY state

-- Ejercicio 8 Cuántos artículos tiene la factura 37 --
SELECT COUNT (invoicelineid) FROM invoice_items WHERE invoiceid = 37

-- Ejercicio 9: Cuántas canciones tiene AC/DC --
SELECT COUNT(*) as canciones_totales FROM tracks WHERE composer = 'AC/DC'

-- Ejercicio 10: Cuántos artículos tiene cada factura -- 
SELECT COUNT(quantity), invoiceid from invoice_items

-- Ejercicio 11: Cuántas facturas hay de cada país --
SELECT DISTINCT billingcountry, COUNT(*) as facturas_totales 
FROM invoices 
GROUP BY billingcountry

-- Ejercicio 12: Cuántas facturas ha habido en 2009 y 2011
-- 2009 --
SELECT invoiceid, COUNT(invoiceid) as facturas_totales 
FROM invoices 
WHERE invoicedate BETWEEN '2009-01-01' AND '2009-12-31'
-- 2011 --
SELECT COUNT(invoiceid) as facturas_totales 
FROM invoices 
WHERE invoicedate BETWEEN '2011-01-01' AND '2011-12-31'

-- Ejercicio 13: Cuántas facturas ha habido entre 2009 y 2011 --
SELECT COUNT(invoiceid) as facturas_totales 
FROM invoices 
WHERE invoicedate BETWEEN '2009-01-01' AND '2011-12-31'
-- REVISAR DEBERÍAN ESTAR JUNTAS --

-- Ejercicio 14: Cuántos clientes hay de España y de Brasil --
-- Spain --
SELECT COUNT(customerid) as clientes_totales FROM customers WHERE country = 'Spain'
-- Brazil --
SELECT COUNT(customerid) as clientes_totales FROM customers WHERE country = 'Brazil'

-- Ejercicio 15: Obtén las canciones que su título empiza por 'You' --
SELECT name from tracks where name LIKE 'You%'


-- SEGUNDA PARTE --
-- Ejercicio 1: Facturas de clientes de Brasil, nombre de cliente, id de factura, fecha de la factura y el país de la factura
SELECT invoices.invoiceid, invoices.invoiceDate, invoices.billingcountry, customers.firstname
from invoices 
INNER JOIN customers ON customers.CustomerId = invoices.customerid
WHERE invoices.billingcountry = 'Brazil' 

-- Ejercicio 2: Obtén cada factura asociada a cada agente de ventas con su nombre completo
SELECT invoices.InvoiceId, employees.EmployeeId
from invoices
INNER JOIN customers ON invoices.CustomerId = customers.CustomerId
INNER JOIN employees ON customers.SupportRepId = employees.EmployeeId

-- Ejercicio 3: Obtén el nombre del cliente, el país, el nombre del agente y el total
SELECT customers.FirstName as nombre_cliente, customers.Country, employees.FirstName as nombre_empleado, SUM(invoices.Total)
from customers
INNER JOIN employees ON customers.SupportRepId = employees.EmployeeId
INNER JOIN invoices ON customers.CustomerId = invoices.CustomerId
GROUP BY invoices.InvoiceId

-- Ejercicio 4: Obtén cada artículo de la factura con el nombre de la canción --
select invoices.InvoiceId, tracks.name
from invoice_items
INNER JOIN invoices ON invoice_items.invoiceid = invoices.InvoiceId
INNER JOIN tracks ON invoice_items.TrackId = tracks.TrackId

-- Ejercicio 5: Muestra todas las canciones con su nombre, formato, álbum y género --
select tracks.name as nombre_cancion, media_types.name as formato_cancion, genres.name as genero_cancion
from tracks
INNER JOIN media_types ON tracks.MediaTypeId = media_types.MediaTypeId
INNER JOIN albums ON tracks.AlbumId = albums.AlbumId
INNER JOIN genres ON tracks.GenreId = genres.GenreId

-- Ejercicio 6: Cuántas canciones hay en cada playlist --
select playlists.Name, COUNT(playlist_track.TrackId) as canciones_totales
from playlists
INNER JOIN playlist_track ON playlist_track.PlaylistId = playlists.PlaylistId
GROUP by playlist_track.PlaylistId

-- Ejercicio 7: Cuánto ha vendido cada empleado -- 
select employees.EmployeeId, SUM(invoices.Total) as importe_total
from invoices
INNER JOIN customers ON invoices.CustomerId = customers.CustomerId
INNER JOIN employees ON customers.SupportRepId = employees.EmployeeId
GROUP BY employees.EmployeeId

-- Ejercicio 8: ¿Quién ha sido el agente de ventas que más ha vendido en 2009?

-- Ejercicio 9: ¿Cuáles son los 3 grupos que más han vendido?