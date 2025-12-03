:- use_module(library(charsio)).
:- use_module(library(dcgs)).
:- use_module(library(lists)).


turn(['R'|Str], N) :- number_chars(N, Str).
turn(['L'|Str], N) :- number_chars(X, Str), N is -X.

unlock(Turns, Positions) :-
  maplist(turn, Turns, Moves),
  phrase(unlock_turn(Moves, 50), Positions).

unlock_turn([N|Ns], N0) --> [N1], { N1 is ((N + N0) mod 100) }, unlock_turn(Ns, N1).
unlock_turn([], _) --> []. 

example(["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"]).

read_lines(File, Lines) :-
  open(File, read, Stream),
  read_lines_(Stream, Lines), !,
  close(Stream).

read_lines_(Stream, []) :- at_end_of_stream(Stream).
read_lines_(Stream, [L|Ls]) :-
  get_line_to_chars(Stream, Chars, []),
  append(L, "\n", Chars),
  read_lines_(Stream, Ls). 

problem_input(Turns) :- 
  read_lines("problem-01-input.txt", Turns).

solution(Turns, Answer) :-
  unlock(Turns, Positions),
  foldl(solution_sum, Positions, 0, Answer).
solution_sum(N, N0, N0) :- N \= 0. 
solution_sum(0, N0, N1) :- N1 is (N0 + 1).
