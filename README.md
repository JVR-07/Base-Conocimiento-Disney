# Base de Conocimientos: Personajes de Disney en Prolog
![Wallpaper](https://raw.githubusercontent.com/JVR-07/College-Projects/refs/heads/main/Resource/wallpaper_itt.png)
  
**Institución:** Instituto Tecnológico de Tijuana
  
**Materia:** Programación Lógica y Funcional
  
**Profesor:** Diego Saúl Vásquez Rios
  
**Alumno:** Machado Sanchez Javier

**Número de Control:** 22211600

**Fecha:** 13 de Noviembre del 2025

## Descripción
Este proyecto es una sencilla base de conocimientos implementada en Prolog. Su objetivo es almacenar **hechos** (facts) sobre 5 personajes de Disney y definir **reglas** (rules) para inferir información y relaciones entre ellos.
## Archivo Principal
**`disney.pl`:** Contiene todos los hechos y reglas de la base de conocimientos.
## Hechos: La Base de Datos de Personajes
Los hechos son las piezas fundamentales de información que Prolog da por verdaderas. La base de datos se compone de los siguientes predicados para cada personaje:
- **`personaje(Nombre)`:** Define que el nombre es un personaje
- **`es_especie(Nombre, Especie)`**
- **`es_genero(Nombre, Genero)`**
- **`usa_prenda(Nombre, Prenda)`**
- **`es_de_pelicula(Nombre, Pelicula)`**
- **`es_amigo_de(Nombre, Amigo)`**
- ...y otros hechos específicos para cada uno.

1. **Mickey Mouse**
    - **Especie:** Ratón
    - **Prendas:** Pantalones rojos, guantes blancos
    - **Relaciones:** Pareja de Minnie, amigo de Donald y Goofy, dueño de Pluto.

2. **Donald Duck**
    - **Especie:** Pato
    - **Prendas:** Traje de marinero, gorro de marinero
    - **Dato:** No usa pantalones
    - **Relaciones:** Pareja de Daisy, amigo de Mickey, tío de Hugo, Paco y Luis.

3. **Elsa**
    - **Especie:** Humana
    - **Película:** Frozen
    - **Rol:** Reina de Arendelle
    - **Habilidades:** Poderes de hielo y nieve
    - **Relaciones:** Hermana de Anna.
    - **Dato:** Cantó "Let It Go" (Libre Soy).

4. **Simba**
    - **Especie:** León
    - **Película:** El Rey León
    - **Rol:** Rey de las Tierras del Reino
    - **Filosofía:** Hakuna Matata
    - **Relaciones:** Hijo de Mufasa, amigo de Timón y Pumba.

5. **Stitch**
    - **Especie:** Alienígena
    - **Película:** Lilo y Stitch
    - **Identificador:** Experimento 626
    - **Color:** Azul
    - **Habilidades:** Súper fuerza, puede escalar paredes
    - **Relaciones:** Amigo de Lilo.
## Reglas: Inferencia y Consultas Complejas
Las reglas nos permiten hacer preguntas más complejas y definir relaciones que no están explícitamente escritas como hechos.

---
```
identificar(Personaje, ListaDeRasgos)
```
Permite encontrar un personaje que cumpla con una lista dinámica de rasgos. Es la regla más flexible para hacer consultas.
```prolog
% Caso base: una lista vacía de rasgos es verdadera para cualquier personaje
identificar(Personaje, []) :- 
    personaje(Personaje).

% Caso recursivo:
identificar(Personaje, [Rasgo | RestoRasgos]) :-
    call(Rasgo, Personaje), % Llama al predicado (ej. es_especie(Personaje, raton))
    identificar(Personaje, RestoRasgos).
```
- **Uso:** `?- identificar(P, [es_especie(leon), es_hijo_de(mufasa)]).`
- **Respuesta:** `P = simba.`
---
```
son_amigos(X, Y)
```
Verifica si dos personajes son amigos, sin importar en qué dirección se definió el hecho `es_amigo_de`.
```prolog
son_amigos(X, Y) :- es_amigo_de(X, Y).
son_amigos(X, Y) :- es_amigo_de(Y, X).
```
- **Uso:** `?- son_amigos(mickey, donald).`
- **Respuesta:** `true.`
---
```
comparten_pelicula(X, Y)
```
Encuentra dos personajes (distintos) que pertenezcan a la misma película.
```prolog
comparten_pelicula(X, Y) :-
    es_de_pelicula(X, Pelicula),
    es_de_pelicula(Y, Pelicula),
    X \= Y. % X no es igual a Y
```
- **Uso:** `?- comparten_pelicula(elsa, Y).`
- **Respuesta:** `false.` (Ya que no hay otro personaje de 'Frozen' en la BBDD).
## Modo de Uso (SWI-Prolog)
1. **Guardar el archivo:** Asegúrate de que la base de conocimientos esté guardada como `disney.pl`.
2. **Iniciar SWI-Prolog:** Abre tu terminal y navega al directorio donde guardaste el archivo.
   - Opción A: Inicia swipl y carga el archivo:
    ```bash
    swipl
    ```
    Luego, dentro de Prolog (en el prompt `?-`):
    ```bash
    consult('disney.pl').
    ```
    - Opción B: Carga el archivo al iniciar swipl:
    ```bash
    swipl -s disney.pl
    ```
3. **Realizar Consultas:** Escribe tus preguntas en el prompt `?-` y termínalas siempre con un punto (`.`).