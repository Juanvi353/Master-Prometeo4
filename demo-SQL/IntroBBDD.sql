/* 1. Escribe una consulta
que recupere los vuelos
(flights) y su identificador
que figuren con status On Time */

SELECT
    flight_id,
    flight_no,
    status
FROM flights
WHERE status = 'On time';

/* 2. Escribe una consulta 
que extraiga todas las 
columnas de la tabla 
bookings y refleje todas las 
reservas que han supuesto 
una cantidad total mayor 
a 1.000.000 (Unidades 
monetarias). */

SELECT
    *
FROM bookings
WHERE total_amount > 1000000;

/* 3. Escribe una consulta 
que extraiga todas las 
columnas de los datos de 
los modelos de aviones 
disponibles (aircraft_data). 
Puede que os aparezca en 
alguna actualización como 
"aircrafts_data", revisad 
las tablas y elegid 
la que corresponda. */

SELECT
    *
FROM aircraft_data;

/* 4. Con el resultado 
anterior visualizado 
previamente, escribe una 
consulta que extraiga los 
identificadores de vuelo que 
han volado con un Boeing 737. 
(Código Modelo Avión = 733) */

SELECT
    f.flight_id,
    f.flight_no,
    a.model_code
FROM flights f
JOIN aircraft_data a ON f.aircraft_code = a.aircraft_code
WHERE a.model_code = 733;

/* 5.  Escribe una consulta 
que te muestre la información 
detallada de los tickets 
que han comprado las personas 
que se llaman Irina. */

SELECT
    t.*
FROM tickets t
JOIN passengers p ON t.passenger_id = p.passenger_id
WHERE p.first_name = 'Irina';