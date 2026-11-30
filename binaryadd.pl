%% binaryadd - Ripple-carry binary adder
%% Based on: pl2q (reversible arithmetic), mnns, computerhistory
%% Author: Lucian Green, with Claude (Opus 5.5)

run(add(A, B), S) :-
    reverse(A, RA), reverse(B, RB), ripple(RA, RB, 0, RS),
    reverse(RS, S0), strip(S0, S).

ripple([], [], 0, []) :- !.
ripple([], [], 1, [1]) :- !.
ripple(A, B, C, [S|Ss]) :-
    head0(A, X, A1), head0(B, Y, B1),
    S is X xor Y xor C, C1 is (X /\ Y) \/ (C /\ (X xor Y)),
    ripple(A1, B1, C1, Ss).

head0([], 0, []).
head0([H|T], H, T).

strip([0, X|T], S) :- !, strip([X|T], S).
strip(S, S).
