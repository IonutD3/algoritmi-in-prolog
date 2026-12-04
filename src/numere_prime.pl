
% Verificarea numerelor prime

% Numarul 2 este prim
este_prim(2) :- !.

% Numerele mai mici sau egale cu 1 nu sunt prime
este_prim(N) :-
    integer(N),
    N < 2,
    !,
    fail.

% Verificarea numerelor impare
este_prim(N) :-
    integer(N),
    N > 2,
    1 is N mod 2,
    \+ are_divizor(N, 3).

% Cautarea divizorilor pana la radical din N
are_divizor(N, D) :-
    D * D =< N,
    (
        0 is N mod D
        ;
        D1 is D + 2,
        are_divizor(N, D1)
    ).

% Generarea numerelor prime pana la N
numere_prime_pana_la(N, Lista) :-
    integer(N),
    N >= 0,
    findall(P,
        (between(2, N, P), este_prim(P)),
        Lista).

% Descompunerea in factori primi
factori_primi(1, []) :- !.

factori_primi(N, [N]) :-
    este_prim(N),
    !.

factori_primi(N, [D|Rest]) :-
    integer(N),
    N > 1,
    cel_mai_mic_divizor(N, D),
    N1 is N // D,
    factori_primi(N1, Rest).

cel_mai_mic_divizor(N, 2) :-
    0 is N mod 2,
    !.

cel_mai_mic_divizor(N, D) :-
    cauta_divizor_impar(N, 3, D).

cauta_divizor_impar(N, D, N) :-
    D * D > N,
    !.

cauta_divizor_impar(N, D, D) :-
    0 is N mod D,
    !.

cauta_divizor_impar(N, D, Rezultat) :-
    D1 is D + 2,
    cauta_divizor_impar(N, D1, Rezultat).
