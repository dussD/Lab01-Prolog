miembro(X,[X|_]).
miembro(X,[_|T]) :- miembro(X,T).

longitud([],0).
longitud([_|T],N) :-
    longitud(T,N1),
    N is N1+1.

concatena([],L,L).
concatena([H|T],L2,[H|R]) :-
    concatena(T,L2,R).

fibonacci(0,0).
fibonacci(1,1).
fibonacci(N,F) :-
    N > 1,
    N1 is N-1,
    N2 is N-2,
    fibonacci(N1,F1),
    fibonacci(N2,F2),
    F is F1+F2.

fib_list(0,[]).
fib_list(N,L) :-
    N > 0,
    N1 is N-1,
    fib_list(N1,L1),
    fibonacci(N1,F),
    append(L1,[F],L).

reverso([],[]).
reverso([H|T],R) :-
    reverso(T,RT),
    append(RT,[H],R).

palindroma(L) :-
    reverso(L,L).