
% Problema Turnurilor din Hanoi

% Cazul de baza: nu exista discuri de mutat
hanoi(0, _, _, _, []) :- !.

% Mutarea unui singur disc
hanoi(1, Sursa, Destinatie, _, 
      [mutare(Sursa, Destinatie)]) :- !.

% Mutarea a N discuri
hanoi(N, Sursa, Destinatie, Auxiliar, Mutari) :-
    integer(N),
    N > 1,
    N1 is N - 1,

    hanoi(N1, Sursa, Auxiliar, Destinatie, Prima),

    hanoi(N1, Auxiliar, Destinatie, Sursa, Ultima),

    append(Prima,
           [mutare(Sursa, Destinatie)|Ultima],
           Mutari).

% Calcularea numarului minim de mutari
numar_mutari(N, Rezultat) :-
    integer(N),
    N >= 0,
    Rezultat is (1 << N) - 1.

% Afisarea mutarilor
afiseaza_mutari([]).

afiseaza_mutari([mutare(Sursa, Destinatie)|Rest]) :-
    format('Muta discul de la ~w la ~w~n',
           [Sursa, Destinatie]),
    afiseaza_mutari(Rest).

% Rezolvarea completa a problemei
rezolva_hanoi(N) :-
    integer(N),
    N >= 0,
    hanoi(N, stanga, dreapta, mijloc, Mutari),
    afiseaza_mutari(Mutari).
