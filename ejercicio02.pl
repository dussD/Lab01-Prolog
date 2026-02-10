vuelo(bogota, medellin).
vuelo(medellin, cartagena).
vuelo(cali, bogota).
vuelo(bogota, cartagena).
vuelo(manizales, cartagena).
vuelo(medellin, barranquilla).
vuelo(pasto, bogota).
vuelo(bogota, pasto).

escala(O,D) :-
    vuelo(O,X),
    vuelo(X,D),
    O \= D.

viaje(O,D) :- vuelo(O,D).
viaje(O,D) :- escala(O,D).

destinos(C,L) :-
    findall(D, vuelo(C,D), L).

perro(firulais).
perro(bruno).
perro(max).
gato(misu).
gato(luna).
gato(chanel).
gato(orion).
ave(piolin).

dueno(ana,firulais).
dueno(ana,misu).
dueno(luis,luna).
dueno(luis,orion).
dueno(luis,firulais).
dueno(maria,piolin).
dueno(julia,chanel).
dueno(pedro,bruno).

tiene_perro(P) :- dueno(P,M), perro(M).
tiene_gato(P) :- dueno(P,M), gato(M).

tiene_multiples_mascotas(P) :-
    dueno(P,M1),
    dueno(P,M2),
    M1 \= M2.

tipo(M,perro) :- perro(M).
tipo(M,gato) :- gato(M).
tipo(M,ave) :- ave(M).

tiene_multiples_tipos(P) :-
    dueno(P,M1),
    dueno(P,M2),
    tipo(M1,T1),
    tipo(M2,T2),
    T1 \= T2.

amante_animales(P) :-
    tiene_perro(P),
    tiene_gato(P).

mascota_compartida(P1,P2) :-
    dueno(P1,M),
    dueno(P2,M),
    P1 \= P2.

tipo_mascota(P,T) :-
    dueno(P,M),
    tipo(M,T).