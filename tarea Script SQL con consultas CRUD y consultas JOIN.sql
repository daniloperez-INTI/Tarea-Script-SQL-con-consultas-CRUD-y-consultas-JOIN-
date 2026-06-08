-- TAREA SCRIPT SQL CON CONSULTAS CRUD Y CONSULTAS JOIN  
-- 1 Insertar propietario | Agregar un nuevo propietario
INSERT INTO owners ( first_name, last_name,company_name, email, phone,tax_id, address_line1, address_line2,city, state, country, postal_code )
VALUES ('Danilo', 'Pérez','Resort los Perez', 'danilo.perez@email.com', git status'+50312345678','NA','kilomegro 15',' ruta panoramica','san salvador','san salvadro','el salvador','NA');

-- 2 Insertar alojamiento | Crear alojamiento vinculado
INSERT INTO accommodations (accommodation_id, owner_id, accommodation_type_id, location_id, name,description,max_guests,bedroom_count,bathroom_count, base_price_per_night,currency_code,is_active )
VALUES ('101', '1', '3', '10', 'Resort los Perez','lindos apartamentos con vistas a la montaña','25','10','10', '85.00','$',' true');

-- 3 Huésped y reserva | Registrar huésped y reserva
-- Primero registramos el huésped (guests)
INSERT INTO guests (first_name, last_name,email, phone,date_of_birth,nationality,passport_number,emergency_contact_name,emergency_contact_phone)
VALUES ('Maria','Melara','maria.melara@email.com','+50323456789','30/05/1990','salvadoreña','123456789','Luis Melara','+50333456789');
-- La reserva al huésped y al alojamiento (bookings)
INSERT INTO bookings (booking_id,guest_id, accommodation_id, room_id,booking_status_id,check_in_date,check_out_date,adult_count,child_count,subtotal_amount,total_amount,booking_reference)
VALUES ('1001',' 101', '10','15','1', '2026-07-01', '2026-07-07','1','0','750','750','Juan lopez');

-- 4 Insertar pago | Registrar pago
INSERT INTO payments (payment_id, booking_id,  payment_date, amount,payment_method,payment_status,transaction_reference)
VALUES ('5001','1001', '2026-07-07','750','Credit Card','cancelado','sin cargo');

-- 5 Alojamientos activos | Filtrar activos
SELECT accommodation_id, name, base_price_per_night
FROM accommodations
WHERE is_active = true;

-- 6 Huéspedes por país | Filtrar por nacionalidad
SELECT guest_id, first_name,last_name, nationality
FROM guests
WHERE nationality = 'salvadoreña';

-- 7 Reservas por fechas | Uso de BETWEEN
SELECT booking_id, accommodation_id, check_in_date, check_out_date
FROM bookings
WHERE check_in_date BETWEEN '2026-06-01' AND '2026-07-30';

-- 8 Actualizar precio | Modificar precio
UPDATE accommodations
SET base_price_per_night = 95.00
WHERE accommodation_id = 101;

-- 9 Estado reserva | Actualizar estado
UPDATE bookings
SET booking_status_id = 2 
WHERE booking_id = 1001;


-- 10 Eliminar reseña | DELETE WHERE
DELETE FROM reviews
WHERE review_id = 5;

-- 11 Reservas + huésped | INNER JOIN
SELECT b.booking_id AS booking_id, g.guest_id AS guest_name, b.check_in_date, b.check_out_date
FROM bookings b
INNER JOIN guests g ON b.guest_id = g.guest_id;

-- 12 Alojamiento completo | INNER JOIN múltiple
SELECT a.accommodation_id AS accommodation_id, a.name AS accommodation_name, name AS name, l.city
FROM accommodations a
INNER JOIN owners o ON a.owner_id = o.owner_id
INNER JOIN locations l ON a.location_id = l.location_id;

-- 13 Pagos + reservas | JOIN combinado
SELECT p.payment_id AS payment_id, p.amount, b.booking_id AS booking_id,status_name AS status_name
FROM payments p
INNER JOIN bookings b ON p.booking_id = b.booking_id
INNER JOIN booking_statuses bs ON b.booking_status_id = bs.booking_status_id;


-- 14 Sin reseñas | Incluye nulls
-- (Trae todos los alojamientos, tengan o no calificaciones en la tabla reviews)
SELECT a.accommodation_id AS accommodation_id, a.name AS accommodation_name, description,rating
FROM accommodations a
LEFT JOIN reviews r ON a.accommodation_id = r.accommodation_id;

-- 15 Sin reservas | Filtrar null
-- (Encuentra alojamientos que nunca han recibido reservas)
SELECT a.accommodation_id AS accommodation_id, a.name AS accommodation_name
FROM accommodations a
LEFT JOIN bookings b ON booking_id = b.accommodation_id
WHERE b.accommodation_id IS NULL;

-- 16 Total ingresos | SUM
SELECT SUM(amount) AS total_revenue
FROM payments;

-- 17 Promedio rating | AVG
SELECT AVG(rating) AS average_rating
FROM reviews;

-- 18 Top alojamientos | COUNT + LIMIT
-- (Los 5 alojamientos con mayor volumen de reservas)
SELECT accommodation_id, COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY accommodation_id
ORDER BY total_bookings DESC
LIMIT 5;

-- 19 Más de 3 reservas 
-- (Que han reservado más de 3 veces)
SELECT guest_id, COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY guest_id
HAVING COUNT(guest_id) > 3;

-- 20 Alojamiento más caro 
SELECT accommodation_id, name, base_price_per_night
FROM accommodations
WHERE base_price_per_night = (SELECT MAX(base_price_per_night) FROM accommodations);