% Machine-checked lemmas for binaryadd: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(value_correct).
lemma_name(canonical).
lemma_name(commutative).
lemma_name(length_bound).

lemma(value_correct, add(A, B), S) :- val(A, VA), val(B, VB), val(S, VS), VS =:= VA + VB.
lemma(canonical, _, S) :- ( S = [0] -> true ; S = [1|_] ).
lemma(commutative, add(A, B), S) :- run(add(B, A), S2), S2 == S.
lemma(length_bound, add(A, B), S) :- length(A, LA), length(B, LB), length(S, LS), LS =< max(LA, LB) + 1.
val(Bs, V) :- foldl(acc, Bs, 0, V).
acc(B, V0, V) :- V is 2*V0 + B.
