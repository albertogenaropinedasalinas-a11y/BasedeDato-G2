# Diccionario de datos de la Base de Datos Control Escolar

1. Indormacion General



---

### Tabla 2: 4 columnas y 2 filas

| Columna 1 | Columna 2 | Columna 3 | Columna 4 |
| :--- | :--- | :--- | :--- |
| Fila 1, Dato 1 | Fila 1, Dato 2 | Fila 1, Dato 3 | Fila 1, Dato 4 |
| Fila 2, Dato 1 | Fila 2, Dato 2 | Fila 2, Dato 3 | Fila 2, Dato 4 |

---

### Tabla 3: 2 columnas y 2 filas

| Elemento | Valor |
| :--- | :--- |
| Proyecro | Control Escolar |
| Vercion | 1.0 |
| Fecha | Junio 2026 |
| Elavoro | Alberto Genaro Pineda Salinas  |
| SGBD | SQLSERVER  |


2. Descripcion de la Base de Datos

El sistema de Datos Administra

- Carrera
- Alumno 
- Profesor
- Materia
- Grupo
- Inscripcion

Permite controlar la oferta academica y la inscripcion de estudiantes

3. Catalogo de Restricciones Utilizadas 

| catalogo | Significado |
| :--- | :--- |
| PK| Primary key |
| FK | Foreign key |
| NN | Not Null |
| UQ | Unique |
| AI | Autoincrement o identity |
| CK | Check |
| DF | Default |

4. Diccionario de datos
**Tabla:** _Carrera_
**DEscripcion **

Almacena las carreras ofertadas por la universidad 
### Tabla 1: 5 columnas y 2 filas

| Campo | Tipo | Longitud | Restricciones | Descripcion |
| :--- | :--- | :--- | :--- | :--- |
| id_Carrera | INT | - | PK, AI, NN | Identificador Unico de La Carrera |
| nombre | VARCHAR(100) | 100 | UQ,NN  | Nombre de la Carrera |
| duracion_cuatrimestre | INT | - | NN, CK (>0)  | Duracion en cruatrimestre |

---
 |**Tabla:** _Alumno_
**DEscripcion **

Almacena las Informacion de los estudianrtes
### Tabla 1: 5 columnas y 2 filas

| Campo | Tipo | Longitud | Restricciones | Descripcion |
| :--- | :--- | :--- | :--- | :--- |
| id_Alumno | INT | - | PK, AI, NN | Identificador del Alumno |
| matricula | VARCHAR | 10 | UQ,NN  | Matricula institucional |
| Nombre | VARCHAR | 50 | NN  | Nombre del alumno|
| apellidopaterno | VARCHAR | 50 | NN  | Apellido paterno|
| apellidomaterno | VARCHAR | 50 | NULL  | Apellido materno|
| correo | VARCHAR | 100 | UQ, NULL  | Correo Institucional|
| fecha_nacimiento | DATE | - | NN  | Fecha Nacimiento|
| id_carrera | INT | - | FK, NN  | Carrera que pertenece |


---
 TODO: Documentar las siguientes tablas 

 5. Relaciones en la base de datos 

 | Relacion | Cardinalidad | DEscripcion |
| :--- | :--- | :--- | 
| Carrera -> Alumno | 1:N| Una carrera tiene muchos alumnos |
| Carrera -> Materia | 1:N| Una carrera tiene muchas materias |
| Profesor -> Grupo | 1:N| Una profesor puede impartir muchos grupos |
| Materia -> Grupo | 1:N| Una materia puede abrirse para barios grupos |
| Alumno -> Inscripcion | 1:N| Una alumno puede tener varias inscripciones |
| Grupo -> Inscripcion | 1:N| Una grupo puede tener muchos alumnos |

6. Matriz de claves Foraneas
 | Tabla  | Campo FK| Referencia |
| :--- | :--- | :---|
|Alumno | id_carrera| carrera(id_carrera)|
|  Materia | id_carrera| carrera(id_carrera) |
|  Grupo | id_profesor| Profesor(id_profesor) |
|  Grupo | id_matertia| Materia(id_materia) |
|  Inscripcion | id_alumno| Alumno(id_alumno) |
|  Inscripcion | id_grupo| grupo(id_grupo) |

7. Integridad Referencial
 | Clave  | Regla|
| :--- | :--- | 
| IR-01| No puede registrar un alumno con carrera inexistente|
|  IR-02|No se puede crear un grupo para una carrera in existente|
|  IR-02|No se puede crear un grupo para una profesor inexistente| 

8. Reglas del negocio
| Clave  | Regla|
| :--- | :--- | 
| IR-01| Un alumno pertenece a una sola carrera|
|  IR-02|Una carrera puede tener muchos alunmos|
|  IR-03| Una carrera puede tener muchas materias|
|  IR-04|Un profesor puede impartir varios grupos| 
 
 
 9. Diagrama Relacional

img ../../