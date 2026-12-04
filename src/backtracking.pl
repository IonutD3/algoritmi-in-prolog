
% Problema celor N regine

% Generarea unei solutii pentru N regine
regine(N, Solutie) :-
    integer(N),
    N > 0,
    numlist(1, N, Coloane),
    permutation(Coloane, Solutie),
    pozitionare_valida(Solutie).

% Verificarea pozitionarii reginelor
pozitionare_valida(Solutie) :-
    pozitionare_valida(Solutie, 1).

pozitionare_valida([], _).

pozitionare_valida([H|T], Rand) :-
    verifica_diagonale(H, T, 1),
    RandNou is Rand + 1,
    pozitionare_valida(T, RandNou).

% Verificarea atacurilor pe diagonale
verifica_diagonale(_, [], _).

verifica_diagonale(Coloana, [H|T], Distanta) :-
    abs(Coloana - H) =\= Distanta,
    DistantaNoua is Distanta + 1,
    verifica_diagonale(Coloana, T, DistantaNoua).
