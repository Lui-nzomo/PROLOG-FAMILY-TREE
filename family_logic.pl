% ============================================================
%  PROLOG FAMILY TREE – Task Three (c)
%  A complete family spanning 4 generations:
%  Grandparents → Parents → Children → Grandchildren
%  Includes cousins, uncles, and aunts.
% ============================================================

% ── Base Facts: parent(Parent, Child) ───────────────────────

% Generation 1 → 2  (Grandparents → Parents/Aunts/Uncles)
parent(george,  david).
parent(george,  linda).
parent(george,  mark).
parent(mary,    david).
parent(mary,    linda).
parent(mary,    mark).

parent(henry,   susan).
parent(henry,   james).
parent(helen,   susan).
parent(helen,   james).

% Generation 2 → 3  (Parents → Children)
parent(david,   alice).
parent(david,   bob).
parent(susan,   alice).
parent(susan,   bob).

parent(james,   carol).
parent(james,   daniel).
parent(linda,   carol).
parent(linda,   daniel).

% Generation 3 → 4  (Children → Grandchildren)
parent(alice,   emma).
parent(alice,   noah).
parent(bob,     olivia).

parent(carol,   liam).
parent(carol,   sophia).
parent(daniel,  mia).

% ── Gender Facts ────────────────────────────────────────────
male(george).  male(henry).
male(david).   male(james).   male(mark).
male(bob).     male(daniel).
male(noah).    male(liam).

female(mary).  female(helen).
female(linda). female(susan).
female(alice). female(carol).
female(emma).  female(olivia). female(sophia). female(mia).

% ── Derived Rules ───────────────────────────────────────────

father(F, C) :- parent(F, C), male(F).
mother(M, C) :- parent(M, C), female(M).

grandparent(GP, GC) :- parent(GP, P), parent(P, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).

sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.

brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y)  :- sibling(X, Y), female(X).

uncle(U, C) :-
    parent(P, C),
    brother(U, P).

aunt(A, C) :-
    parent(P, C),
    sister(A, P).

cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    X \= Y.

ancestor(A, D)  :- parent(A, D).
ancestor(A, D)  :- parent(A, M), ancestor(M, D).

descendant(D, A) :- ancestor(A, D).