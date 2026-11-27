# Tema 4 · Prácticas de SQL

Soluciones de las tres prácticas SQL del Tema 4 (Título Superior en Data Science, curso 2026/27). La Práctica 1 está escrita en MySQL. Las Prácticas 2 y 3 se ejecutan sobre la base de datos de clase `moviebig.db` (tabla `movies`) y solo usan funciones estándar, así que funcionan en SQLite y en MySQL.

## Estructura

```
.
├── practica1/practica1_paraizoo.sql   # DDL y DML: tabla ParaiZooHuesped e inserciones (ej. 1-5)
├── practica2/practica2_movies.sql     # SELECT con funciones de texto, fecha y números (ej. 1-10)
├── practica3/practica3_movies.sql     # ORDER BY, IN, BETWEEN, OR, COALESCE... (ej. 1-6)
└── uso_IA.md                          # Declaración de uso de IA
```

## Cómo ejecutarlo

- **Práctica 1:** crea la base de datos `paraizoo` y la tabla desde cero, así que se puede ejecutar entera.
- **Prácticas 2 y 3:** se ejecutan sobre `moviebig.db`. Las 16 consultas se han probado contra esa base de datos.

## Supuestos

- **Práctica 1:** Parches nació el 20/09/2017, porque el 13/09/2019 le faltaban 7 días para cumplir 2 años. Las cantidades en gramos se guardan en kg (250 g = 0,25 kg). La fecha de nacimiento de Fresa y Nilo se deja en `NULL` porque no se conoce su edad.
- **Práctica 3, ejercicio 3:** en `moviebig.db`, `release_date` solo guarda la fecha, sin hora. Por eso salen todas las películas japonesas con hora 00:00. La consulta filtraría bien si la columna incluyera la hora.
- **Práctica 3, ejercicio 6:** los países están en inglés en la base de datos, así que se busca "España" y también "Spain".
