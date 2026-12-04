
% Algoritmul lui Euclid - CMMDc si CMMMC

% Calcularea CMMDc pentru doua numere intregi
cmmdc(A, B, Rezultat) :-
    integer(A),
    integer(B),
    A1 is abs(A),
    B1 is abs(B),
    euclid(A1, B1, Rezultat).

euclid(A, 0, A) :- !.

euclid(A, B, Rezultat) :-
    Rest is A mod B,
    euclid(B, Rest, Rezultat).

% Calcularea CMMMC
cmmmc(_, 0, 0) :- !.
cmmmc(0, _, 0) :- !.

cmmmc(A, B, Rezultat) :-
    cmmdc(A, B, Divizor),
    Rezultat is abs((A // Divizor) * B).

% CMMDc pentru o lista de numere
cmmdc_lista([X], Rezultat) :-
    Rezultat is abs(X).

cmmdc_lista([H|T], Rezultat) :-
    cmmdc_lista(T, Rest),
    cmmdc(H, Rest, Rezultat).
