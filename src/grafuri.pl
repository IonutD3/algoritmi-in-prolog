
% Reprezentarea unui graf orientat prin muchii

muchie(a, b).
muchie(a, c).
muchie(b, d).
muchie(c, d).
muchie(d, e).
muchie(c, f).
muchie(f, e).

% Parcurgere in adancime - DFS
parcurgere_adancime(Start, Scop, Drum) :-
    drum_adancime(Start, Scop, [Start], DrumInversat),
    reverse(DrumInversat, Drum).

drum_adancime(Scop, Scop, Vizitate, Vizitate).

drum_adancime(Curent, Scop, Vizitate, Drum) :-
    muchie(Curent, Urmator),
    \+ member(Urmator, Vizitate),
    drum_adancime(
        Urmator, Scop, [Urmator|Vizitate], Drum
    ).

% Parcurgere in latime - BFS
parcurgere_latime(Start, Scop, Drum) :-
    parcurgere_bfs([[Start]], Scop, DrumInversat),
    reverse(DrumInversat, Drum).

parcurgere_bfs([[Scop|Rest]|_], Scop, [Scop|Rest]).

parcurgere_bfs([Drum|Coada], Scop, Rezultat) :-
    Drum = [Curent|_],
    findall(
        [Urmator|Drum],
        (
            muchie(Curent, Urmator),
            \+ member(Urmator, Drum)
        ),
        DrumuriNoi
    ),
    append(Coada, DrumuriNoi, CoadaNoua),
    parcurgere_bfs(CoadaNoua, Scop, Rezultat).
