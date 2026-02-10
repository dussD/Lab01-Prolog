color(rojo).
color(azul).
color(amarillo).
color(verde).

ady(X,Y) :- X \= Y.

mapa(A,B,C,D,E) :-
    ady(A,B), ady(A,D), ady(A,E),
    ady(B,C), ady(B,D), ady(B,E),
    ady(C,D), ady(C,E),
    ady(D,E).

solucion(A,B,C,D,E) :-
    color(A), color(B), color(C), color(D), color(E),
    mapa(A,B,C,D,E).