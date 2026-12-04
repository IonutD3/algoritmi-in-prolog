
% Algoritmi de cautare

% Cautare liniara
cautare_liniara([Element|_], Element) :- !.

cautare_liniara([_|Rest], Element) :-
    cautare_liniara(Rest, Element).

% Cautare binara intr-o lista sortata
cautare_binara(Lista, Element) :-
    length(Lista, Lungime),
    Lungime > 0,
    cautare_interval(Lista, Element, 0, Lungime).

cautare_interval(Lista, Element, Stanga, Dreapta) :-
    Stanga < Dreapta,
    Mijloc is (Stanga + Dreapta) // 2,
    nth0(Mijloc, Lista, Valoare),
    (
        Valoare =:= Element
        ;
        Valoare < Element,
        NouaStanga is Mijloc + 1,
        cautare_interval(
            Lista, Element, NouaStanga, Dreapta
        )
        ;
        Valoare > Element,
        cautare_interval(
            Lista, Element, Stanga, Mijloc
        )
    ).
