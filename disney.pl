% --- BASE DE CONOCIMIENTOS: PERSONAJES DE DISNEY ---

% --- 1. Mickey Mouse ---
personaje(mickey).
es_especie(mickey, raton).
es_genero(mickey, masculino).
usa_prenda(mickey, pantalones_rojos).
usa_prenda(mickey, guantes_blancos).
es_pareja_de(mickey, minnie).
es_amigo_de(mickey, donald).
es_amigo_de(mickey, goofy).
es_mascota_de(mickey, pluto).

% --- 2. Donald Duck ---
personaje(donald).
es_especie(donald, pato).
es_genero(donald, masculino).
usa_prenda(donald, traje_marinero).
usa_prenda(donald, gorro_marinero).
no_usa_prenda(donald, pantalones).
es_pareja_de(donald, daisy).
es_amigo_de(donald, mickey).
es_tio_de(donald, hugo_paco_y_luis).

% --- 3. Elsa ---
personaje(elsa).
es_especie(elsa, humana).
es_genero(elsa, femenino).
es_de_pelicula(elsa, frozen).
es_reina_de(elsa, arendelle).
tiene_poder(elsa, hielo_y_nieve).
es_hermana_de(elsa, anna).
canto_cancion(elsa, let_it_go).

% --- 4. Simba ---
personaje(simba).
es_especie(simba, leon).
es_genero(simba, masculino).
es_de_pelicula(simba, el_rey_leon).
es_hijo_de(simba, mufasa).
es_amigo_de(simba, timon).
es_amigo_de(simba, pumba).
es_rey_de(simba, las_tierras_del_reino).
vive_filosofia(simba, hakuna_matata).

% --- 5. Stitch ---
personaje(stitch).
es_especie(stitch, alienigena).
es_genero(stitch, masculino).
es_de_pelicula(stitch, lilo_y_stitch).
es_experimento(stitch, 626).
es_color(stitch, azul).
es_amigo_de(stitch, lilo).
tiene_habilidad(stitch, super_fuerza).
tiene_habilidad(stitch, puede_escalar_paredes).

% --- REGLAS DE CONSULTA ---

identificar(Personaje, []) :- 
    personaje(Personaje). % Caso base: si la lista de rasgos está vacía, cualquier personaje es válido.

identificar(Personaje, [Rasgo | RestoRasgos]) :-
    call(Rasgo, Personaje), % Llama al predicado 
    identificar(Personaje, RestoRasgos).

% Regla para ver si dos personajes son amigos
son_amigos(X, Y) :- es_amigo_de(X, Y).
son_amigos(X, Y) :- es_amigo_de(Y, X).

% Regla para encontrar personajes de la misma película
comparten_pelicula(X, Y) :-
    es_de_pelicula(X, Pelicula),
    es_de_pelicula(Y, Pelicula),
    X \= Y. % Asegura que no sea el mismo personaje
