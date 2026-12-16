; ============================================================================
; Constantes y codigos de token de la semilla
; ============================================================================

%define MAX_FUENTE       524288    ; 512 KB max archivo .hu
%define MAX_SALIDA      1048576    ; 1 MB max archivo .asm
%define MAX_TOKENS       131072
%define TAM_TOKEN           24     ; tipo(qword) + ptr(qword) + len_o_val(qword)
%define MAX_PILA_SANGRIA    64
%define MAX_CADENAS       1024
%define MAX_POOL_CAD     65536
%define MAX_GLOBALES       256
%define MAX_FUNCIONES      256
%define MAX_LOCALES        256
%define MAX_BUCLES          32

; Destinos
%define DEST_LINUX           0
%define DEST_WINDOWS         1

; Tokens especiales y literales
%define TOK_EOF              0
%define TOK_INDENT           1
%define TOK_DEDENT           2
%define TOK_IDENT            3
%define TOK_ENT              4
%define TOK_TEXTO            5
%define TOK_CARAC            6
%define TOK_REAL             7

; Tipos internos en semilla
%define TIPO_ENT             0
%define TIPO_REAL            1

; Palabras clave
%define KW_CODICE           10
%define KW_FUNCION          11
%define KW_VARIABLE         12
%define KW_CONSTANTE        13
%define KW_GLOBAL           14
%define KW_PUBLICO          15
%define KW_EXPORTAR         16
%define KW_EXTERNA          17
%define KW_SI               18
%define KW_SINO_SI          19
%define KW_SINO             20
%define KW_MIENTRAS         21
%define KW_ROMPER           22
%define KW_CONTINUAR        23
%define KW_RETORNAR         24
%define KW_VERDADERO        25
%define KW_FALSO            26
%define KW_NULO             27
%define KW_ENT64            28
%define KW_NAT8             29
%define KW_CARAC            30
%define KW_LOGICO           31
%define KW_TEXTO            32
%define KW_PUNTERO          33
%define KW_ESTRUCTURA       34
%define KW_FIJA             35
%define KW_DIR              36
%define KW_REAL64           37

; Puntuacion y operadores
%define TOK_DOSPUNTOS       50    ; :
%define TOK_PUNTOYCOMA      51    ; ;
%define TOK_PAR_IZQ         52    ; (
%define TOK_PAR_DER         53    ; )
%define TOK_COR_IZQ         54    ; [
%define TOK_COR_DER         55    ; ]
%define TOK_LLA_IZQ         56    ; {
%define TOK_LLA_DER         57    ; }
%define TOK_COMA            58    ; ,
%define TOK_PUNTO           59    ; .
%define TOK_MENOR           60    ; <
%define TOK_MAYOR           61    ; >
%define TOK_MENOR_IG        62    ; <=
%define TOK_MAYOR_IG        63    ; >=
%define TOK_IGUAL_IGUAL     64    ; ==
%define TOK_NO_IGUAL        65    ; !=
%define TOK_ASIG            66    ; =
%define TOK_MAS_ASIG        67    ; +=
%define TOK_MENOS_ASIG      68    ; -=
%define TOK_MAS             69    ; +
%define TOK_MENOS           70    ; -
%define TOK_POR             71    ; *
%define TOK_DIV             72    ; /
%define TOK_MOD             73    ; %
%define TOK_AND_LOG         74    ; &&
%define TOK_OR_LOG          75    ; ||
%define TOK_NOT_LOG         76    ; !
%define TOK_AND_BIT         77    ; &
%define TOK_OR_BIT          78    ; |
%define TOK_XOR_BIT         79    ; ^
%define TOK_NOT_BIT         80    ; ~
%define TOK_SHL             81    ; <<
%define TOK_SHR             82    ; >>
%define TOK_FLECHA          83    ; ->
%define TOK_POR_ASIG        84    ; *=
%define TOK_DIV_ASIG        85    ; /=
%define TOK_MOD_ASIG        86    ; %=
%define TOK_AND_ASIG        87    ; &=
%define TOK_OR_ASIG         88    ; |=
%define TOK_XOR_ASIG        89    ; ^=
%define TOK_SHL_ASIG        90    ; <<=
%define TOK_SHR_ASIG        91    ; >>=
