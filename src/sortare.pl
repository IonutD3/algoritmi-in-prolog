
% Algoritmi de sortare

% Insertion Sort
sortare_inserare(Lista, Sortata) :-
    sortare_inserare_aux(Lista, [], Sortata).

sortare_inserare_aux([], Acumulator, Acumulator).

sortare_inserare_aux([H|T], Acumulator, Rezultat) :-
    inserare(H, Acumulator, Nou),
    sortare_inserare_aux(T, Nou, Rezultat).

inserare(X, [], [X]).

inserare(X, [H|T], [X,H|T]) :-
    X =< H,
    !.

inserare(X, [H|T], [H|Rezultat]) :-
    inserare(X, T, Rezultat).

% Merge Sort
sortare_interclasare([], []) :- !.

sortare_interclasare([X], [X]) :- !.

sortare_interclasare(Lista, Sortata) :-
    imparte_lista(Lista, Stanga, Dreapta),
    sortare_interclasare(Stanga, SortStanga),
    sortare_interclasare(Dreapta, SortDreapta),
    interclaseaza(SortStanga, SortDreapta, Sortata).

% Impartirea listei in doua
imparte_lista(Lista, Stanga, Dreapta) :-
    length(Lista, N),
    M is N // 2,
    length(Stanga, M),
    append(Stanga, Dreapta, Lista).

% Interclasarea a doua liste sortate
interclaseaza([], Lista, Lista).

interclaseaza(Lista, [], Lista).

interclaseaza([H1|T1], [H2|T2], [H1|Rezultat]) :-
    H1 =< H2,
    !,
    interclaseaza(T1, [H2|T2], Rezultat).

interclaseaza([H1|T1], [H2|T2], [H2|Rezultat]) :-
    interclaseaza([H1|T1], T2, Rezultat).
