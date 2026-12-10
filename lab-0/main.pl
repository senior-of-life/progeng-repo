left_of(1, 2).
left_of(2, 3).
left_of(3, 4).
left_of(4, 1).

right_of(Seat, Other) :-
    left_of(Other, Seat).

opposite(Seat, Other) :-
    left_of(Seat, Between),
    left_of(Between, Other).

choose(Item, [Item | Rest], Rest).
choose(Item, [Head | Tail], [Head | Rest]) :-
    choose(Item, Tail, Rest).

solve([wolf-fauna, nif-NifTheme, naf-NafTheme, nuf-NufTheme]) :-
    left_of(1, Naf),
    opposite(Nuf, Naf),
    choose(Naf, [2, 3, 4], RemainingSeats),
    choose(Nuf, RemainingSeats, [Nif]),
    choose(NifTheme, [flora, sport, space], RemainingThemes),
    choose(NafTheme, RemainingThemes, [NufTheme]),
    right_of(Nif, Space),
    choose(Space-space, [Nif-NifTheme, Naf-NafTheme, Nuf-NufTheme], _),
    NufTheme \= sport.
