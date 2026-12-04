
% Teste automate pentru proiectul Algoritmi in Prolog

:- use_module(library(plunit)).

:- consult('../src/cmmdc_si_cmmmc.pl').
:- consult('../src/numere_prime.pl').
:- consult('../src/turnurile_din_hanoi.pl').
:- consult('../src/operatii_cu_liste.pl').
:- consult('../src/cautare.pl').
:- consult('../src/sortare.pl').
:- consult('../src/grafuri.pl').
:- consult('../src/backtracking.pl').

:- begin_tests(algoritmi).

% Teste CMMDc si CMMMC
test(cmmdc) :-
    cmmdc(48, 18, 6).

test(cmmdc_numere_negative) :-
    cmmdc(-48, 18, 6).

test(cmmmc) :-
    cmmmc(12, 18, 36).

test(cmmdc_lista) :-
    cmmdc_lista([24,36,60], 12).

% Teste numere prime
test(numar_prim) :-
    este_prim(17).

test(numar_neprim, [fail]) :-
    este_prim(25).

test(numar_negativ, [fail]) :-
    este_prim(-5).

test(factori_primi) :-
    factori_primi(60, [2,2,3,5]).

% Teste Turnurile din Hanoi
test(hanoi_numar_mutari) :-
    numar_mutari(3, 7).

test(hanoi_mutari) :-
    hanoi(2, a, c, b,
          [mutare(a,b), mutare(a,c), mutare(b,c)]).

% Teste liste
test(suma_lista) :-
    suma_lista([1,2,3,4], 10).

test(lungime_lista) :-
    lungime_lista([a,b,c], 3).

test(inversare_lista) :-
    inverseaza_lista([1,2,3], [3,2,1]).

test(maxim_lista) :-
    maxim_lista([4,8,2,10,3], 10).

test(palindrom) :-
    este_palindrom([1,2,3,2,1]).

test(duplicate) :-
    elimina_duplicate([1,2,2,3,1], [1,2,3]).

% Teste cautare
test(cautare_liniara) :-
    cautare_liniara([10,20,30,40], 30).

test(cautare_binara) :-
    cautare_binara([1,3,5,7,9], 7).

test(cautare_binara_esec, [fail]) :-
    cautare_binara([1,3,5,7,9], 4).

% Teste sortare
test(sortare_inserare) :-
    sortare_inserare([5,2,8,1,3], [1,2,3,5,8]).

test(sortare_interclasare) :-
    sortare_interclasare([9,4,7,2,6,1],
                         [1,2,4,6,7,9]).

% Teste grafuri
test(drum_adancime) :-
    parcurgere_adancime(a, e, [a,b,d,e]).

test(drum_latime) :-
    parcurgere_latime(a, e, [a,b,d,e]).

% Teste backtracking
test(regine) :-
    regine(4, [2,4,1,3]).

:- end_tests(algoritmi).
