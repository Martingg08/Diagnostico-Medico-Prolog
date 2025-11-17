% ============================================================
% SISTEMA EXPERTO DE DIAGNOSTICO MEDICO
% Paradigmas y Lenguajes de Programacion
% ============================================================

% ============================================================
% BASE DE CONOCIMIENTO - SINTOMAS
% ============================================================

% Definicion de sintomas conocidos
sintoma_conocido(fiebre_alta).
sintoma_conocido(fiebre_moderada).
sintoma_conocido(tos_seca).
sintoma_conocido(tos_productiva).
sintoma_conocido(dolor_muscular).
sintoma_conocido(dolor_pecho).
sintoma_conocido(dolor_garganta).
sintoma_conocido(perdida_olfato).
sintoma_conocido(perdida_gusto).
sintoma_conocido(dificultad_respirar).
sintoma_conocido(saturacion_baja).
sintoma_conocido(estornudos).
sintoma_conocido(congestion_nasal).
sintoma_conocido(mucosidad).
sintoma_conocido(fatiga).
sintoma_conocido(escalofrios).
sintoma_conocido(sudoracion_nocturna).
sintoma_conocido(dolor_cabeza).
sintoma_conocido(nauseas).
sintoma_conocido(ganglios_inflamados).

% Datos de ejemplo de pacientes
% sintoma(IDPaciente, Sintoma)
sintoma(paciente1, fiebre_alta).
sintoma(paciente1, tos_seca).
sintoma(paciente1, dolor_muscular).
sintoma(paciente1, perdida_olfato).
sintoma(paciente1, perdida_gusto).
sintoma(paciente1, fatiga).

sintoma(paciente2, fiebre_alta).
sintoma(paciente2, tos_productiva).
sintoma(paciente2, dificultad_respirar).
sintoma(paciente2, dolor_pecho).
sintoma(paciente2, saturacion_baja).

sintoma(paciente3, estornudos).
sintoma(paciente3, congestion_nasal).
sintoma(paciente3, mucosidad).
sintoma(paciente3, dolor_cabeza).

sintoma(paciente4, fiebre_alta).
sintoma(paciente4, dolor_garganta).
sintoma(paciente4, dolor_muscular).
sintoma(paciente4, ganglios_inflamados).
sintoma(paciente4, escalofrios).

sintoma(paciente5, tos_productiva).
sintoma(paciente5, mucosidad).
sintoma(paciente5, fatiga).
sintoma(paciente5, fiebre_moderada).

% Duracion de sintomas (en dias)
duracion_sintomas(paciente1, 3).
duracion_sintomas(paciente2, 5).
duracion_sintomas(paciente3, 7).
duracion_sintomas(paciente4, 2).
duracion_sintomas(paciente5, 14).

% Factores de riesgo
factor_riesgo(paciente2, edad_avanzada).
factor_riesgo(paciente2, fumador).
factor_riesgo(paciente4, inmunosuprimido).

% ============================================================
% BASE DE CONOCIMIENTO - SINTOMAS REQUERIDOS POR ENFERMEDAD
% ============================================================

% Sintomas requeridos para COVID-19
sintoma_requerido_para(covid19, fiebre_alta).
sintoma_requerido_para(covid19, tos_seca).
sintoma_requerido_para(covid19, perdida_olfato).
sintoma_requerido_para(covid19, perdida_gusto).

% Sintomas requeridos para Neumonia
sintoma_requerido_para(neumonia, fiebre_alta).
sintoma_requerido_para(neumonia, dificultad_respirar).
sintoma_requerido_para(neumonia, dolor_pecho).
sintoma_requerido_para(neumonia, tos_productiva).
sintoma_requerido_para(neumonia, tos_seca).

% Sintomas requeridos para Bronquitis
sintoma_requerido_para(bronquitis, tos_productiva).
sintoma_requerido_para(bronquitis, mucosidad).

% Sintomas requeridos para Gripe
sintoma_requerido_para(gripe, fiebre_alta).
sintoma_requerido_para(gripe, dolor_muscular).
sintoma_requerido_para(gripe, tos_seca).
sintoma_requerido_para(gripe, tos_productiva).

% Sintomas requeridos para Alergia Respiratoria
sintoma_requerido_para(alergia_respiratoria, estornudos).
sintoma_requerido_para(alergia_respiratoria, congestion_nasal).

% ============================================================
% REGLAS DE DIAGNOSTICO
% ============================================================

% COVID-19
enfermedad(Paciente, covid19) :-
    sintoma(Paciente, fiebre_alta),
    sintoma(Paciente, tos_seca),
    (sintoma(Paciente, perdida_olfato) ; sintoma(Paciente, perdida_gusto)),
    duracion_sintomas(Paciente, Dias),
    Dias =< 7.

% Neumonia
enfermedad(Paciente, neumonia) :-
    sintoma(Paciente, fiebre_alta),
    sintoma(Paciente, dificultad_respirar),
    sintoma(Paciente, dolor_pecho),
    (sintoma(Paciente, tos_productiva) ; sintoma(Paciente, tos_seca)).

% Bronquitis
enfermedad(Paciente, bronquitis) :-
    sintoma(Paciente, tos_productiva),
    sintoma(Paciente, mucosidad),
    duracion_sintomas(Paciente, Dias),
    Dias > 10,
    \+ sintoma(Paciente, dificultad_respirar).

% Gripe (Influenza)
enfermedad(Paciente, gripe) :-
    sintoma(Paciente, fiebre_alta),
    sintoma(Paciente, dolor_muscular),
    (sintoma(Paciente, tos_seca) ; sintoma(Paciente, tos_productiva)),
    \+ sintoma(Paciente, perdida_olfato),
    duracion_sintomas(Paciente, Dias),
    Dias =< 10.

% Alergia Respiratoria
enfermedad(Paciente, alergia_respiratoria) :-
    sintoma(Paciente, estornudos),
    sintoma(Paciente, congestion_nasal),
    \+ sintoma(Paciente, fiebre_alta),
    \+ sintoma(Paciente, fiebre_moderada).

% ============================================================
% REGLAS DE SEVERIDAD
% ============================================================

severidad(Paciente, critica) :-
    sintoma(Paciente, saturacion_baja),
    sintoma(Paciente, dificultad_respirar).

severidad(Paciente, alta) :-
    \+ severidad(Paciente, critica),
    enfermedad(Paciente, neumonia).

severidad(Paciente, alta) :-
    \+ severidad(Paciente, critica),
    sintoma(Paciente, dificultad_respirar),
    sintoma(Paciente, fiebre_alta).

severidad(Paciente, media) :-
    \+ severidad(Paciente, critica),
    \+ severidad(Paciente, alta),
    sintoma(Paciente, fiebre_alta).

severidad(Paciente, baja) :-
    \+ severidad(Paciente, critica),
    \+ severidad(Paciente, alta),
    \+ severidad(Paciente, media).

% ============================================================
% RECOMENDACIONES DE EXAMENES
% ============================================================

recomendar_examen(Paciente, pcr_covid19) :-
    enfermedad(Paciente, covid19).

recomendar_examen(Paciente, rayos_x_torax) :-
    enfermedad(Paciente, neumonia).

recomendar_examen(Paciente, rayos_x_torax) :-
    sintoma(Paciente, dificultad_respirar),
    sintoma(Paciente, dolor_pecho).

recomendar_examen(Paciente, hemograma_completo) :-
    sintoma(Paciente, fiebre_alta),
    duracion_sintomas(Paciente, Dias),
    Dias > 5.

recomendar_examen(Paciente, test_alergias) :-
    enfermedad(Paciente, alergia_respiratoria).

recomendar_examen(Paciente, oximetria) :-
    sintoma(Paciente, dificultad_respirar).

% ============================================================
% RECOMENDACIONES DE TRATAMIENTO
% ============================================================

recomendar_tratamiento(Paciente, hospitalizacion_urgente) :-
    severidad(Paciente, critica).

recomendar_tratamiento(Paciente, antibioticos) :-
    enfermedad(Paciente, neumonia),
    \+ severidad(Paciente, critica).

recomendar_tratamiento(Paciente, antivirales) :-
    enfermedad(Paciente, covid19),
    severidad(Paciente, alta).

recomendar_tratamiento(Paciente, antivirales) :-
    enfermedad(Paciente, gripe),
    factor_riesgo(Paciente, _),
    duracion_sintomas(Paciente, Dias),
    Dias =< 2.

recomendar_tratamiento(Paciente, antitusivos) :-
    enfermedad(Paciente, bronquitis).

recomendar_tratamiento(Paciente, antihistaminicos) :-
    enfermedad(Paciente, alergia_respiratoria).

recomendar_tratamiento(Paciente, reposo_hidratacion) :-
    severidad(Paciente, baja).

recomendar_tratamiento(Paciente, antiinflamatorios) :-
    sintoma(Paciente, fiebre_alta).

% ============================================================
% PREDICADOS DE CONSULTA Y REPORTES
% ============================================================

% Diagnostico completo de un paciente
diagnostico_completo(Paciente) :-
    write('=== DIAGNOSTICO PARA '), write(Paciente), write(' ==='), nl, nl,
    write('SINTOMAS REPORTADOS:'), nl,
    listar_sintomas(Paciente),
    nl,
    write('POSIBLES ENFERMEDADES:'), nl,
    listar_enfermedades(Paciente),
    nl,
    write('SEVERIDAD: '),
    (severidad(Paciente, S) -> write(S) ; write('No determinada')),
    nl, nl,
    write('EXAMENES RECOMENDADOS:'), nl,
    listar_examenes(Paciente),
    nl,
    write('TRATAMIENTOS SUGERIDOS:'), nl,
    listar_tratamientos(Paciente),
    nl,
    !.

% Listar sintomas de un paciente
listar_sintomas(Paciente) :-
    sintoma(Paciente, S),
    write('  - '), write(S), nl,
    fail.
listar_sintomas(_).

% Listar enfermedades diagnosticadas
listar_enfermedades(Paciente) :-
    setof(E, enfermedad(Paciente, E), Enfermedades),
    listar_items(Enfermedades),
    !.
listar_enfermedades(_) :-
    write('  No se puede determinar con los sintomas actuales'), nl.

% Listar examenes recomendados
listar_examenes(Paciente) :-
    setof(Ex, recomendar_examen(Paciente, Ex), Examenes),
    listar_items(Examenes),
    !.
listar_examenes(_) :-
    write('  Ninguno especifico por el momento'), nl.

% Listar tratamientos
listar_tratamientos(Paciente) :-
    setof(T, recomendar_tratamiento(Paciente, T), Tratamientos),
    listar_items(Tratamientos),
    !.
listar_tratamientos(_) :-
    write('  Consultar con medico'), nl.

% Auxiliar para listar items
listar_items([]).
listar_items([H|T]) :-
    write('  * '), write(H), nl,
    listar_items(T).

% ============================================================
% EXPLICACION DEL RAZONAMIENTO
% ============================================================

explicar_diagnostico(Paciente, Enfermedad) :-
    enfermedad(Paciente, Enfermedad),
    write('EXPLICACION: Por que se diagnostico '), write(Enfermedad), write('?'), nl, nl,
    explicar_enfermedad(Paciente, Enfermedad).

explicar_enfermedad(Paciente, covid19) :-
    write('El paciente presenta:'), nl,
    (sintoma(Paciente, fiebre_alta) -> 
        write('  - Fiebre alta (sintoma clave de COVID-19)'), nl ; true),
    (sintoma(Paciente, tos_seca) -> 
        write('  - Tos seca (comun en COVID-19)'), nl ; true),
    ((sintoma(Paciente, perdida_olfato) ; sintoma(Paciente, perdida_gusto)) ->
        write('  - Perdida de olfato/gusto (sintoma caracteristico)'), nl ; true),
    duracion_sintomas(Paciente, Dias),
    write('  - Duracion de sintomas: '), write(Dias), write(' dias (tipico de fase inicial)'), nl.

explicar_enfermedad(Paciente, neumonia) :-
    write('El paciente presenta:'), nl,
    (sintoma(Paciente, fiebre_alta) -> 
        write('  - Fiebre alta'), nl ; true),
    (sintoma(Paciente, dificultad_respirar) -> 
        write('  - Dificultad respiratoria (sintoma grave)'), nl ; true),
    (sintoma(Paciente, dolor_pecho) -> 
        write('  - Dolor en el pecho'), nl ; true).

explicar_enfermedad(Paciente, gripe) :-
    write('El paciente presenta:'), nl,
    (sintoma(Paciente, fiebre_alta) -> 
        write('  - Fiebre alta'), nl ; true),
    (sintoma(Paciente, dolor_muscular) -> 
        write('  - Dolor muscular (muy comun en gripe)'), nl ; true),
    write('  - Ausencia de perdida de olfato (descarta COVID-19)'), nl.

explicar_enfermedad(Paciente, bronquitis) :-
    write('El paciente presenta:'), nl,
    (sintoma(Paciente, tos_productiva) -> 
        write('  - Tos con mucosidad'), nl ; true),
    duracion_sintomas(Paciente, Dias),
    write('  - Duracion prolongada: '), write(Dias), write(' dias'), nl.

explicar_enfermedad(Paciente, alergia_respiratoria) :-
    write('El paciente presenta:'), nl,
    (sintoma(Paciente, estornudos) -> 
        write('  - Estornudos frecuentes'), nl ; true),
    (sintoma(Paciente, congestion_nasal) -> 
        write('  - Congestion nasal'), nl ; true),
    write('  - Ausencia de fiebre (descarta infeccion)'), nl.

% ============================================================
% CONSULTAS BIDIRECCIONALES
% ============================================================

% Dado una enfermedad, que sintomas se requieren para diagnosticarla?
% Funciona en ambas direcciones:
%   - sintoma_requerido_para(covid19, S). -> devuelve todos los sintomas
%   - sintoma_requerido_para(E, fiebre_alta). -> devuelve todas las enfermedades

% Obtener lista completa de sintomas para una enfermedad
sintomas_para_enfermedad(Enfermedad, ListaSintomas) :-
    findall(S, sintoma_requerido_para(Enfermedad, S), ListaSintomas).

% Obtener lista de enfermedades que requieren un sintoma especifico
enfermedades_con_sintoma(Sintoma, ListaEnfermedades) :-
    findall(E, sintoma_requerido_para(E, Sintoma), ListaEnfermedadesConDup),
    sort(ListaEnfermedadesConDup, ListaEnfermedades).

% Que pacientes tienen una enfermedad especifica?
pacientes_con_enfermedad(Enfermedad, ListaPacientes) :-
    findall(P, enfermedad(P, Enfermedad), ListaPacientes).

% Que pacientes requieren un examen especifico?
pacientes_requieren_examen(Examen, ListaPacientes) :-
    setof(P, recomendar_examen(P, Examen), ListaPacientes).

% Que pacientes tienen un sintoma especifico?
pacientes_con_sintoma(Sintoma, ListaPacientes) :-
    findall(P, sintoma(P, Sintoma), ListaPacientes).

% ============================================================
% ESTADISTICAS Y REPORTES
% ============================================================

% Contar pacientes por severidad
estadisticas_severidad :-
    write('=== ESTADISTICAS DE SEVERIDAD ==='), nl,
    contar_por_severidad(critica, Critica),
    contar_por_severidad(alta, Alta),
    contar_por_severidad(media, Media),
    contar_por_severidad(baja, Baja),
    write('Critica: '), write(Critica), nl,
    write('Alta: '), write(Alta), nl,
    write('Media: '), write(Media), nl,
    write('Baja: '), write(Baja), nl.

contar_por_severidad(Nivel, Cantidad) :-
    findall(P, severidad(P, Nivel), Lista),
    length(Lista, Cantidad).

% Enfermedad mas comun
enfermedad_mas_comun(Enfermedad, Cantidad) :-
    findall(E, enfermedad(_, E), Enfermedades),
    sort(Enfermedades, EnfermedadesUnicas),
    encontrar_mas_comun(EnfermedadesUnicas, Enfermedades, Enfermedad, Cantidad).

encontrar_mas_comun([E], _, E, 1).
encontrar_mas_comun([E|Rest], Todas, MejorEnf, MejorCant) :-
    contar_ocurrencias(E, Todas, Cant),
    encontrar_mas_comun(Rest, Todas, RestEnf, RestCant),
    (Cant > RestCant -> 
        MejorEnf = E, MejorCant = Cant 
    ; 
        MejorEnf = RestEnf, MejorCant = RestCant
    ).

contar_ocurrencias(_, [], 0).
contar_ocurrencias(X, [X|T], N) :- contar_ocurrencias(X, T, N1), N is N1 + 1.
contar_ocurrencias(X, [Y|T], N) :- X \= Y, contar_ocurrencias(X, T, N).

% ============================================================
% INTERFAZ DE CONSULTA INTERACTIVA
% ============================================================

% Iniciar diagnostico interactivo
iniciar_diagnostico :-
    write('================================================='), nl,
    write('SISTEMA EXPERTO DE DIAGNOSTICO MEDICO'), nl,
    write('================================================='), nl, nl,
    write('CONSULTAS DISPONIBLES:'), nl, nl,
    write('--- DIAGNOSTICO Y ANALISIS ---'), nl,
    write('  diagnostico_completo(Paciente).'), nl,
    write('    Ejemplo: diagnostico_completo(paciente1).'), nl, nl,
    write('  explicar_diagnostico(Paciente, Enfermedad).'), nl,
    write('    Ejemplo: explicar_diagnostico(paciente1, covid19).'), nl, nl,
    write('  enfermedad(Paciente, Enfermedad).'), nl,
    write('    Ejemplo: enfermedad(paciente2, E).'), nl,
    write('    Ejemplo: enfermedad(P, covid19).'), nl, nl,
    write('  severidad(Paciente, Nivel).'), nl,
    write('    Ejemplo: severidad(paciente2, S).'), nl, nl,
    write('--- CONSULTAS BIDIRECCIONALES ---'), nl,
    write('  sintoma_requerido_para(Enfermedad, Sintoma).'), nl,
    write('    Ejemplo: sintoma_requerido_para(covid19, S).'), nl,
    write('    Ejemplo: sintoma_requerido_para(E, fiebre_alta).'), nl, nl,
    write('  sintomas_para_enfermedad(Enfermedad, Lista).'), nl,
    write('    Ejemplo: sintomas_para_enfermedad(neumonia, L).'), nl, nl,
    write('  enfermedades_con_sintoma(Sintoma, Lista).'), nl,
    write('    Ejemplo: enfermedades_con_sintoma(fiebre_alta, L).'), nl, nl,
    write('  sintoma(Paciente, Sintoma).'), nl,
    write('    Ejemplo: sintoma(paciente1, S).'), nl,
    write('    Ejemplo: sintoma(P, fiebre_alta).'), nl, nl,
    write('  pacientes_con_sintoma(Sintoma, Lista).'), nl,
    write('    Ejemplo: pacientes_con_sintoma(tos_seca, L).'), nl, nl,
    write('--- EXAMENES Y TRATAMIENTOS ---'), nl,
    write('  recomendar_examen(Paciente, Examen).'), nl,
    write('    Ejemplo: recomendar_examen(paciente1, E).'), nl, nl,
    write('  recomendar_tratamiento(Paciente, Tratamiento).'), nl,
    write('    Ejemplo: recomendar_tratamiento(paciente2, T).'), nl, nl,
    write('--- BUSQUEDAS Y FILTROS ---'), nl,
    write('  pacientes_con_enfermedad(Enfermedad, Lista).'), nl,
    write('    Ejemplo: pacientes_con_enfermedad(covid19, L).'), nl, nl,
    write('  pacientes_requieren_examen(Examen, Lista).'), nl,
    write('    Ejemplo: pacientes_requieren_examen(rayos_x_torax, L).'), nl, nl,
    write('--- ESTADISTICAS ---'), nl,
    write('  estadisticas_severidad.'), nl, nl,
    write('  enfermedad_mas_comun(Enfermedad, Cantidad).'), nl, nl,
    write('  contar_por_severidad(Nivel, Cantidad).'), nl,
    write('    Ejemplo: contar_por_severidad(alta, C).'), nl, nl,
    write('--- INFORMACION DE PACIENTES ---'), nl,
    write('  duracion_sintomas(Paciente, Dias).'), nl,
    write('    Ejemplo: duracion_sintomas(paciente1, D).'), nl, nl,
    write('  factor_riesgo(Paciente, Factor).'), nl,
    write('    Ejemplo: factor_riesgo(paciente2, F).'), nl, nl,
    write('================================================='), nl.

% Arranque automatico
:- initialization(iniciar_diagnostico).

% ============================================================
% EJEMPLOS DE USO
% ============================================================

/*
EJEMPLOS DE CONSULTAS BIDIRECCIONALES:

1. Diagnostico de un paciente:
   ?- diagnostico_completo(paciente1).

2. Ver enfermedades de un paciente:
   ?- enfermedad(paciente1, E).

3. Ver pacientes con una enfermedad:
   ?- enfermedad(P, covid19).

4. Ver sintomas requeridos para una enfermedad:
   ?- sintoma_requerido_para(covid19, S).

5. Ver que enfermedades requieren un sintoma:
   ?- sintoma_requerido_para(E, fiebre_alta).

6. Lista completa de sintomas para una enfermedad:
   ?- sintomas_para_enfermedad(neumonia, L).

7. Lista de enfermedades que tienen un sintoma:
   ?- enfermedades_con_sintoma(fiebre_alta, L).

8. Ver sintomas de un paciente:
   ?- sintoma(paciente1, S).

9. Ver que pacientes tienen un sintoma:
   ?- sintoma(P, tos_seca).

10. Pacientes que tienen un sintoma especifico:
    ?- pacientes_con_sintoma(fiebre_alta, L).

11. Explicar un diagnostico:
    ?- explicar_diagnostico(paciente1, covid19).

12. Estadisticas generales:
    ?- estadisticas_severidad.
*/