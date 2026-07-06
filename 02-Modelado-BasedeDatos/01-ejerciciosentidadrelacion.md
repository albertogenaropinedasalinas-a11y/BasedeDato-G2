# Ejercicios del modelo entidad relacion E-R
 ## Ejercicio 1:1
 Un hospital registra informacion de sus pacientes :
 > De cada paciente se almacena:
 - E numero del paciente que lo identifica 
 - El nombre del paciente 
 - FEcha de nacimiento 
 > De cada expediente medico se almacena 
 - numero de expediente 
 - fecha de apertura
 - tipo de sangre
 > REgrlas del negocio 
 1.- Cada paciente deve tenr exactamente  
 un expediente medico 
 2.- Cada expediente medico pertenece a un unico
 paciente
 3.- No puede existir un expediente sin paciente
 4.- No puede existeir un paciente sin expediente 
 > Que se deve realizar 
 - Identificar las entidades 
 - identidficar los atrivbutos
 - Identificar las reaciones 
 - Determinar la cardinalidad
 - Determinar la poarticipacion de cada entidad

![Ejemplo1](../img/ER/{3D6EE2D2-5B62-4D03-8D9F-0F27BCA2810E}.png)
 ![Ejemplo1](../img/ER/0.1.jpeg)




## Ejercicio 2
 Una Univercidad administra profesores
y cursos 
> De cada profesor se almacena 
- Numero de profesor
- -Nombre
- Especialidad
> DE cada **curso** se almacena
- Numero de curso
- Nombre de curso
- Creditos

> Reglas del negocio 
1. Un Profesor puede impartir varios cursos
2. Un curso solamente puede ser impartidopor un profesor
3. Puede existir un profesor que actualmente no imparta curso
4. Todo curso deve estar asignado a un profesor

![Ejemplo2](../img/ER/0.02.jpeg)
![Ejemplo2](../img/ER/image-1.png)



## Ejercicio 3

Una escuela administra alumnos y materias 
> De cada alumno  se almacena 
- Matricula
- Nombre 
- Semestre

> De cada **Materia** se almacena

-Clave de lla materia
- Nombre de la materia
- Creditos

> Reglas del negocio 
 
 1. Un  alumno puede inscribirse en varias materias
 2. una materia puede tener muchos alumnos inscritos
 3. Puede existir una materia sin alumnos
 4. Todo alumno deve estar inscrito en lamenos una materia
 5. DE cada inscripcion se decea almacenar:
    - Fecha de inscripcion
    - Calificacion final
    Nota: a la relacion nombrarla **INSCRIE

![Ejemplo3](../img/ER/ejercio3.jpeg)
![Ejemplo3](../img/ER/image-7.png)



## Ejercio 4
Una empresa dedicda a las venteas al por mayor necesita registrar lo siguiente

> Para los clientes :
- Numero de cliente
- Nombre (el cual es persona moral)

> Pedidos 
- Numero de pedido
- Fecha de pedido

>Producto
 
 - Numero de producto
 - Nombre
 - Precio

 > Reglas del producto
1. Un cliente puede realizar muchos productos
2. Un pedido pertenece a un solo cliente
3. Un pedido contiene vrios productos
4. Un  producto puede aparecer en muchos pedidos
5. Un pedido deve contener al menos un producto
6. Unproducto puede no haver sid vendido 
7. El detalle de l pedido no existe sin pedido
8. El detalle de pedido no existe sin productoo
9. El detalle almacena la cantidad vendida y el precio de venta 

![Ejemplo4](../img/ER/{0B864996-7EFC-4C48-A7DA-AA7E19CF8E89}.png)
![Ejemplo4](../img/ER/image-2.png)



## Ejercicio 5
1. The company is organized into departments. Each department has a unique name, a 
unique number, and a particular employee who manages the department.We keep track 
of the start date when that employee began managing the department. A department 
may have several locations. 
2. A department controls a number of projects, each of which has a unique name, a unique 
number, and a single location. 
3. We store each employee's name, Social Security number, address, salary, sex (gender), 
and birth date. An employee is assigned to one department, but may work on several 
projects, which are not necessarily controlled by the same department. We keep track of 
the current number of hours per week that an employee works on each project. We also 
keep track of the direct supervisor of each employee (who is another employee). 
4. We want to keep track of the dependents of each employee for insurance purposes.We 
keep each dependent's first name, sex, birth date, and relationship to the employee. 
![Ejemplo5](../img/ER/{7AFCFA29-90E8-4B0C-A0B0-8A30B7AEF34D}.png)
![Ejemplo5](../img/ER/ejecicio5.jpeg)
![Ejemplo5](../img/ER/ejercicio5.2.jpeg)
## Ejercicio 6
![Ejemplo6](../img/ER/ejercio6.jpeg)
![Ejemplo6](../img/ER/ejercicio6.jpeg)