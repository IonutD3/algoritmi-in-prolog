
% Operatii recursive cu liste

% Calcularea sumei elementelor
suma_lista([], 0).

suma_lista([H|T], Suma) :-
    suma_lista(T, Rest),
    Suma is H + Rest.

% Calcularea lungimii listei
lungime_lista([], 0).

lungime_lista([_|T], Lungime) :-
    lungime_lista(T, Rest),
    Lungime is Rest + 1.

% Inversarea unei liste
inverseaza_lista(Lista, Inversata) :-
    inversare(Lista, [], Inversata).

inversare([], Acumulator, Acumulator).

inversare([H|T], Acumulator, Rezultat) :-
    inversare(T, [H|Acumulator], Rezultat).

% Verificarea existentei unui element
contine(X, [X|_]) :- !.

contine(X, [_|T]) :-
    contine(X, T).

% Determinarea maximului dintr-o lista
maxim_lista([X], X).

maxim_lista([H|T], Maxim) :-
    maxim_lista(T, Rest),
    Maxim is max(H, Rest).

% Verificarea daca o lista este palindrom
este_palindrom(Lista) :-
    inverseaza_lista(Lista, Lista).

% Eliminarea duplicatelor
elimina_duplicate([], []).

elimina_duplicate([H|T], [H|Rezultat]) :-
    elimina_element(H, T, FaraDuplicate),
    elimina_duplicate(FaraDuplicate, Rezultat).

elimina_element(_, [], []).

elimina_element(X, [X|T], Rezultat) :-
    !,
    elimina_element(X, T, Rezultat).

elimina_element(X, [H|T], [H|Rezultat]) :-
    elimina_element(X, T, Rezultat).
