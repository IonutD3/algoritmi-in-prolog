# Algoritmi în Prolog | Prolog Algorithms

## 🇷🇴 Română

### Despre proiect

Acest proiect reprezintă o colecție de algoritmi clasici și tehnici de rezolvare a problemelor, implementate folosind limbajul de programare Prolog.

Scopul proiectului este explorarea programării logice, a recursivității, a algoritmilor matematici și a tehnicilor de căutare și sortare.

Proiectul urmărește dezvoltarea abilităților de rezolvare a problemelor prin utilizarea predicatelor, a recursivității, a unificării și a backtracking-ului.

## Funcționalități implementate

**1. Algoritmi matematici**
- Algoritmul lui Euclid pentru calcularea CMMDc.
- Calcularea CMMMC.
- Calcularea CMMDc pentru liste de numere.

**2. Numere prime**
- Verificarea numerelor prime.
- Generarea numerelor prime până la o limită.
- Descompunerea numerelor în factori primi.

**3. Probleme clasice**
- Problema Turnurilor din Hanoi.
- Generarea secvențelor de mutări.
- Calcularea numărului minim de mutări.

**4. Operații cu liste**
- Calcularea sumei elementelor.
- Determinarea lungimii unei liste.
- Inversarea listelor.
- Căutarea elementelor.
- Determinarea valorii maxime.
- Verificarea listelor palindrom.
- Eliminarea elementelor duplicate.

**5. Algoritmi de căutare**
- Căutare liniară (Linear Search).
- Căutare binară (Binary Search).

**6. Algoritmi de sortare**
- Insertion Sort.
- Merge Sort.

**7. Algoritmi pentru grafuri**
- Reprezentarea grafurilor prin muchii.
- Parcurgerea în adâncime (DFS).
- Parcurgerea în lățime (BFS).

**8. Backtracking**
- Problema celor N regine.
- Generarea soluțiilor valide prin backtracking.

## Tehnologii utilizate
- Prolog
- SWI-Prolog

## Structura proiectului

```text
algoritmi-in-prolog/
│
├── src/
│   ├── cmmdc_si_cmmmc.pl
│   ├── numere_prime.pl
│   ├── turnurile_din_hanoi.pl
│   ├── operatii_cu_liste.pl
│   ├── cautare.pl
│   ├── sortare.pl
│   ├── grafuri.pl
│   └── backtracking.pl
│
├── tests/
│   └── teste_algoritmi.pl
│
└── README.md
```

## Complexitatea algoritmilor

### Algoritmi matematici

| Algoritm | Complexitate |
|---|---|
| CMMDc - Euclid | O(log(min(A,B))) |
| CMMMC | O(log(min(A,B))) |
| Generare numere prime | O(N sqrt(N)) |
| Factorizare numere | O(sqrt(N)) |

### Operatii cu liste

| Algoritm | Complexitate |
|---|---|
| Suma listei | O(N) |
| Lungimea listei | O(N) |
| Inversarea listei | O(N) |
| Cautarea unui element | O(N) |
| Maximul listei | O(N) |
| Eliminarea duplicatelor | O(N²) |

### Cautare si sortare

| Algoritm | Complexitate |
|---|---|
| Cautare liniara | O(N) |
| Cautare binara | O(log N) |
| Insertion Sort | O(N²) |
| Merge Sort | O(N log N) |

### Probleme clasice

| Algoritm | Complexitate |
|---|---|
| Turnurile din Hanoi | O(2^N) |
| DFS | O(V + E) |
| BFS | O(V + E) |
| Problema N regine | O(N!) |

Unde:
- N = numarul de elemente sau dimensiunea problemei
- V = numarul de noduri din graf
- E = numarul de muchii din graf

## Instalare și utilizare

1. Instalați SWI-Prolog.
2. Descărcați sau clonați repository-ul.
3. Deschideți directorul proiectului.
4. Încărcați fișierul dorit în consola SWI-Prolog.

Exemplu:

```prolog
?- consult('src/cmmdc_si_cmmmc.pl').
?- cmmdc(48, 18, X).
X = 6.
```

## Testare

Proiectul utilizează biblioteca PL-Unit din SWI-Prolog pentru testarea automată a algoritmilor.

Pentru executarea testelor:

```prolog
?- consult('tests/teste_algoritmi.pl').
?- run_tests.
```

## Obiective de învățare

- Înțelegerea programării logice și declarative.
- Aplicarea recursivității în rezolvarea problemelor.
- Implementarea algoritmilor clasici.
- Utilizarea tehnicilor de căutare și backtracking.
- Înțelegerea complexității algoritmilor.
- Dezvoltarea și testarea codului modular.

---

## 🇬🇧 English

### About the Project

This project is a collection of classic algorithms and problem-solving techniques implemented using the Prolog programming language.

The main goal is to explore logic programming, recursion, mathematical algorithms, searching and sorting techniques.

The project focuses on developing problem-solving skills through predicates, recursion, unification and backtracking.

## Implemented Features

**1. Mathematical Algorithms**
- Euclidean Algorithm for Greatest Common Divisor (GCD).
- Least Common Multiple (LCM).
- GCD calculation for lists of numbers.

**2. Prime Numbers**
- Prime number verification.
- Prime number generation within a given range.
- Prime factorization.

**3. Classic Problems**
- Towers of Hanoi.
- Recursive move generation.
- Minimum number of moves calculation.

**4. List Operations**
- Sum of list elements.
- List length calculation.
- List reversal.
- Element searching.
- Maximum element determination.
- Palindrome verification.
- Duplicate element removal.

**5. Searching Algorithms**
- Linear Search.
- Binary Search.

**6. Sorting Algorithms**
- Insertion Sort.
- Merge Sort.

**7. Graph Algorithms**
- Graph representation using edges.
- Depth-First Search (DFS).
- Breadth-First Search (BFS).

**8. Backtracking**
- N-Queens problem.
- Valid solution generation using backtracking.

## Technologies Used
- Prolog
- SWI-Prolog
- Git
- GitHub

## Project Structure

```text
algoritmi-in-prolog/
│
├── src/
│   ├── cmmdc_si_cmmmc.pl
│   ├── numere_prime.pl
│   ├── turnurile_din_hanoi.pl
│   ├── operatii_cu_liste.pl
│   ├── cautare.pl
│   ├── sortare.pl
│   ├── grafuri.pl
│   └── backtracking.pl
│
├── tests/
│   └── teste_algoritmi.pl
│
└── README.md
```

## Algorithm Complexity

### Mathematical Algorithms

| Algorithm | Complexity |
|---|---|
| GCD – Euclidean Algorithm | O(log(min(A, B))) |
| LCM | O(log(min(A, B))) |
| Prime Number Generation | O(N√N) |
| Prime Factorization | O(√N) |

### List Operations

| Algorithm | Complexity |
|---|---|
| Sum of a List | O(N) |
| List Length | O(N) |
| List Reversal | O(N) |
| Element Search | O(N) |
| Finding the Maximum Element | O(N) |
| Duplicate Removal | O(N²) |

### Searching and Sorting

| Algorithm | Complexity |
|---|---|
| Linear Search | O(N) |
| Binary Search | O(log N) |
| Insertion Sort | O(N²) |
| Merge Sort | O(N log N) |

### Classic Problems

| Algorithm | Complexity |
|---|---|
| Towers of Hanoi | O(2^N) |
| DFS (Depth-First Search) | O(V + E) |
| BFS (Breadth-First Search) | O(V + E) |
| N-Queens Problem | O(N!) |

Where:
- **N** = number of elements or problem size
- **V** = number of vertices in a graph
- **E** = number of edges in a graph

## Installation and Usage

1. Install SWI-Prolog.
2. Clone or download the repository.
3. Navigate to the project directory.
4. Load the desired source file into the SWI-Prolog console.

Example:

```prolog
?- consult('src/cmmdc_si_cmmmc.pl').
?- cmmdc(48, 18, X).
X = 6.
```

## Testing

The project uses the SWI-Prolog PL-Unit testing framework to verify algorithm correctness.

Run the tests using:

```prolog
?- consult('tests/teste_algoritmi.pl').
?- run_tests.
```

## Learning Objectives

- Understanding logic and declarative programming.
- Applying recursion to problem-solving.
- Implementing classic computer science algorithms.
- Exploring searching and backtracking techniques.
- Understanding algorithm complexity.
- Developing and testing modular code.

---

## 👤 Autor / Author

**IonutD**
