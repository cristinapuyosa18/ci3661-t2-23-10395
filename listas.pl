% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Cristina Puyosa
%  Carnet: 23-10395
% =====================================================================
:- encoding(utf8).

% count(+X, +Lista, -N, -Resto)
% Es verdadero si X aparece N veces consecutivas al inicio de Lista,
% y Resto es la sublista que comienza a partir del primer elemento distinto de X
count(_, [], 0, []).
count(X, [X|Xs], N, Rest) :- count(X, Xs, N1, Rest), N is N1 + 1.
count(X, [Y|Ys], 0, [Y|Ys]) :- X \== Y.

% comprimir(+Lista, ?Comprimida)
% Es verdadero si Comprimida es la codificación por longitud de corridas de Lista,
% donde cada racha de elementos consecutivos iguales se representa como Elemento-Cantidad
comprimir([], []).
comprimir([X|Xs], [X-N|Ys]) :- count(X, [X|Xs], N, Rest), comprimir(Rest, Ys).

% expand(+X, +N, -Lista)
% Es verdadero si Lista contiene exactamente N repeticiones consecutivas de X
expand(_, 0, []).
expand(X, N, [X|L]) :- N > 0, N1 is N - 1, expand(X, N1, L).

% expandir(+Comprimida, ?Lista)
% Es verdadero si Lista es la expansión de los pares Elemento-Cantidad en Comprimida,
% siendo todas las cantidades mayores que cero
expandir([], []).
expandir([X-N|Ys], L) :- N > 0, expand(X, N, L1), expandir(Ys, L2), append(L1, L2, L).
