; AUTO_SECTORES_LT2026_v93_STANDALONE_DISTANCIAS_DETALLES_FIX_REGAPP.lsp
; REVISION v93 (2026-12-14):
;   1) Corrige el uso de REGAPP: NIL cuando APPID ya existe se trata como
;      estado normal, no como error. Los marcadores invisibles y las cotas Dxx
;      ahora pueden registrar XDATA en todas las entidades, no solo en la primera.
;   2) Conserva hash UTM v92, firma markerR v91, FULLPP y hojas de detalle Dxx.
; BASE: AUTO_SECTORES_LT2026_v92_STANDALONE_DISTANCIAS_DETALLES_FIX_COORD_HASH.lsp
; REVISION v92 (2026-12-14):
;   1) Hash de poligonal seguro para coordenadas UTM: mantiene el acumulador
;      y las coordenadas cuantizadas dentro del rango entero de AutoLISP.
;   2) Conserva la correccion v91 del octavo argumento markerR.
;   3) Mantiene la recuperacion de distancias Dxx y el flujo independiente v90.
; BASE: AUTO_SECTORES_LT2026_v91_STANDALONE_DISTANCIAS_DETALLES_FIX_ARGS.lsp
; HISTORIAL v91:
; REVISION v91 (2026-12-14):
;   1) Corrige AS:pp-place-label: acepta el octavo argumento markerR enviado
;      por AS:pp-vertex; antes provocaba el error "too many arguments".
;   2) El radio del circulo se incorpora a la separacion del numero de vertice.
;   3) Conserva el flujo v90, incluidas las zonas de recuperacion de distancias Dxx.
; BASE: AUTO_SECTORES_LT2026_v90_STANDALONE_DISTANCIAS_DETALLES.lsp
; REVISION v86 (2026-12-14):
;   1) BG_84 toma prioridad cuando su area coincide dentro de 2% con AREA_TOTAL
;      y DV_GIS confirma la relacion; se evita desempate a favor de padre generico.
;   2) AFECTACIONES2 debe quedar contenida en el mismo padre identificado;
;      el simple contacto/solape con predios vecinos ya no basta.
;   3) FULLPP acepta POLYLINE/LWPOLYLINE y recupera puntos desde HATCH valido
;      cuando falte la polilinea auxiliar, sin inventar vertices.

; REVISION v84 (2026-12-14):
;   1) Indexa polilineas POLYLINE/LWPOLYLINE cerradas de BG_84 solo como
;      referencia espacial auxiliar para identificar el predio padre.
;   2) BG_84 debe estar cerrada, contener el punto de etiqueta, tener area
;      compatible con AREA_TOTAL_M2 (ratio <= 25) y estar relacionada con
;      DV_GIS por cruce/interior/proximidad <= 10 unidades.
;   3) La seleccion de padre compara Predios_Afectados y BG_84 por ajuste de
;      area al CSV; en empate conserva prioridad de Predios_Afectados.
;   4) BG_84 NUNCA se usa como geometria de afectacion, hatch gris, vertices,
;      distancias ni encuadre afectado. AFECTACIONES2 sigue siendo prioritaria;
;      M_Pluma 0.10 sigue siendo el unico respaldo de contorno cerrado.
;   5) Se registra la capa del padre espacial elegida para auditar asociaciones
;      entre sectores contiguos como VIR-227 y VIR-230.
; BASE: AUTO_SECTORES_LT2026_v83_CENTRADO_GEOMETRIA_REAL_POR_PANEL.lsp
; REVISION v83 (2026-12-12):
;   1) Corrige el encuadre de las laminas divididas: el centro de cada viewport
;      se calcula con la extension real del poligono dentro de su celda, no con
;      el centro fijo de la celda rectangular. Incluye intersecciones segmento-
;      borde para paneles donde el poligono cruza sin tener vertices interiores.
;   2) Conserva la reticula, orden de paneles, dimensiones de ventana y escala;
;      solo desplaza el centro de vista. Las hojas de tabla no se modifican.
;   3) DIAG_ZOOMS_SECTOR y REPARAR_ZOOMS_SECTOR reutilizan el nuevo calculo,
;      permitiendo corregir layouts existentes sin regenerar geometria/tablas.
; BASE: AUTO_SECTORES_LT2026_v82_DRAWORDER_VLCMDF_Y_FINALIZACION_LIGERA.lsp
; REVISION v81 (2026-12-12):
;   1) Corrige el fallo de v80: activa CTAB del layout antes de leer CVPORT y
;      aplicar VPLAYER; los IDs de viewport se repiten entre layouts.
;   2) Aisla anotaciones mediante patrones de capas, sin RESET * ni barridos
;      repetidos de todas las capas por cada viewport; verifica y usa fallback
;      por nombres exactos solo si el primer metodo no pasa.
;   3) Restaura CTAB y CLAYER al terminar la auditoria; elimina el reintento
;      global duplicado porque cada viewport ya tiene fallback exacto local.
;   4) En modo gigante usa REGEN local en vez de REGENALL global, que en v80
;      forzo la regeneracion masiva de mas de 131 mil entidades.
;   5) Conserva la omision de copias KM20 y la paginacion independiente T01...Txx.
; BASE: AUTO_SECTORES_LT2026_v80_GIGANTES_KM20_OMITIDO_VERIFICACION_OPTIMIZADA.lsp
; REVISION v80 (2026-12-12):
;   1) En sectores gigantes se omite la copia COM de KM20: era un paso auxiliar
;      que recorria y copiaba textos uno por uno antes de crear mapas/tablas.
;      Las progresivas fuente siguen intactas en C-ROAD-STAN-MAJR; no se duplican.
;   2) La verificacion de anotaciones de paneles consolida el conteo en una
;      seleccion filtrada unica, en vez de hacer cuatro exploraciones globales
;      del Modelo por cada panel.
;   3) Se calcula antes de modificar layouts el total de hojas T requeridas y
;      se bloquea de forma preventiva si excede el limite operativo de 99.
;   4) Se conservan las comprobaciones de geometria, numeracion, halos, lados,
;      viewports, tablas y aislamiento; los sectores normales conservan KM20.
; BASE: AUTO_SECTORES_LT2026_v79_TABLAS_SEPARADAS_GIGANTES.lsp
; REVISION v79 (2026-12-12):
;   1) En sectores gigantes, FULLPP ya no dibuja una tabla completa de cientos
;      de filas en Modelo ni en el layout cartografico de origen.
;   2) Todas las tablas de sectores gigantes se generan en layouts T01...Txx,
;      con un maximo de 48 vertices por hoja y dos bloques legibles.
;   3) Cada layout cartografico se verifica sin entidades de la capa de tabla
;      y con el viewport CUADROS apagado.
;   4) Cada hoja T verifica cantidad exacta de textos, lineas, fondos SOLID y
;      numeracion unica del rango de vertices que le corresponde.
;   5) Un error al copiar KM20 deja aviso y no cancela la creacion de tablas
;      ni bloquea por si solo la exportacion.
;   6) Sectores normales conservan su procedimiento de tablas y anotaciones.
; BASE: AUTO_SECTORES_LT2026_v78_MODELO_UNICO_ACELERADO.lsp
; REVISION v78 (2026-12-12):
;   1) Corta la busqueda de ubicacion de distancias al hallar la primera posicion
;      libre; conserva el mismo orden de candidatos y el fallback exhaustivo.
;   2) Acelera vertices con una comprobacion de colision de salida temprana y
;      fallback identico cuando no existe ninguna posicion libre.
;   3) En modo gigante, evita repetir DRAWORDER global y REGENALL por cada layout.
;      La ordenacion del Modelo se aplica una sola vez y cada layout solo actualiza
;      localizador, overrides y mascaras de Papel.
;   4) Sectores normales mantienen intacta la finalizacion original.
; BASE: AUTO_SECTORES_LT2026_v77_MODELO_UNICO_GIGANTES.lsp
; REVISION v77 (2026-12-12):
;   1) Solo sectores que necesitan mas de un panel usan MODELO UNICO.
;   2) FULLPP coloca vertices, halos y distancias una sola vez en Modelo.
;      Cada anotacion se asigna durante esa misma pasada a la capa de su panel.
;   3) Los viewports gigantes usan escala cartografica fija 1:1000 y solo
;      cambian centro/encuadre; no vuelven a calcular ni dibujar anotaciones.
;   4) Las progresivas KM20 se copian una sola vez y se asignan a un panel.
;   5) Se verifica el plan de paneles, la asignacion de vertices/lados,
;      los conteos por panel y el aislamiento VP antes de exportar.
;   6) El plan y FULLPP usan la misma geometria normalizada y el mismo orden.
;   7) El reintento antiguo por panel queda desactivado para modo gigante.
;   8) Sectores que no requieren subdivision conservan el flujo v74.1.
; REVISION v74.1 (2026-12-12):
;   1) Conserva la regeneracion por paneles y la proteccion de AUTO_TODO de v72.
;   2) Verifica vertices, halos y lados PANEL POR PANEL; no basta el total global.
;   3) En sectores normales, AUTO_TODO conserva un reintento de regeneracion.
;      En sectores gigantes no se redibujan paneles si falla la generacion unica.
;   4) El aislamiento VP se valida por separado de las tablas y se reintenta una vez.
;   5) Usa SECTORES_180_REGISTROS_ACTUALIZADO.csv como archivo predeterminado.
; REVISION v72 (2026-12-11):
;   1) Agrega regeneracion segura de anotaciones faltantes para todos los paneles
;      usando la misma geometria/particion comercial de AUTO_TODO.
;   2) Verifica que cada vertice, halo y lado se haya generado antes de exportar.
;   3) REPARAR_ZOOMS_SECTOR puede regenerar anotaciones con el nuevo comando separado.
; REVISION v70 (2026-12-11):
;   1) Sustituye la estrategia Freeze "*" + lista blanca por VPLAYER Reset "*"
;      y congelacion selectiva solo de capas de anotaciones heredadas/ajenas.
;   2) Conserva la visibilidad global de las capas cartograficas y recupera las
;      que se ocultaron en viewports de v68/v69.
;   3) Verifica el aislamiento consultando los handles DXF 331 de cada viewport.
;   4) Integra la misma rutina segura en AUTO_TODO y REPARAR_ZOOMS_SECTOR.
;   5) Agrega DIAG_ANOTACIONES_PANEL para medir alturas y estados VP Freeze.
; REVISION v65 (2026-12-11):
;   1) Corrige el error exacto "bad argument type: consp 48": LAST ya devuelve
;      el ultimo registro; se elimina CAR adicional antes de NTH en endVertex.
;   2) Agrega trazas de etapas, rango y reparto de registros antes de dibujar.
;   3) Evita enviar PSPACE cuando ya se esta en Espacio Papel.
; BASE: v64_TABLAS_CON_PROPIETARIO_Y_REPARACION.
; REVISION v63 (2026-12-11):
;   1) Corrige la estructura del IF que envolvia la creacion de continuaciones.
;      Los mensajes de cierre de pagina y el incremento del indice quedan dentro
;      del WHILE, pero fuera del IF de captura de errores.
; BASE: v62_TRAZA_CONTINUACIONES_TABLAS.
; REVISION v62 (2026-12-11):
;   1) Instrumenta el inicio, resultado y salida de cada hoja T01...Txx.
;   2) Captura errores locales al crear una continuacion sin perder el diagnostico.
;   3) Recorre las paginas de forma explicita y detiene solo si no existe la
;      primera hoja fuente, evitando depender de una condicion silenciosa.
; BASE: v61_DIAGNOSTICO_TABLAS_SIN_REPETICION.
; REVISION v61 (2026-12-11):
;   1) Elimina la segunda configuracion redundante de paneles cuando la primera
;      devuelve NIL; ahora el motivo queda visible y no duplica el procesamiento.
;   2) Registra el resultado de cada hoja de continuacion T01...Txx y el conteo
;      final, para detectar exactamente que pagina no supera la validacion.
;   3) Reconoce la escala del localizador en su capa dedicada, evitando un aviso
;      falso en las hojas que tienen la escala dibujada como etiqueta independiente.
; BASE: v60_OPTIMIZACION_ANOTACIONES_TABLAS.
; REVISION v60 (2026-12-11):
;   1) Cada panel dibuja solo los vertices y lados que contiene; conserva indices
;      originales y evita repetir anotaciones de la misma interseccion.
;   2) Las progresivas usadas como obstaculos se filtran por el rectangulo del panel.
;   3) Las continuaciones de tabla se paginan en hojas extra de 48 vertices,
;      repartidas en dos bloques de hasta 24 filas y con numeracion de rango.
;   4) El propagador de errores usa QUIT, no la llamada inexistente (ERROR ...),
;      y conserva el manejador *error* del comando para restaurar AutoCAD.
; BASE: v59_CORRECCION_DIVISION_ESCALA_1000.
; REVISION v59 (2026-12-11):
;   1) Corrige anidamiento de IF/PROGN: failSplit solo se activa si no se
;      pudieron generar paneles (antes se activaba tambien en caso exitoso).
;   2) Cierra el FOREACH de intersecciones antes de crear layouts: todas las
;      intersecciones se calculan primero y la configuracion de laminas corre
;      una sola vez, sin reprocesar layouts por cada interseccion.
;   3) Verifica que la cantidad de registros añadidos coincida con los paneles
;      calculados; informa la interseccion concreta si falla.
;   4) Dibuja contornos auxiliares solo despues de validar la particion.
;   5) Mantiene umbral 1:1000 inclusive, tablas independientes y criterio de 25 vertices.
; BASE: AUTO_SECTORES_LT2026_v58_DIVISION_AUTOMATICA_1000.lsp.
; REVISION v55 (2026-12-08):
;   1) Corrige el error consp de v54: LAST devuelve el punto final; no se debe
;      aplicar CAR al punto final en distancia/poligono ni en cruces de lados.
;   2) Mantiene AFECTACIONES2 como fuente prioritaria de la afectacion.
;   3) Si falta AFECTACIONES2, puede usar contornos cerrados de M_Pluma 0.10
;      (polilinea o limite poligonal DXF de HATCH), vinculados al predio padre.
;   4) La geometria secundaria se copia a una LWPOLYLINE temporal por sector;
;      no modifica el DWG fuente ni convierte Predios_Afectados en afectacion.
;   5) DV_GIS solo confirma relacion espacial; una linea abierta no crea area.
;      Si falta un contorno cerrado compatible, la generacion se detiene de forma segura.
; BASE: v54_CORRECCION_AFECTACIONES2_VIR.
; REVISION v54 (2026-12-08):
;   1) AFECTACION solo puede seleccionar polilineas cerradas de AFECTACIONES2.
;      Predios_Afectados se usa unicamente como referencia para encontrar la
;      interseccion hija y nunca como poligono de hatch/vertices/encuadre.
;   2) Si la etiqueta cae dentro del predio pero fuera de la interseccion,
;      vincula la AFECTACIONES2 que solapa ese predio; respaldo por distancia
;      geometrica real a lados (no por bounding box). Si no hay candidata,
;      falla de forma segura en vez de generar el plano del predio completo.
;   3) Se conserva la visibilidad cartografica de Predios_Afectados y el resto
;      del flujo de layouts, anotaciones, tablas, multilaminas y exportacion.
; BASE: v53_JERARQUIA_VERTICES_A3.
; REVISION v51 (2026-12-07):
;   1) Las distancias pasan a una altura objetivo legible para A3 (1.00-1.15 mm
;      desde 1:400; 0.82-1.00 mm en escalas menores), siempre subordinadas
;      a los numeros de vertices con una diferencia minima del 40%.
;   2) La deteccion de colisiones del MLeader amplia las cajas de etiquetas E/N,
;      usa dimensiones conservadoras del MText y verifica la caja despues del
;      desplazamiento; busca hasta 150 mm solo en Y y conserva X y puntas.
; BASE: v50_ANCHO_TABLAS_CONTINUACION.
; BASE: v49_TABLAS_MLEADER_LOCALIZADOR_JERARQUIA.
; REVISION v49 (2026-12-07):
;   1) La tabla de continuacion (26+ vertices) distribuye sus filas a lo largo
;      de toda la altura util del viewport y amplia moderadamente letra/glifo.
;   2) Los textos de ambos MLeader muestran siempre el codigo base del sector,
;      sin sufijos internos de layout (_02, _03, etc.).
;   3) El MLeader principal estima la caja del texto desde TextWidth/TextHeight
;      y el extremo de las ramas; evita etiquetas GRILLA_COORD y hatch proyectado,
;      ajustando solo Y y conservando fijas las puntas con rollback seguro.
;   4) En el viewport 1:25,000 la cartografia negra pasa a gris ACI 8 y 0.13 mm;
;      DV_GIS mantiene su azul y su grosor original.
;   5) Los vertices quedan al menos 40% mayores que las distancias; se reduce
;      primero la distancia, con minimo impreso de 0.70 mm.
; BASE: v48_JERARQUIA_VERTICES_ESCALA_400.
; BASE: v47_LIMPIEZA_TABLA_HALO_VERTICES.
; REVISION v45 (2026-12-07):
;   1) Hasta 25 vertices, el cuadro UTM permanece en la lamina cartografica.
;      Desde 26 vertices, la lamina de mapa queda sin cuadro y se agrega una
;      continuacion de tablas, con dos bloques consecutivos a ancho completo del viewport grande.
;   2) La continuacion conserva el membrete/indice y el viewport 1:25,000;
;      apaga el viewport grande y coloca las tablas dentro del viewport grande; el localizador y la leyenda
;      permanecen en su zona independiente del layout.
;   3) Las nuevas laminas se incluyen en las exportaciones PDF/DWG; los procesos
;      finales de mapa no reactivan el viewport grande de la hoja de tablas.
; BASE: v44_L53_KM20_VERTICES.
; REVISION v44 (2026-12-07):
;   1) La capa L53 queda por encima del hatch gris, pero debajo de la grilla
;      del viewport y de los rótulos/marcas de kilometraje cada 20 m.
;   2) Cada rótulo KM20 recibe una marca de punto (cruz + círculo) centrada
;      exactamente en la coordenada de inserción de la progresiva original.
;   3) Para escalas del viewport principal desde 1:400, los vértices
;      ganan prioridad (mínimo 1.80 mm en papel) y las distancias se reducen
;      a aprox. 40% de la altura base, con mínimo legible de 0.65 mm en A3.
; BASE: v43_NOMBRE_FONDO_AREA_HA (fondo blanco completo del nombre y área en Ha).
; REVISION v42 (2026-12-06):
;   1) Agrega BG_84 a la lista blanca del viewport de ubicacion 1:25,000.
;      El aislamiento final congelaba todas las capas y no descongelaba BG_84,
;      por lo que sus polilineas desaparecian aunque BG_84_TEXTO estuviera separado.
;   2) BG_84_TEXTO permanece fuera de la lista visible y se conserva oculto
;      en el viewport pequeno. Las polilineas BG_84 quedan visibles.
; BASE: v41_DISTANCIAS_SIEMPRE_LEGIBLES (incluye correccion de orientacion de
;      distancias, BG_84_TEXTO separado y numeros de vertices ampliados),
;      mas las correcciones DWG validadas en v39.
; REVISION v39 (2026-12-06):
;   1) Corrige la lectura del vector DXF 16 de VIEWPORT: se trata como punto 3D,
;      no como tres grupos separados 16/26/36. Evita ABS/NUMBERP sobre una lista.
;   2) Los DWG existentes solo se consideran validos si contienen la marca v39
;      USERI1=3906, el numero esperado de layouts y todos los layouts del sector.
;      Los DWG antiguos/sin marca se regeneran en lugar de conservarse por tamaño.
;   3) La exportacion DWG captura errores y no interrumpe la continuacion de AUTO_TODO.
;   4) La marca se escribe solo en la copia temporal, nunca en el dibujo maestro.
; FUNCION BASE v38:
;   - DWG independiente por sector; Modelo recortado por la union de viewports.
;   - Entidades que cruzan el limite se conservan completas.
;   - Se respetan visibilidad global y capas congeladas por viewport (DXF 331).
;   - Se conservan todos los layouts del sector y se elimina el resto.
;   - PDF y DWG se verifican por separado; la limpieza requiere ambos validos.
; AUTO_SECTORES_LT2026_v37_ESCALA_TABLA_LADO.lsp (base)
; REVISION v35 (sobre v34):
;   1) Fondo blanco opaco detras del texto ESCALA del plano y del localizador.
;   2) Etiqueta "ESCALA: 1/25,000" en la esquina inferior derecha del viewport pequeno.
;   3) Colores VP del localizador: cartografia negra (ACI 7), DV_GIS azul (ACI 5);
;      Multileader en Papel permanece con su color propio.
;   4) Numeros de vertices ampliados y circulos/textos enviados al frente del hatch gris.
;   5) Kilometrajes filtrados desde C-ROAD-STAN-MAJR, al mismo tamano que vertices.
;
; REVISION v34 (sobre v33):
;   1) Escalas comerciales redondeadas, seleccionadas independientemente por interseccion.
;   2) Corrige el factor 1000 del denominador; evita ESCALA 1/0 y escalas fraccionarias.
;   3) El cuadro UTM se dibuja directamente en Espacio Papel, no mediante mapeo de Modelo.
;   4) Refuerza aislamiento del viewport pequeno y genera leader por interseccion.
;   5) Oculta HATCH originales de AFECTACIONES2 y muestra copias de sus polilineas 3D.
;   6) Restablece el orden visual: hatch gris y contorno negro sobre el contexto cartografico.
;   7) Limpia textos heredados del viewport de localizacion y recrea el nombre una sola vez.
;   8) Los textos de vertices usan un estilo dedicado Arial Bold (arialbd.ttf).
;   9) Los tamanos de vertices/distancias se recalculan por interseccion y escala;
;      los vertices se limitan a 0.95-1.70 mm y las distancias son menores.
;  10) La tabla UTM redistribuye el ancho para dar mas espacio a Este/Norte y
;      muestra el resumen en orden: area total, area afectada, perimetro afectado.
;  11) Se copian solo MTEXT validos de C-ROAD-STAN-MAJR dentro de cada viewport;
;      se convierten a negro, altura igual a vertices y filtro 68+750/770/790...
;
; REVISION v31:
;   1) Se elimina el limite de escala 1:1000. Se calcula un denominador comun
;      suficiente para la mayor geometria afectada individual, no para el bbox global.
;   2) Una lamina/PDF por cada polilinea afectada independiente: no se tesela
;      el bounding box total en una cuadrícula artificial.
;   3) Cada lamina se centra en su propia geometria y recibe su cuadro UTM
;      regenerado exclusivamente con los vertices de esa geometria.
;   4) El viewport de localizacion conserva CODIGO en su Multileader; el nombre
;      del sector se dibuja aparte, sin prefijo, fuera del leader y con fondo blanco.
; REVISION v30 (sobre v29):
;   1) Prioriza papel A3 en el ploteo (usa el medio A3 disponible del PC3).
;   2) Mantiene una lamina por poligono afectado; la escala no tiene limite 1:1000.
;   3) Diferencia los rótulos: viewport principal = AREA AFECTADA;
;      viewport de localizacion = CODIGO + nombre del SECTOR.
;   4) Numeros de vertices un poco mayores que las cotas de lados.
;   5) Prepara capas de vivienda por sector y tramado ANSI31 cuando existan
;      polilineas cerradas en la capa Viviendas.
;   6) Copia predios colindantes completos desde una capa predial configurable,
;      con contorno verde fino, excluyendo los predios que contienen afectaciones.
;   7) v30 dividia por paneles de una cuadrícula; v31 reemplaza ese criterio
;      por una lamina por geometria afectada individual, sin limite fijo de escala.
;   8) Incluye DIAG_CAPAS_PLANOS para identificar capas fuente, eje vial y bloques.
; REVISION v29 (sobre v28):
;   1) PROG. INICIAL / PROG. FINAL: reconoce tags con/sin puntos o espacios,
;      conserva el valor CSV, normaliza km + progresiva y reduce solo esas alturas.
;   2) TITULARES: nombres en lineas independientes, texto al 78% y columnas MText
;      desactivadas para evitar que los dos titulares se mezclen.
;   3) El par VEGA DE EUSTAQUIO SEGUNDA I. / EUSTAQUIO ZAVALETA AUSBERTO ALEJANDRO
;      queda expresamente separado en dos renglones.
;
; REVISION v28 (sobre v27):
;   1) Actualiza tambien la segunda Multileader colocada en el viewport pequeno vpUbic.
;   2) La identifica por su caja de seleccion dentro del rectangulo fisico del viewport,
;      dando prioridad al texto AFECTADA y al color rojo si existen varias anotaciones.
;   3) Calcula las puntas con la transformacion WCS->DCS->PSDCS especifica de vpUbic,
;      para que cada llamada termine en el centro de cada relleno gris.
;   4) Actualiza el texto al final como "AREA AFECTADA: <codigo del layout>".
;   5) Si no hay una candidata unica en ese viewport, informa y no modifica otra entidad.
;
; La Multileader principal y el resto de AUTO_TODO, hatch, tabla, grilla, exportacion
; PDF y limpieza se conservan de la version v27.
;
; REVISION v19 (sobre v18):
;   1) AUTO_TODO conserva la capa HATCH dinamica de cada sector al reaplicar VPLAYER;
;      antes descongelaba AUTO_AFEC_HATCH (capa generica), ocultando AUTO_SEC_<codigo>_HATCH.
;   2) FILLMODE=1 para que los HATCH SOLID se muestren y se tracen rellenos.
;   3) Preguntas Si/No normalizadas sin distinguir mayusculas/minusculas.
;   4) Si se elige borrar tras PDF, solo despues de verificar el PDF se elimina el layout
;      y las entidades generadas de ese sector: poligono, hatch, vertices, cuadro guia,
;      numeros, distancias, tabla y grilla. Se conservan las fuentes GIS originales.
;   5) El borrado de objetos y capas se informa y queda registrado por sector.
;
; REVISION v18 (sobre v17):
;   1) EXPORTAR_PDFS ya NO reconstruye el sector en TEMP_EXPORT_PDF. Exporta directamente
;      el layout existente cuyo nombre coincide con el CODIGO del CSV; conserva al 100%
;      los viewports, tabla, mascara, grilla, membrete y escalas ya generadas por AUTO_TODO.
;   2) Corrige la secuencia de -PLOT: tras el PC3 responde SI a "Write plot to a file?",
;      luego entrega la ruta PDF, NO guarda cambios accidentales al layout y confirma plot.
;   3) Comprueba que cada PDF exista y tenga tamaño mayor que cero; el reporte distingue
;      layout inexistente de error de ploteo. No limpia, modifica ni recrea layouts.
;
; REVISION v17 (sobre v16):
;   1) Elimina FBOUNDP (no existe en AutoLISP) que abortaba PROBAR_SECTOR justo
;      antes de ajustar/apagar el viewport CUADROS y antes de crear la mascara en Papel.
;   2) Carga Visual LISP y configura PlotViewportsFirst mediante COM con manejo
;      explicito de errores; verifica el valor TRUE antes de seguir.
;   3) No continua con la tabla final si no se confirma el orden de trazado; evita
;      dejar una tabla temporal en Modelo aparentando que la mascara no funciona.
;   4) Aumenta los textos del viewport principal: vertices 2.5 mm y distancias 2.1 mm.
;
; REVISION v16 (sobre v15):
;   1) Corrige el orden de trazado: los viewports van primero y el Espacio Papel al final.
;      La version anterior hacia lo contrario y dejaba el mapa por encima de la tabla.
;   2) Crea siempre un SOLID vectorial blanco truecolor en Espacio Papel, debajo de
;      lineas y textos; ya no depende de WIPEOUT ni de un driver raster.
;   3) Activa el PViewport mediante ActivePViewport antes de cambiar Height/Center,
;      y restaura el viewport activo anterior.
;   4) Apaga CUADROS con Display y DXF 68=0, verificando el resultado.
;   5) Redimensiona tambien el contorno de recorte grupo 340 cuando existe.
;
; v34 (2026-12-06):
;   1) Anotaciones de vertices y distancias regeneradas por lamina con la escala
;      propia de cada interseccion; evita textos gigantes al reutilizar escalas distintas.
;   2) Numeros de vertices en estilo de fuente negrita dedicado.
;   3) Alturas adaptativas: vertices segun longitud impresa de lados adyacentes;
;      distancias segun longitud de cada lado, con minimos/maximos legibles.
;   4) Tabla mas legible: ancho de texto compacto, columnas redistribuidas y resumen
;      en orden AREA TOTAL, AREA DE AFECTACION, PERIMETRO DE AFECTACION.
;   5) Copia MText de C-ROAD-STAN-MAJR al viewport principal por lamina, en negro,
;      a la misma altura de vertices y filtrados cada 20 m (anclaje 68+750, 68+770...).
; REVISION v37 (2026-12-06):
;   1) Sube la etiqueta ESCALA del viewport pequeno sin desplazarla hacia la izquierda:
;      margen vertical propio de 3.50 mm, conservando el margen derecho.
;   2) Compacta los valores de la columna LADO (10-11, sin espacios) sin reducir
;      la altura de texto de la tabla, y ensancha esa columna a costa de pequenos
;      ajustes en columnas numericas que conservan su altura y alineacion.
;
; REVISION v36 (2026-12-06):
;   1) Numeros de vertices y distancias usan exactamente la altura impresa de los
;      valores numericos de la tabla de esa lamina; la tabla no se modifica.
;   2) Multileader principal en dos lineas: "AREA AFECTADA:" + codigo del plano.
;   3) Reordena al final de la preparacion de cada hoja: HATCH gris, contorno negro,
;      circulos de vertices y, finalmente, textos de vertices/distancias al frente.
;      Esta ultima pasada se ejecuta despues de la finalizacion de capas/viewports.
; REVISION v66 (2026-12-11):
;   1) Ensancha la columna LADO de 10% a 15% SOLO en tablas de continuacion.
;   2) Compensa con pequenos ajustes de ANGULO/ESTE/NORTE/DIST; no reduce
;      altura de texto ni modifica el ancho total de la tabla ni las tablas base.
; =====================================================================
; =====================================================================
; =====================================================================
; =====================================================================
 ; REVISION v13 (sobre v12):
;   1) Reconoce como viewport de tabla tanto AUTO_VP_TABLA como la capa CUADROS.
;      Se prioriza CUADROS, que es el viewport que queda en la plantilla del usuario.
;   2) Ajusta la altura fisica del viewport elegido a la altura real de la tabla,
;      conserva el borde superior y recalcula la vista al mismo ancho/alto.
;   3) Coloca una mascara WIPEOUT blanca en Papel debajo de las lineas/textos de la
;      tabla y por delante del contenido del viewport; las lineas del Modelo quedan
;      tapadas incluso si siguen activas o hay capas que VPLAYER no consigue aislar.
;   4) La mascara cubre tambien el margen interno del viewport para evitar que se
;      filtren trazos en los bordes. WIPEOUTFRAME=0 evita un contorno impreso.
;   5) Ya no elimina el viewport de tabla: lo conserva, redimensiona y enmascara.
;
; REVISION v12 (sobre v11):
;   1) El viewport de la tabla se usa solo para leer ubicacion/ancho y despues se ELIMINA.
;      Ningun MVIEW queda debajo de la tabla mostrando entidades del Modelo.
;   2) Se limpia toda el area reservada en Papel antes de redibujar la tabla, incluyendo
;      residuos en capas antiguas o en la capa 0.
;   3) La polilinea cian AUTO_AFEC_CUADRO / AUTO_SEC_*_CUADRO se regenera con los limites
;      exactos de la tabla compacta; el borde inferior queda en la ultima fila.
;   4) Si se vuelve a ejecutar FULLPP_AUTO, recupera la posicion de la tabla existente
;      aunque ya no haya viewport y la reemplaza en el mismo sitio.
;
; REVISION v10 (sobre v9):
;   1) vpTabla se redimensiona fisicamente a la proporcion exacta de cada tabla,
;      manteniendo fija la esquina superior y sin dejar marco/espacio vacio debajo.
;   2) Aislamiento reforzado de vpTabla: cambia temporalmente CLAYER antes de congelar
;      todas las capas, para que la capa 0 u otra capa actual no filtre geometria.
;   3) Alturas de numeros y distancias aumentadas ligeramente (aprox. 11-13%).
;   4) Angulos DMS con minutos/segundos de dos digitos y cierre angular corregido
;      para que la suma por poligono sea exactamente (n-2)*180 grados.
;
; REVISION v9 (sobre v8):
;   1) vpTabla muestra exclusivamente la capa de la tabla propia (no capa 0 ni guia).
;   2) Tabla UTM compacta, a todo el ancho, con columna de angulos interiores DMS.
;   3) Angulos solo en tabla; no se dibujan en el plano.
;   4) Textos/filas de tabla mas ajustados y viewport encajado a su altura real.
;
; CAMBIOS v7 (sobre v6):
;   1) AJUSTAR_FULLPP: al achicar los textos tambien los acerca al vertice / lado
;      (escalado proporcional respecto al vertice o punto medio del lado).
;   2) Capa DISTANCIA incluida: se achica en AJUSTAR_FULLPP y se descongela en el
;      viewport principal (antes quedaba congelada por VPLAYER).
;   3) ENCAJAR_TABLA / AJUSTAR_FULLPP: la esquina superior de la tabla coincide con la
;      esquina superior del cuadro de tabla (viewport de MARCAR_CUADRO_TABLA).
;   4) Textos en NEGRO: AJUSTAR_FULLPP los pone en negro y el comando nuevo
;      TEXTOS_NEGRO lo hace en Modelo (capas FULLPP o todos los textos).
;   5) EXPORTAR_PDFS: encaja la tabla en vpTabla antes de plotear y nombra cada PDF
;      con el codigo (= nombre del layout). Comando nuevo EXPORTAR_LAYOUTS: un PDF por
;      layout existente, con el nombre del layout.
;   6) Viewport de ubicacion (1/25,000): VERTICES, ANGULOS, DISTANCIA y DATOS_TECNICOS
;      congeladas (ya no sale la mancha negra de la tabla).
;   7) Grilla de coordenadas E/N en el Espacio Papel (capa GRILLA_COORD): automatica al
;      generar/exportar/ajustar y con el comando GRILLA_COORD.
;   8) AJUSTAR_FULLPP: lineweight fino (*TEXTO_LW*) en los textos para que no se vean en negrita.
; ---------------------------------------------------------------------
; AUTO_SECTORES_LT2026_v6.lsp (base)
; Base probada de v4 + Integracion completa con FULLPP (AutoCAD LT 2026 ES/EN)
;   - Mantiene intacto todo el motor que funcionaba bien en v4:
;       * Lectura de CSV (separador |, con autodeteccion ; / , de respaldo)
;       * Prioridad de poligonos (incluidas 3D Polylines) en AFECTACIONES2
;       * Polilinea 2D normal cerrada verde #139B48 + Hatch solido gris #939598
;       * Aislamiento VPLAYER estricto (DV_GIS, L53, polilinea, hatch)
;       * Membrete completo (14 atributos reales) + Textos sueltos (TITULARES, ESCALA)
;       * PROBAR_SECTOR (por defecto fila 2, clona sin sobreescribir plantilla)
;       * GENERAR_LAYOUTS (con 2da pasada VPLAYER) y EXPORTAR_PDFS
;   - SOLUCION COMPLETA PARA FULLPP (2 problemas resueltos):
;       1) Genera en Espacio Modelo, al lado del poligono verde 2D (fuera de vpMain),
;          el rectangulo guia cian para la tabla (capa no imprimible), vinculado
;          a un viewport dedicado de tabla (capa AUTO_VP_TABLA, no imprimible).
;          Pre-crea y configura VPLAYER para VERTICES, ANGULOS y DATOS_TECNICOS:
;            - vpMain  muestra: DV_GIS, L53, polilinea verde, hatch, VERTICES, ANGULOS
;            - vpTabla muestra: DATOS_TECNICOS (y rectangulo guia no imprimible)
;       2) Comando AJUSTAR_FULLPP: corrige automaticamente las letras/numeros
;          gigantes de FULLPP en VERTICES y ANGULOS a altura exacta en mm de papel
;          segun la escala 1/S del sector, y encaja automaticamente vpTabla
;          al cuadro generado en DATOS_TECNICOS.
; 100% AutoLISP estandar - Compatible con AutoCAD LT 2026 (ES / EN)
; =====================================================================
; COMANDOS DISPONIBLES:
;   MARCAR_CUADRO_TABLA   -> (1 sola vez) Marca con 2 clics el cuadro de tabla en plantilla
;   PROBAR_SECTOR         -> Prueba 1 sector (clona layout, genera poligono + rectangulo guia)
;   IR_FULLPP             -> Salta a Modelo centrado en poligono verde + rectangulo guia
;   AJUSTAR_FULLPP        -> Escala textos gigantes de VERTICES/ANGULOS y encaja tabla DATOS_TECNICOS
;   ENCAJAR_TABLA         -> Encuadre manual (2 clics) del viewport de tabla si deseas retocar
;   GENERAR_LAYOUTS       -> Clona layouts aislando cada sector con VPLAYER
;   EXPORTAR_PDFS         -> Exporta PDFs directos limpiando cada sector
;   AUTO_TODO             -> TODO automatico por sector: layout + FULLPP + ajuste + grilla + PDF (101 sectores)
;   TEXTOS_NEGRO          -> Pone en color negro los textos de FULLPP (o todos los del Modelo)
;   GRILLA_COORD          -> Dibuja grilla de coordenadas (E / N) sobre el viewport principal
;   EXPORTAR_LAYOUTS      -> Un PDF por layout (nombre = layout), tal como tienes cada layout
 ;   LIMPIAR_AUTO_SECTORES -> Borra polilineas 2D, hatches, cuadros guia y vertices automaticos
;   LIMPIAR_SECTOR_GENERADO -> Limpia objetos de un sector AUTO_SEC_<codigo> (sin tocar GIS)
; =====================================================================

;; ---------------- CONFIGURACION EDITABLE ----------------
(setq *LAYOUT_BASE*      "Layout1-Plano_0067")
(setq *CAPA_ETIQUETAS*   "P_AFECTAD4Anno")
(setq *CAPA_AFECT_PRI*   "AFECTACIONES2")
(setq *CAPA_HATCH_AFECT_FALLBACK* "M_Pluma 0.10")
(setq *AS_DVGIS_INDEX* nil)
(setq *CAPA_POLIGONOS*   "AFECTACIONES2,Predios_Afectados,BG_84")
(setq *BLOQUE_MEMB*      "MEMBRETE")
;; Ajustes exclusivos del rotulo; no afectan textos del mapa ni de la tabla.
(setq *MEMBRETE_PROG_MM*       1.35)  ; Altura fija de progresivas en mm de papel
(setq *TITULARES_NOMBRE_SCALE* 0.78)  ; Nombres al 78% del encabezado TITULARES

;; Requisitos nuevos de presentacion
(setq *ESCALA_MAX_VP*      nil) ; Sin limite maximo de escala
(setq *A3_FORZAR*          T)      ; Seleccionar medio A3 del PC3 al exportar
(setq *A3_MEDIA_PREFERIDA* "ISO_A3")
(setq *CAPA_VIVIENDAS*     "Viviendas")
(setq *VIVIENDAS_HATCH*    T)
(setq *VIVIENDAS_HATCH_SCALE* 1.0)
(setq *VIVIENDAS_HATCH_ANG*   45.0)
(setq *VIVIENDAS_BORDE_LW*    25)  ; 0.25 mm, borde ligeramente mas grueso
(setq *CAPAS_PREDIOS_COMPLETOS* '("PREDIOS" "PREDIOS_COMPLETOS" "PREDIOS_CATASTRALES" "NACIONAL_01" "NACIONAL" "PARCELAS" "LOTES"))
(setq *CAPA_EJE_VIA*      "L53") ; Capa candidata; verificar que represente el eje vial

(setq *PLOTTER_PDF*      "DWG To PDF.pc3")

;; Capas fijas que SIEMPRE quedan visibles en el viewport principal
(setq *CAPAS_FIJAS_VP*   '("DV_GIS" "L53"))
;; Si necesitas agregar alguna capa extra visible (ej. grilla), agregala aqui:
(setq *CAPAS_EXTRA_VP*   '())

;; Capas legacy de FULLPP externo: no se muestran en los nuevos layouts
(setq *CAPAS_FULLPP_MAPA*  nil)
;; Capas legacy de FULLPP externo: no se muestran en los nuevos layouts
(setq *CAPAS_FULLPP_OCULTAS* '("ANGULOS"))
(setq *CAPAS_FULLPP_TABLA* nil)
;; Capas de FULLPP que NO deben verse en el viewport de ubicacion (1/25,000)
;; (a esa escala la tabla y los textos se ven como una mancha negra)
(setq *CAPAS_UBIC_OCULTAS* '("VERTICES" "ANGULOS" "DISTANCIA" "DATOS_TECNICOS" "BG_84_TEXTO"))
;; En el viewport de localizacion se muestran unicamente capas cartograficas limpias.
;; No se incluye AFECTACIONES2 para evitar que sus HATCH de origen se impriman.
(setq *CAPAS_UBIC_VISIBLES* '("DV_GIS" "L53" "BG_84" "PREDIOS AFECTADOS"
                                "PREDIOS_AFECTADOS" "Predios_Afectados"))
(setq *AS_LAST_AFECT3D_LAYER* nil)

;; Capas temporales usadas en PROBAR_SECTOR y EXPORTAR_PDFS
(setq *CAPA_POLY2D*      "AUTO_AFEC_POLY2D")
(setq *CAPA_HATCH*       "AUTO_AFEC_HATCH")
(setq *CAPA_VERTICES*    "AUTO_AFEC_VERT")
(setq *CAPA_CUADRO_GUIA* "AUTO_AFEC_CUADRO")

;; Capa del Viewport del Cuadro de Datos Tecnicos en Paper Space (no imprimible)
(setq *CAPA_VP_TABLA*    "AUTO_VP_TABLA")
(setq *CAPA_VP_TABLA_ALT* "CUADROS") ; capa de viewport de tabla presente en la plantilla del usuario
(setq *CAPA_VP_TABLA_VACIA* "AUTO_TABLA_VP_VACIA") ; capa vacia para apagar el contenido del viewport

;; Rectangulo guia en Espacio Modelo para FULLPP (T = activar, nil = desactivar)
(setq *MOSTRAR_CUADRO_GUIA* T)
(setq *CUADRO_COLOR_ACI*    4)              ; Cian en pantalla (capa no imprimible)
(setq *TABLA_ANCHO_MM*      115.0)          ; Ancho respaldo (mm) si aun no creaste vpTabla
(setq *TABLA_ALTO_MM*       75.0)           ; Alto respaldo (mm) si aun no creaste vpTabla
(setq *BLOQUEAR_VP_TABLA*   T)              ; Bloquear vpTabla tras encuadrar

;; Alturas de texto en PAPEL (mm) por defecto al ejecutar AJUSTAR_FULLPP
(setq *FULLPP_VERT_MM*   1.8)               ; Vertices (P1, P2...) en mm de papel
(setq *FULLPP_ANG_MM*    1.5)               ; Angulos en mm de papel
(setq *FULLPP_DIST_MM*   1.5)               ; Distancias (capa DISTANCIA) en mm de papel
(setq *FULLPP_REESCALAR_POS* T)             ; T = al achicar, acerca cada texto a su vertice / lado
(setq *DIST_LADO*            "FUERA")      ; Textos de DISTANCIA: "FUERA" o "DENTRO" de la poligonal
(setq *DIST_OFFSET_H*        0.75)         ; Separacion del centro del texto al lado (x altura del texto)
(setq *AS_DISTUSED*          nil)          ; (interno) lados que ya tienen su texto de distancia
(setq *FULLPP_RADIO_MAX*     12.0)          ; Un texto mas lejos que (12 x su altura) de la
                                            ; poligonal se considera de otro sector y se ignora

;; Lineweight de los textos que procesa AJUSTAR_FULLPP (centesimas de mm: 9=0.09, 13=0.13, 18=0.18)
;; nil = no tocar el lineweight
(setq *TEXTO_LW*         13)

;; Grilla de coordenadas en el Espacio Papel sobre el viewport principal
(setq *GRILLA_ACTIVA*    T)                 ; T = dibujar grilla al generar/exportar sectores
(setq *CAPA_GRILLA*      "GRILLA_COORD")
(setq *GRILLA_MM*        60.0)              ; Separacion deseada entre lineas (mm de papel)
(setq *GRILLA_INTERVALO* nil)               ; nil = automatico | numero = metros fijos (ej. 100.0)
(setq *GRILLA_TXT_MM*    2.0)               ; Altura del texto de coordenadas (mm de papel)

;; ---------------- AUTO_TODO: como se ejecuta FULLPP en cada sector ----------------
;; AUTO_TODO usa FULLPP_PROPIO y no abre la ventana de dialogo del FULLPP externo.
;; Los argumentos siguientes se conservan solo por compatibilidad con versiones previas.
;; nil  = MODO MANUAL (recomendado)
;; lista = MODO AUTOMATICO: se envian estas respuestas a FULLPP sin intervenir. Elementos:
;;        'POLY = poligono verde | 'RECT = cuadro cian | 'RECT_TL = esquina sup-izq del cuadro
;;        'RECT_BL = esquina inf-izq | 'RECT_CEN = centro del cuadro | 'POLY_CEN = centro del poligono
;;        'ENTER = Enter | "texto" = texto literal
;;        Ejemplo: (setq *FULLPP_ARGS* '(RECT POLY ENTER))
(setq *FULLPP_ARGS*      nil)
(setq *FULLPP_CMD*       "FULLPP")          ; nombre del comando de FULLPP
(setq *FULLPP_VLX*       nil)               ; ruta completa de FULLPP2020.VLX si hay que cargarlo
                                            ; ej. "C:/LISP/FULLPP2020.VLX"  (nil = buscarlo en rutas de soporte)
(setq *AUTO_PARAR_SI_FALLA* T)              ; T = detener AUTO_TODO si FULLPP no genera nada en 2 sectores seguidos
(setq *AS_FULLPP_LASTMSG*   nil)            ; (interno) ultimo mensaje de la linea de comandos tras FULLPP
(setq *FULLPP_PRESELECT* T)                 ; T = deja seleccionados poligono y cuadro antes de llamar a FULLPP
(setq *AS_BATCH_NEXT*    nil)               ; (interno) fila desde la que continuar AUTO_TODO
(setq *AUTO_AISLAR_SECTOR* T)              ; T = oculta temporalmente los poligonos de otros sectores mientras corres FULLPP
(setq *AS_ISOLADO*       nil)               ; (interno)
(setq *AS_BATCH_ACTIVO*  nil)               ; (interno) T mientras corre AUTO_TODO (evita regeneraciones inutiles)
;; Equipos lentos: AUTO_TODO trabaja de a UN sector a la vez, sin plot en segundo plano,
;; sin regeneraciones globales, y guarda el DWG cada N sectores (nil = no guardar)
(setq *AUTO_GUARDAR_CADA* 10)

;; Textos en negro (AJUSTAR_FULLPP y TEXTOS_NEGRO)
(setq *TEXTOS_A_NEGRO*   T)                 ; T = AJUSTAR_FULLPP tambien pone los textos en negro
(setq *CAPAS_TEXTO_NEGRO* '("VERTICES" "ANGULOS" "DISTANCIA" "DATOS_TECNICOS"))

;; Encaje de la tabla en su viewport: esquina superior que se pega al cuadro
;; "IZQ" = esquina superior izquierda | "DER" = superior derecha | "CEN" = centrado (como v6)
(setq *TABLA_ANCLA*      "IZQ")
(setq *TABLA_MARGEN_MM*  1.0)               ; Holgura (mm de papel) entre la esquina y el borde del cuadro

;; Estilo de la polilinea 2D normal (color verde exacto de la leyenda #139B48)
(setq *POLY_COLOR_ACI*   94)                ; Aproximado indexado
(setq *POLY_TRUECOLOR*   1284936)           ; Exacto #139B48 (RGB 19,155,72)
(setq *POLY_LWEIGHT*     30)                ; 0.30 mm en impresion (DXF 370)

;; Estilo del sombreado gris solido exacto #939598 -> RGB(147,149,152) = 9672088
(setq *MOSTRAR_HATCH*    T)
(setq *HATCH_COLOR_ACI*  252)
(setq *HATCH_TRUECOLOR*  9672088)           ; Exacto #939598 (RGB 147,149,152)
;; *AS_LAST_HATCH_POLYS* se conserva entre APPLOAD para permitir reparar el sector parcial en memoria.

;; Vertices numerados automaticos: nil por defecto para usar tu LISP "FULLPP"
(setq *MOSTRAR_VERT*     nil)
(setq *VERT_COLOR_ACI*   7)
(setq *VERT_TEXT_MM*     1.4)
(setq *VERT_OFFSET_MM*   1.6)
(setq *VERT_DOT_MM*      0.35)
(setq *VERT_MIN_DIST*    0.02)
(setq *VERT_INICIO*      "SUR")

;; Modo de encuadre del plano principal: "AFECTACION" o "PREDIO"
(setq *MODO_ENCUADRE*    "AFECTACION")

;; Margen alrededor del poligono (1.30 = 30% de aire alrededor)
(setq *MARGEN_ENCUADRE*  1.30)

;; Ventana minima en metros en Espacio Modelo
(setq *MIN_VENTANA_M*    15.0)

;; Escala maxima de una lamina cartografica antes de subdividir la geometria.
(setq *AS_SPLIT_SCALE_LIMIT* 1000.0)
;; Estado del modo especial de anotacion unica para sectores multipanel.
(setq *AS_GIANT_MODEL_ONCE* nil)
(setq *AS_GIANT_PLAN_FAILED* nil)
(setq *AS_GIANT_PAGE_RECORDS* nil)
(setq *AS_GIANT_PANEL_OWNERS* nil)
(setq *AS_GIANT_POLY_COUNT* 0)
;; Escalas comerciales permitidas (1/S). La escala 1:1000 es el tope de una lamina.
;; Las geometrías que requieran un denominador mayor se subdividen por dimensiones.
(setq *ESCALAS_STD* '(10 15 20 25 30 40 50 60 75 80 100 125 150 200 250 300
                      400 500 600 650 750 800 1000 1250 1500 2000 2500 3000 4000
                      5000 6000 7500 8000 10000 12500 15000 20000 25000 30000
                      40000 50000 60000 75000 80000 100000 125000 150000 200000
                      250000 300000 400000 500000 600000 750000 800000 1000000
                      1250000 1500000 2000000))

;; Escala fija del viewport de ubicacion (VP secundario)
(setq *ESCALA_UBIC*      25000.0)

;; Fecha fija para el membrete ("" = conserva la fecha actual de la plantilla)
(setq *FECHA_PLANO*      "")

;; Nombre esperado del CSV en la misma carpeta del DWG
(setq *CSV_DEFAULT*      "SECTORES_180_REGISTROS_ACTUALIZADO.csv")

;; Estado interno del ultimo sector trabajado (usado por IR_FULLPP y AJUSTAR_FULLPP)
(setq *AS_LAST_LAYOUT*   nil)
(setq *AS_LAST_CODE*     nil)
(setq *AS_LAST_SCALE*    nil)
(setq *AS_LAST_POLYBOX*  nil)
(setq *AS_LAST_RECTBOX*  nil)

;; ---------------- FULLPP PROPIO (sin dialogo externo) ----------------
(setq *FULLPP_PROPIO*       T)
(setq *CUSTOM_VERT_MM*      1.70)      ; Numeros de vertices, mm en papel
(setq *CUSTOM_DIST_MM*      1.45)      ; Cotas de lados, mm en papel (menores que vertices; v53)
(setq *CUSTOM_CIRC_MM*      0.80)      ; Radio del circulo de vertice en papel (mm)
(setq *CUSTOM_TABLE_MM*     2.00)      ; Altura compacta de valores de tabla en papel (mm)
(setq *AS_PP_FILL_TABLE_HEIGHT* nil)      ; T solo para tablas de continuacion: ocupa toda la altura util.
(setq *AS_PP_TABLE_TEXT_SCALE* 1.0)       ; Escala tipografica temporal de la tabla.
(setq *AS_PP_TABLE_WIDTH_FACTOR* 0.74)   ; Factor horizontal base de glifo de tabla.
(setq *CUSTOM_TABLE_HEAD_MM* 2.10)     ; Altura compacta de encabezados en papel (mm)
(setq *CUSTOM_START*        "SUR")
(setq *AS_LAST_VERT_LAYER*  nil)
(setq *AS_LAST_HALO_LAYER*  nil)
(setq *AS_LAST_DIST_LAYER*  nil)
(setq *AS_LAST_TABLE_LAYER* nil)
(setq *AS_LAST_KM_LAYER*    nil)
(setq *AS_LAST_GRID_LAYER*  nil)
(setq *AS_ANN_BOXES*        nil)
;; Transformacion de las entidades de tabla desde Modelo a Espacio Papel.
(setq *AS_PP_TARGET_LAYOUT* nil)
(setq *AS_PP_MODEL_X1*      0.0)
(setq *AS_PP_MODEL_Y2*      0.0)
(setq *AS_PP_PAPER_LEFT*    0.0)
(setq *AS_PP_PAPER_TOP*     0.0)
(setq *AS_PP_MAP_SCALE*     1.0)
;; --------------------------------------------------------


;; =====================================================================
;; UTILIDADES DE TEXTO, DXF Y CAPAS (AUTOLISP PURO)
;; =====================================================================

(defun AS:trim (s / a b)
  (if (not (and s (= (type s) 'STR)))
    ""
    (progn
      (setq a 1 b (strlen s))
      (while (and (<= a b) (member (ascii (substr s a 1)) '(9 10 13 32)))
        (setq a (1+ a))
      )
      (while (and (>= b a) (member (ascii (substr s b 1)) '(9 10 13 32)))
        (setq b (1- b))
      )
      (if (> a b) "" (substr s a (1+ (- b a))))
    )
  )
)

(defun AS:digits-only-p (s / i n c ok)
  (if (or (not (= (type s) 'STR)) (= (strlen s) 0))
    nil
    (progn
      (setq i 1 n (strlen s) ok T)
      (while (and (<= i n) ok)
        (setq c (ascii (substr s i 1)))
        (if (or (< c 48) (> c 57))
          (setq ok nil)
        )
        (setq i (1+ i))
      )
      ok
    )
  )
)

(defun AS:split-char (s sep / i n cur out ch)
  (if (not (and s (= (type s) 'STR)))
    nil
    (progn
      (setq i 1 n (strlen s) cur "" out nil)
      (while (<= i n)
        (setq ch (substr s i 1))
        (if (= ch sep)
          (setq out (cons cur out) cur "")
          (setq cur (strcat cur ch))
        )
        (setq i (1+ i))
      )
      (reverse (cons cur out))
    )
  )
)

(defun AS:str-pos (needle source / i n m found)
  (if (not (and (= (type needle) 'STR) (= (type source) 'STR)))
    nil
    (progn
      (setq i 0 n (strlen needle) m (strlen source) found nil)
      (while (and (<= (+ i n) m) (null found))
        (if (= (substr source (1+ i) n) needle)
          (setq found i)
          (setq i (1+ i))
        )
      )
      found
    )
  )
)

(defun AS:strip-bom (s)
  (if (not (and s (= (type s) 'STR)))
    ""
    (if (and (>= (strlen s) 3)
             (= (ascii (substr s 1 1)) 239)
             (= (ascii (substr s 2 1)) 187)
             (= (ascii (substr s 3 1)) 191))
      (substr s 4)
      s
    )
  )
)

;; Elimina codigos internos de altura \H...; dentro de MTEXT para que DXF 40 mande
(defun AS:strip-mtext-height (s / i n out ch next j found)
  (if (not (and s (= (type s) 'STR)))
    ""
    (progn
      (setq i 1 n (strlen s) out "")
      (while (<= i n)
        (setq ch (substr s i 1))
        (if (and (= ch "\\") (< i n))
          (progn
            (setq next (substr s (1+ i) 1))
            (cond
              ((= next "\\")
                (setq out (strcat out "\\\\")
                      i (+ i 2))
              )
              ((or (= next "H") (= next "h"))
                (setq j (+ i 2) found nil)
                (while (and (<= j n) (null found))
                  (if (= (substr s j 1) ";")
                    (setq found j)
                    (setq j (1+ j))
                  )
                )
                (if found
                  (setq i (1+ found))
                  (setq out (strcat out ch) i (1+ i))
                )
              )
              (T
                (setq out (strcat out ch next)
                      i (+ i 2))
              )
            )
          )
          (setq out (strcat out ch)
                i (1+ i))
        )
      )
      out
    )
  )
)

(defun AS:fmt-scale (sc / s n)
  (setq s (itoa (fix (+ sc 0.5)))
        n (strlen s))
  (if (> n 3)
    (strcat (substr s 1 (- n 3)) "," (substr s (- n 2)))
    s
  )
)

(defun AS:path-dir (fullpath / i ch pos)
  (setq i (strlen fullpath) pos nil)
  (while (and (> i 0) (null pos))
    (setq ch (substr fullpath i 1))
    (if (or (= ch "\\") (= ch "/"))
      (setq pos i)
    )
    (setq i (1- i))
  )
  (if pos (substr fullpath 1 pos) (getvar "DWGPREFIX"))
)

(defun AS:layout-exists-p (name / up found)
  (if (not (and name (= (type name) 'STR)))
    nil
    (progn
      (setq up (strcase name) found nil)
      (foreach l (layoutlist)
        (if (= (strcase l) up) (setq found T))
      )
      found
    )
  )
)

(defun AS:code-char-p (c)
  (or (and (>= c 48) (<= c 57))
      (and (>= c 65) (<= c 90))
      (= c 45)
      (= c 95))
)

(defun AS:text-full (ed / s p)
  (setq s "")
  (foreach p ed
    (if (member (car p) '(3 1))
      (if (= (type (cdr p)) 'STR)
        (setq s (strcat s (cdr p)))
      )
    )
  )
  s
)

(defun AS:extract-code (ed / s pos tail i out)
  (setq s (strcase (AS:text-full ed)))
  (setq pos (AS:str-pos "LI-119-" s))
  (if pos
    (progn
      (setq tail (substr s (1+ pos)) i 1 out "")
      (while (and (<= i (strlen tail))
                  (AS:code-char-p (ascii (substr tail i 1))))
        (setq out (strcat out (substr tail i 1)))
        (setq i (1+ i))
      )
      (if (> (strlen out) 7) out nil)
    )
    nil
  )
)

(defun AS:text-pt (ed / h v p10 p11)
  (setq h (if (assoc 72 ed) (cdr (assoc 72 ed)) 0)
        v (if (assoc 73 ed) (cdr (assoc 73 ed)) 0)
        p10 (cdr (assoc 10 ed))
        p11 (cdr (assoc 11 ed)))
  (if (and (= (cdr (assoc 0 ed)) "TEXT") (or (/= h 0) (/= v 0)) p11)
    (list (car p11) (cadr p11))
    (if p10 (list (car p10) (cadr p10)) nil)
  )
)

(defun AS:set-dxf (ed code val)
  (if (assoc code ed)
    (subst (cons code val) (assoc code ed) ed)
    (append ed (list (cons code val)))
  )
)

;; Crea la capa si no existe y asegura que este encendida, descongelada y desbloqueada
;; plotFlag: 1 = imprimible, 0 = no imprimible (guias y VP de tabla)
(defun AS:ensure-layer-ex (layName aciColor trueCol plotFlag / layEnt ed flg col pf)
  (setq pf (if (= plotFlag 0) 0 1))
  (if (null (tblsearch "LAYER" layName))
    (progn
      (setq ed
        (list
          '(0 . "LAYER")
          '(100 . "AcDbSymbolTableRecord")
          '(100 . "AcDbLayerTableRecord")
          (cons 2 layName)
          '(70 . 0)
          (cons 62 (abs aciColor))
          '(6 . "Continuous")
          (cons 290 pf)
        )
      )
      (if trueCol
        (setq ed (append ed (list (cons 420 trueCol))))
      )
      (entmakex ed)
    )
    (progn
      (setq layEnt (tblobjname "LAYER" layName))
      (if layEnt
        (progn
          (setq ed (entget layEnt)
                flg (cdr (assoc 70 ed))
                col (cdr (assoc 62 ed)))
          (if (< col 0)
            (setq ed (AS:set-dxf ed 62 (abs col)))
          )
          (if (/= 0 (logand flg 1))
            (setq flg (logand flg (~ 1))
                  ed (AS:set-dxf ed 70 flg))
          )
          (if (/= 0 (logand flg 4))
            (setq flg (logand flg (~ 4))
                  ed (AS:set-dxf ed 70 flg))
          )
          (setq ed (AS:set-dxf ed 290 pf))
          (if trueCol
            (setq ed (AS:set-dxf ed 420 trueCol))
          )
          (entmod ed)
        )
      )
    )
  )
)

(defun AS:ensure-layer (layName aciColor trueCol)
  (AS:ensure-layer-ex layName aciColor trueCol 1)
)

;; Asegura que una capa existente este encendida/descongelada (sin cambiar su color)
(defun AS:ensure-existing-layer-on (layName / layEnt ed flg col)
  (if (and layName (/= layName "") (setq layEnt (tblobjname "LAYER" layName)))
    (progn
      (setq ed (entget layEnt)
            flg (cdr (assoc 70 ed))
            col (cdr (assoc 62 ed)))
      (if (< col 0)
        (setq ed (AS:set-dxf ed 62 (abs col)))
      )
      (if (/= 0 (logand flg 1))
        (setq ed (AS:set-dxf ed 70 (logand flg (~ 1))))
      )
      (entmod ed)
    )
  )
)

;; Pre-crea las capas de FULLPP si aun no existen para que VPLAYER las aisle correctamente
;; (si ya existen, conserva su color y estilo, solo asegura que esten encendidas)
(defun AS:ensure-fullpp-layers (/ lay)
  (foreach lay (append *CAPAS_FULLPP_MAPA* *CAPAS_FULLPP_OCULTAS* *CAPAS_FULLPP_TABLA*)
    (if (and lay (/= lay "") (/= lay "0"))
      (if (null (tblsearch "LAYER" lay))
        (AS:ensure-layer-ex lay 7 nil 1)
        (AS:ensure-existing-layer-on lay)
      )
    )
  )
)

(defun AS:clear-layer (layName / ss i n)
  (if (and layName (/= layName ""))
    (progn
      (setq ss (ssget "_X" (list (cons 8 layName) '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (entdel (ssname ss i))
            (setq i (1+ i))
          )
        )
      )
    )
  )
)


;; =====================================================================
;; GEOMETRIA 2D Y POLIGONOS
;; =====================================================================

(defun AS:dist2d (p1 p2 / dx dy)
  (setq dx (- (car p2) (car p1))
        dy (- (cadr p2) (cadr p1)))
  (sqrt (+ (* dx dx) (* dy dy)))
)

;; Lee vertices (x y) de LWPOLYLINE y POLYLINE (incluye 2D y 3D Polylines)
(defun AS:poly-pts (en / ed typ pts sub subed v flg)
  (setq ed (entget en)
        typ (cdr (assoc 0 ed))
        pts nil)
  (cond
    ((= typ "LWPOLYLINE")
      (foreach item ed
        (if (= (car item) 10)
          (setq v (cdr item)
                pts (cons (list (car v) (cadr v)) pts))
        )
      )
      (reverse pts)
    )
    ((= typ "POLYLINE")
      (setq sub (entnext en))
      (while (and sub (/= (cdr (assoc 0 (setq subed (entget sub)))) "SEQEND"))
        (if (= (cdr (assoc 0 subed)) "VERTEX")
          (progn
            (setq flg (if (assoc 70 subed) (cdr (assoc 70 subed)) 0)
                  v (cdr (assoc 10 subed)))
            ;; Ignorar vertices de control spline (bit 16)
            (if (and v (= 0 (logand 16 flg)))
              (setq pts (cons (list (car v) (cadr v)) pts))
            )
          )
        )
        (setq sub (entnext sub))
      )
      (reverse pts)
    )
    (T nil)
  )
)

;; Elimina vertices consecutivos duplicados y cierre redundante
(defun AS:clean-poly-pts (pts tol / out p)
  (setq out nil)
  (foreach p pts
    (if (or (null out) (> (AS:dist2d p (car out)) tol))
      (setq out (cons p out))
    )
  )
  (setq out (reverse out))
  (if (and (> (length out) 2)
           (<= (AS:dist2d (car out) (last out)) tol))
    (setq out (reverse (cdr (reverse out))))
  )
  out
)

;; Area con signo: > 0 antihorario (CCW), < 0 horario (CW)
(defun AS:signed-area (pts / sum prev curr)
  (if (and pts (>= (length pts) 3))
    (progn
      (setq sum 0.0 prev (last pts))
      (foreach curr pts
        (setq sum (+ sum (- (* (car prev) (cadr curr))
                            (* (car curr) (cadr prev))))
              prev curr)
      )
      (* 0.5 sum)
    )
    0.0
  )
)

;; Devuelve (minx miny maxx maxy area)
(defun AS:poly-metrics (pts / minx miny maxx maxy sum prev curr x1 y1 x2 y2)
  (if (and pts (>= (length pts) 3))
    (progn
      (setq minx (car (car pts)) maxx minx
            miny (cadr (car pts)) maxy miny
            sum 0.0
            prev (last pts))
      (foreach curr pts
        (setq x1 (car prev) y1 (cadr prev)
              x2 (car curr) y2 (cadr curr))
        (if (< x2 minx) (setq minx x2))
        (if (> x2 maxx) (setq maxx x2))
        (if (< y2 miny) (setq miny y2))
        (if (> y2 maxy) (setq maxy y2))
        (setq sum (+ sum (- (* x1 y2) (* x2 y1)))
              prev curr)
      )
      (list minx miny maxx maxy (* 0.5 (abs sum)))
    )
    nil
  )
)

(defun AS:rotate-list (lst idx / head tail i)
  (setq head nil tail nil i 0)
  (foreach item lst
    (if (< i idx)
      (setq head (cons item head))
      (setq tail (cons item tail))
    )
    (setq i (1+ i))
  )
  (append (reverse tail) (reverse head))
)

(defun AS:orient-cw (pts / p bestIdx bestPt i isSur)
  (if (and pts (>= (length pts) 3))
    (progn
      (if (> (AS:signed-area pts) 0.0)
        (setq pts (reverse pts))
      )
      (setq isSur (= (strcase *VERT_INICIO*) "SUR")
            bestIdx 0
            bestPt (car pts)
            i 0)
      (foreach p pts
        (if isSur
          (if (or (< (cadr p) (- (cadr bestPt) 0.001))
                  (and (<= (abs (- (cadr p) (cadr bestPt))) 0.001)
                       (< (car p) (car bestPt))))
            (setq bestIdx i bestPt p)
          )
          (if (or (> (cadr p) (+ (cadr bestPt) 0.001))
                  (and (<= (abs (- (cadr p) (cadr bestPt))) 0.001)
                       (< (car p) (car bestPt))))
            (setq bestIdx i bestPt p)
          )
        )
        (setq i (1+ i))
      )
      (AS:rotate-list pts bestIdx)
    )
    pts
  )
)

(defun AS:pt-in-poly (px py pts / hit prev curr xi yi xj yj)
  (setq hit nil)
  (if (and pts (>= (length pts) 3))
    (progn
      (setq prev (last pts))
      (foreach curr pts
        (setq xi (car curr) yi (cadr curr)
              xj (car prev) yj (cadr prev))
        (if (and (/= (> yi py) (> yj py))
                 (< px (+ xi (/ (* (- xj xi) (- py yi)) (- yj yi)))))
          (setq hit (not hit))
        )
        (setq prev curr)
      )
    )
  )
  hit
)

(defun AS:sort-nums (lst / out x ins done)
  (setq out nil)
  (foreach x lst
    (setq ins nil done nil)
    (foreach y out
      (if (and (null done) (< x y))
        (setq ins (cons x ins) done T)
      )
      (setq ins (cons y ins))
    )
    (if (null done)
      (setq ins (cons x ins))
    )
    (setq out (reverse ins))
  )
  out
)

;; Calcula un punto semilla garantizado DENTRO del poligono (incluso concavos)
(defun AS:interior-pt (pts / m minx miny maxx maxy sx sy n p cx cy
                           fracs fr ytest xs prev curr x1 y1 x2 y2 xint cand)
  (setq m (AS:poly-metrics pts))
  (if (null m)
    (car pts)
    (progn
      (setq minx (nth 0 m) miny (nth 1 m)
            maxx (nth 2 m) maxy (nth 3 m)
            sx 0.0 sy 0.0 n (length pts))
      (foreach p pts
        (setq sx (+ sx (car p))
              sy (+ sy (cadr p)))
      )
      (setq cx (/ sx n) cy (/ sy n))
      (if (AS:pt-in-poly cx cy pts)
        (list cx cy)
        (progn
          (setq fracs '(0.5 0.25 0.75 0.15 0.85 0.37 0.63)
                cand nil)
          (while (and fracs (null cand))
            (setq fr (car fracs)
                  fracs (cdr fracs)
                  ytest (+ miny (* fr (- maxy miny)))
                  xs nil
                  prev (last pts))
            (foreach curr pts
              (setq x1 (car prev) y1 (cadr prev)
                    x2 (car curr) y2 (cadr curr))
              (if (/= (> y1 ytest) (> y2 ytest))
                (progn
                  (setq xint (+ x1 (/ (* (- x2 x1) (- ytest y1)) (- y2 y1))))
                  (setq xs (cons xint xs))
                )
              )
              (setq prev curr)
            )
            (setq xs (AS:sort-nums xs))
            (if (>= (length xs) 2)
              (progn
                (setq cx (* 0.5 (+ (nth 0 xs) (nth 1 xs))))
                (if (AS:pt-in-poly cx ytest pts)
                  (setq cand (list cx ytest))
                )
              )
            )
          )
          (if cand cand (list (* 0.5 (+ minx maxx)) (* 0.5 (+ miny maxy))))
        )
      )
    )
  )
)

(defun AS:dist-pt-bbox (px py x1 y1 x2 y2 / dx dy)
  (setq dx (cond ((< px x1) (- x1 px)) ((> px x2) (- px x2)) (T 0.0))
        dy (cond ((< py y1) (- y1 py)) ((> py y2) (- py y2)) (T 0.0)))
  (sqrt (+ (* dx dx) (* dy dy)))
)

(defun AS:area-ratio (a target)
  (if (and (> a 0.01) (> target 0.01))
    (if (>= a target) (/ a target) (/ target a))
    999999.0
  )
)

;; Calcula bounding box (minx miny maxx maxy) de una entidad generica en Modelo
(defun AS:ent-bbox (en / ed typ pts p10 p11 r minx miny maxx maxy p x y)
  (setq ed (entget en)
        typ (cdr (assoc 0 ed))
        pts nil)
  (cond
    ((or (= typ "LWPOLYLINE") (= typ "POLYLINE"))
      (setq pts (AS:poly-pts en))
    )
    ((= typ "LINE")
      (setq p10 (cdr (assoc 10 ed))
            p11 (cdr (assoc 11 ed)))
      (if p10 (setq pts (cons (list (car p10) (cadr p10)) pts)))
      (if p11 (setq pts (cons (list (car p11) (cadr p11)) pts)))
    )
    ((or (= typ "CIRCLE") (= typ "ARC"))
      (setq p10 (cdr (assoc 10 ed))
            r   (if (assoc 40 ed) (cdr (assoc 40 ed)) 0.0))
      (if p10
        (setq pts (list (list (- (car p10) r) (- (cadr p10) r))
                        (list (+ (car p10) r) (+ (cadr p10) r))))
      )
    )
    ((= typ "SOLID")
      (foreach c '(10 11 12 13)
        (if (assoc c ed)
          (setq p10 (cdr (assoc c ed))
                pts (cons (list (car p10) (cadr p10)) pts))
        )
      )
    )
    (T
      (if (assoc 10 ed)
        (setq p10 (cdr (assoc 10 ed))
              pts (cons (list (car p10) (cadr p10)) pts))
      )
      (if (and (= typ "TEXT") (assoc 11 ed)
               (or (/= (if (assoc 72 ed) (cdr (assoc 72 ed)) 0) 0)
                   (/= (if (assoc 73 ed) (cdr (assoc 73 ed)) 0) 0)))
        (setq p11 (cdr (assoc 11 ed))
              pts (cons (list (car p11) (cadr p11)) pts))
      )
    )
  )
  (if pts
    (progn
      (setq minx (caar pts) maxx minx
            miny (cadar pts) maxy miny)
      (foreach p (cdr pts)
        (setq x (car p) y (cadr p))
        (if (< x minx) (setq minx x))
        (if (> x maxx) (setq maxx x))
        (if (< y miny) (setq miny y))
        (if (> y maxy) (setq maxy y))
      )
      (list minx miny maxx maxy)
    )
    nil
  )
)

;; Obtiene el bounding box combinado de todas las LWPOLYLINE en una capa de Modelo
(defun AS:layer-poly-bbox (layName / ss i n b minx miny maxx maxy)
  (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 layName) '(410 . "Model")))
        minx nil miny nil maxx nil maxy nil)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq b (AS:ent-bbox (ssname ss i)))
        (if b
          (if (null minx)
            (setq minx (nth 0 b) miny (nth 1 b) maxx (nth 2 b) maxy (nth 3 b))
            (progn
              (if (< (nth 0 b) minx) (setq minx (nth 0 b)))
              (if (< (nth 1 b) miny) (setq miny (nth 1 b)))
              (if (> (nth 2 b) maxx) (setq maxx (nth 2 b)))
              (if (> (nth 3 b) maxy) (setq maxy (nth 3 b)))
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (if minx (list minx miny maxx maxy) nil)
)


;; =====================================================================
;; INDEXACION DEL MODELO Y DETECCION DE POLIGONOS (EXACTO DE v4)
;; =====================================================================

(defun AS:index-labels (/ ss i n ed code pt idx pair)
  (setq idx nil)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 8 *CAPA_ETIQUETAS*) '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq ed (entget (ssname ss i))
              code (AS:extract-code ed)
              pt (AS:text-pt ed))
        (if (and code pt)
          (if (setq pair (assoc code idx))
            (setq idx (subst (cons code (cons pt (cdr pair))) pair idx))
            (setq idx (cons (cons code (list pt)) idx))
          )
        )
        (setq i (1+ i))
      )
    )
  )
  idx
)

(defun AS:index-dvgis-lines (/ ss i n en ed typ pts p10 p11 m x1 y1 x2 y2 flags closed out)
  (setq out nil)
  (setq ss (ssget "_X" (list '(0 . "LINE,LWPOLYLINE,POLYLINE") '(8 . "DV_GIS") '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              typ (cdr (assoc 0 ed))
              flags (if (assoc 70 ed) (cdr (assoc 70 ed)) 0)
              closed (and (/= typ "LINE") (/= 0 (logand flags 1)))
              pts (if (= typ "LINE")
                    (progn
                      (setq p10 (cdr (assoc 10 ed)) p11 (cdr (assoc 11 ed)))
                      (if (and p10 p11)
                        (list (list (car p10) (cadr p10))
                              (list (car p11) (cadr p11)))
                        nil))
                    (AS:poly-pts en))
              m (AS:poly-metrics pts))
        ;; DV_GIS puede ser abierto (lineal); no se exige area.
        (if (and pts (>= (length pts) 2))
          (progn
            (if m
              (setq x1 (nth 0 m) y1 (nth 1 m) x2 (nth 2 m) y2 (nth 3 m))
              (setq x1 (min (caar pts) (car (last pts)))
                    y1 (min (cadar pts) (cadr (last pts)))
                    x2 (max (caar pts) (car (last pts)))
                    y2 (max (cadar pts) (cadr (last pts))))
            )
            (setq out (cons (list en x1 y1 x2 y2 pts closed) out))
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (reverse out)
)

(defun AS:line-near-poly-p (linePts polyPts tol closed / hit p a0 a1 b0 b1 d best)
  ;; Comprueba puntos interiores, cruces exactos de segmentos y distancia.
  (setq hit nil best 1e99)
  (foreach p linePts
    (if (AS:pt-in-poly (car p) (cadr p) polyPts) (setq hit T))
    (setq d (AS:dist-pt-poly p polyPts))
    (if (< d best) (setq best d))
  )
  (if (> (length linePts) 1)
    (progn
      (setq a0 (car linePts))
      (foreach a1 (cdr linePts)
        (if (not hit)
          (progn
            (setq b0 (last polyPts))
            (foreach b1 polyPts
              (if (AS:ml-segments-hit-p a0 a1 b0 b1) (setq hit T))
              (setq b0 b1)
            )
          )
        )
        (setq a0 a1)
      )
      (if (and closed (not hit) (> (length linePts) 2))
        (progn
          (setq a0 (last linePts) a1 (car linePts) b0 (last polyPts))
          (foreach b1 polyPts
            (if (AS:ml-segments-hit-p a0 a1 b0 b1) (setq hit T))
            (setq b0 b1)
          )
        )
      )
    )
  )
  (or hit (<= best tol))
)

;; Confirma relacion espacial entre un poligono padre y DV_GIS.
;; Estructura de cada registro de AS:index-dvgis-lines:
;;   0 entidad | 1 xmin | 2 ymin | 3 xmax | 4 ymax | 5 puntos | 6 cerrado
;; v84 leia por error el campo 4 (Ymax) como lista de puntos, provocando:
;;   bad argument type: consp <coordenada>
(defun AS:pluma-confirmed-by-dvgis-p (rec / pts lineRec linePts lineClosed)
  (setq pts (AS:record-pts rec) hit nil)
  (if (and pts *AS_DVGIS_INDEX*)
    (foreach lineRec *AS_DVGIS_INDEX*
      (if (and (not hit)
               ;; Primero descartar por extension (camino rapido).
               (<= (nth 1 lineRec) (nth 3 rec))
               (>= (nth 3 lineRec) (nth 1 rec))
               (<= (nth 2 lineRec) (nth 4 rec))
               (>= (nth 4 lineRec) (nth 2 rec)))
        (progn
          ;; Puntos y estado de cierre son los campos 5 y 6, respectivamente.
          (setq linePts (nth 5 lineRec)
                lineClosed (nth 6 lineRec))
          (if (and (listp linePts) (>= (length linePts) 2)
                   (AS:line-near-poly-p linePts pts 10.0 lineClosed))
            (setq hit T)
          )
        )
      )
    )
  )
  hit
)

(defun AS:point-in-poly-or-edge-p (pt poly / hit prev p d)
  (setq hit (AS:pt-in-poly (car pt) (cadr pt) poly)
        prev (last poly))
  (if (not hit)
    (foreach p poly
      (if (<= (AS:dist-pt-segment pt prev p) 0.01) (setq hit T))
      (setq prev p)
    )
  )
  hit
)

(defun AS:poly-contained-in-poly-p (inner outer / p mid prev ok)
  ;; Rechaza un hatch que atraviese varios predios; acepta el contacto limpio
  ;; con el lindero (tolerancia 1 cm), pero no contornos que salgan del predio.
  (setq ok T prev (last inner))
  (foreach p inner
    (if (not (AS:point-in-poly-or-edge-p p outer)) (setq ok nil))
    (setq mid (list (* 0.5 (+ (car prev) (car p)))
                    (* 0.5 (+ (cadr prev) (cadr p)))))
    (if (not (AS:point-in-poly-or-edge-p mid outer)) (setq ok nil))
    (setq prev p)
  )
  ok
)

(defun AS:index-polys (/ ss i n en ed lay pts m x1 y1 x2 y2 w h out closedOK bg84Count)
  (setq out nil bg84Count 0)
  (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 *CAPA_POLIGONOS*) '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              lay (strcase (cdr (assoc 8 ed)))
              pts (AS:poly-pts en)
              m (AS:poly-metrics pts)
              ;; BG_84 participa solo como poligono padre cerrado; no se
              ;; indexan sus polilineas abiertas ni se usan como afectacion.
              closedOK (or (/= lay "BG_84") (AS:poly-closed-p en)))
        (if (and closedOK m (> (nth 4 m) 0.01))
          (progn
            (setq x1 (nth 0 m) y1 (nth 1 m) x2 (nth 2 m) y2 (nth 3 m)
                  w (- x2 x1) h (- y2 y1))
            (if (and (< w 10000.0) (< h 10000.0))
              (progn
                (if (= lay "BG_84") (setq bg84Count (1+ bg84Count)))
                (setq out (cons (list en x1 y1 x2 y2 (nth 4 m) w h lay) out))
              )
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (setq *AS_DVGIS_INDEX* (AS:index-dvgis-lines))
  (if (tblsearch "LAYER" "BG_84")
    (princ (strcat "\n[INDICE BG_84] Polilineas cerradas validas para referencia espacial="
                   (itoa bg84Count) ". No se usaran como afectacion."))
  )
  (append (reverse out) (AS:index-pluma-geometries))
)

;; Devuelve el contorno poligonal exterior mayor de un HATCH.
;; Solo consume paths DXF tipo polilinea (bit 2 en grupo 92); no intenta
;; adivinar superficies desde trazos de patron ni desde lineas abiertas.
(defun AS:hatch-poly-pts (en / ed rest started flags path scan pts p q m best bestArea closed hasBulge item)
  (setq ed (entget en) rest ed started nil best nil bestArea 0.0)
  (while rest
    (cond
      ((and (not started) (= (caar rest) 91))
        (setq started T rest (cdr rest)))
      ((and started (= (caar rest) 92))
        (setq flags (cdar rest)
              path (cdr rest)
              scan (cdr rest)
              pts nil
              closed nil
              hasBulge nil)
        (if (/= 0 (logand flags 2))
          (progn
            ;; El path termina en el siguiente 92 o en el inicio de datos 75.
            (while (and scan (/= (caar scan) 92) (/= (caar scan) 75))
              (setq item (car scan))
              (cond
                ((= (car item) 73) (setq closed (= (cdr item) 1)))
                ((= (car item) 10)
                  (setq p (cdr item)
                        q (trans (list (car p) (cadr p) 0.0) en 0)
                        pts (append pts (list (list (car q) (cadr q))))))
                ((and (= (car item) 42) (> (abs (cdr item)) 1e-8))
                  (setq hasBulge T))
              )
              (setq scan (cdr scan))
            )
            (setq pts (AS:clean-poly-pts pts 0.001)
                  m (AS:poly-metrics pts))
            (if (and closed (not hasBulge) m (> (nth 4 m) bestArea))
              (setq best pts bestArea (nth 4 m)))
            (setq rest scan)
          )
          (setq rest (cdr rest))
        )
      )
      (T (setq rest (cdr rest)))
    )
  )
  best
)

;; Indexa contornos cerrados ya dibujados en M_Pluma 0.10 y limites
;; poligonales guardados directamente dentro de entidades HATCH.
;; Registro: (ent x1 y1 x2 y2 area w h layer pts sourceType).
(defun AS:index-pluma-geometries (/ ss i n en ed lay pts m x1 y1 x2 y2 out)
  (setq out nil)
  (if (tblsearch "LAYER" *CAPA_HATCH_AFECT_FALLBACK*)
    (progn
      (setq ss (ssget "_X"
                (list '(0 . "LWPOLYLINE,POLYLINE")
                      (cons 8 *CAPA_HATCH_AFECT_FALLBACK*)
                      '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i)
                  ed (entget en)
                  pts (AS:poly-pts en)
                  m (AS:poly-metrics pts))
            (if (and m (> (nth 4 m) 0.01)
                     (AS:poly-closed-p en))
              (progn
                (setq x1 (nth 0 m) y1 (nth 1 m)
                      x2 (nth 2 m) y2 (nth 3 m))
                (if (and (< (- x2 x1) 10000.0) (< (- y2 y1) 10000.0))
                  (setq out
                    (cons (list en x1 y1 x2 y2 (nth 4 m)
                                (- x2 x1) (- y2 y1)
                                (strcase *CAPA_HATCH_AFECT_FALLBACK*) pts
                                "MPLUMA_POLY") out)))
              )
            )
            (setq i (1+ i))
          )
        )
      )
      (setq ss (ssget "_X"
                (list '(0 . "HATCH")
                      (cons 8 *CAPA_HATCH_AFECT_FALLBACK*)
                      '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i)
                  ed (entget en)
                  pts (AS:hatch-poly-pts en)
                  m (AS:poly-metrics pts))
            (if (and m (> (nth 4 m) 0.01))
              (progn
                (setq x1 (nth 0 m) y1 (nth 1 m)
                      x2 (nth 2 m) y2 (nth 3 m))
                (if (and (< (- x2 x1) 10000.0) (< (- y2 y1) 10000.0))
                  (setq out
                    (cons (list en x1 y1 x2 y2 (nth 4 m)
                                (- x2 x1) (- y2 y1)
                                (strcase *CAPA_HATCH_AFECT_FALLBACK*) pts
                                "MPLUMA_HATCH") out)))
              )
            )
            (setq i (1+ i))
          )
        )
      )
    )
  )
  (reverse out)
)

(defun AS:record-pts (rec)
  (if (and rec (nth 9 rec))
    (nth 9 rec)
    (if rec (AS:poly-pts (nth 0 rec)) nil)
  )
)

(defun AS:pluma-record-p (rec)
  (and rec (member (nth 10 rec) '("MPLUMA_POLY" "MPLUMA_HATCH")))
)

;; Materializa un contorno HATCH como polilinea temporal para que el resto
;; del flujo (vertices, distancias, hatch gris, tablas y viewports) lo trate
;; exactamente como una afectacion 2D normal.
(defun AS:make-pluma-fallback-poly (code pts / lay data en p)
  (if (and pts (>= (length pts) 3))
    (progn
      (setq lay (strcat "AUTO_SEC_" code "_AFECT2_FALLBACK"))
      (AS:ensure-layer-ex lay 8 nil 0)
      (setq data
        (list '(0 . "LWPOLYLINE")
              '(100 . "AcDbEntity")
              (cons 8 lay)
              '(100 . "AcDbPolyline")
              (cons 90 (length pts))
              '(70 . 1)
              '(38 . 0.0))
      )
      (foreach p pts
        (setq data (append data (list (cons 10 (list (car p) (cadr p))))))
      )
      (setq en (entmakex data))
      en
    )
    nil
  )
)

;; PREDIOS_AFECTADOS solo sirve como referencia espacial.

;; Separa la funcion geometrica de cada capa: AFECTACION = AFECTACIONES2;
;; PREDIO = solo la capa catastral que sirve de referencia espacial.
(defun AS:poly-mode-layer-p (rec mode / lay)
  (setq lay (strcase (nth 8 rec)))
  (cond
    ((= mode "AFECTACION") (= lay (strcase *CAPA_AFECT_PRI*)))
    ((= mode "PREDIO") (member lay '("PREDIOS_AFECTADOS" "PREDIOS AFECTADOS")))
    (T nil)
  )
)

(defun AS:pluma-mode-p (rec mode)
  (and (= mode "AFECTACION") (AS:pluma-record-p rec))
)

;; Distancia geometrica real desde un punto a un segmento.
(defun AS:dist-pt-segment (pt a b / dx dy l2 param qx qy)
  (setq dx (- (car b) (car a))
        dy (- (cadr b) (cadr a))
        l2 (+ (* dx dx) (* dy dy)))
  (if (< l2 1e-12)
    (setq param 0.0)
    (setq param (/ (+ (* (- (car pt) (car a)) dx)
                     (* (- (cadr pt) (cadr a)) dy)) l2))
  )
  (setq param (max 0.0 (min 1.0 param))
        qx (+ (car a) (* param dx))
        qy (+ (cadr a) (* param dy)))
  (sqrt (+ (expt (- (car pt) qx) 2) (expt (- (cadr pt) qy) 2)))
)

;; Distancia real punto-poligono (0 si cae dentro); evita el falso 0 que
;; producia medir solo contra la caja envolvente de una geometria concava.
(defun AS:dist-pt-poly (pt pts / best prev curr d)
  (if (and pts (>= (length pts) 3))
    (if (AS:pt-in-poly (car pt) (cadr pt) pts)
      0.0
      (progn
        (setq best 1e99 prev (last pts))
        (foreach curr pts
          (setq d (AS:dist-pt-segment pt prev curr))
          (if (< d best) (setq best d))
          (setq prev curr)
        )
        best
      )
    )
    1e99
  )
)

;; Comprueba si dos poligonos se solapan. Primero usa inclusion de vertices;
;; solo si hace falta comprueba cruces entre lados (caso menos frecuente).
(defun AS:poly-overlap-p (ptsA ptsB / hit p a0 a1 b0 b1)
  (setq hit nil)
  (if (and ptsA ptsB (>= (length ptsA) 3) (>= (length ptsB) 3))
    (progn
      (foreach p ptsA
        (if (and (not hit) (AS:pt-in-poly (car p) (cadr p) ptsB))
          (setq hit T))
      )
      (if (not hit)
        (foreach p ptsB
          (if (and (not hit) (AS:pt-in-poly (car p) (cadr p) ptsA))
            (setq hit T))
        )
      )
      (if (not hit)
        (progn
          (setq a0 (last ptsA))
          (foreach a1 ptsA
            (if (not hit)
              (progn
                (setq b0 (last ptsB))
                (foreach b1 ptsB
                  (if (and (not hit) (AS:ml-segments-hit-p a0 a1 b0 b1))
                    (setq hit T))
                  (setq b0 b1)
                )
              )
            )
            (setq a0 a1)
          )
        )
      )
    )
  )
  hit
)

;; Predios_Afectados y BG_84 pueden identificar el padre espacial.
;; BG_84 es siempre auxiliar: nunca se devuelve como geometria de afectacion.
(defun AS:parent-poly-layer-p (rec / lay)
  (setq lay (strcase (nth 8 rec)))
  (member lay '("PREDIOS_AFECTADOS" "PREDIOS AFECTADOS" "BG_84"))
)

(defun AS:bg84-parent-valid-p (rec target / en ratio)
  (setq en (nth 0 rec)
        ratio (if (> target 0.01)
                (AS:area-ratio (nth 5 rec) target)
                1.0))
  (and (= (strcase (nth 8 rec)) "BG_84")
       (AS:poly-closed-p en)
       ;; Rechaza BG_84 que no corresponde por magnitud al predio del CSV.
       (or (<= target 0.01) (<= ratio 25.0))
       ;; BG_84 debe tener una relacion espacial verificable con DV_GIS.
       (AS:pluma-confirmed-by-dvgis-p rec))
)

;; Busca el padre espacial de la etiqueta.
;; v86: BG_84 gana cuando su area coincide estrechamente con AREA_TOTAL y
;; DV_GIS confirma su relacion. Esto evita que un padre agregado de
;; PREDIOS_AFECTADOS gane por una diferencia de redondeo de pocas millonésimas.
;; Si no hay BG_84 suficientemente compatible, conserva PREDIOS_AFECTADOS.
(defun AS:find-parent-poly-for-pt (pt polys target /
                                    bgBest bgScore bgDist predBest predScore
                                    rec pts score lay d inOrNear)
  (setq bgBest nil bgScore 1e99 bgDist 1e99
        predBest nil predScore 1e99)
  (foreach rec polys
    (setq lay (strcase (nth 8 rec)))
    (if (AS:parent-poly-layer-p rec)
      (progn
        (setq pts (AS:record-pts rec))
        (if (and pts
                 ;; BG_84 puede admitir una tolerancia corta de etiqueta fuera
                 ;; del lindero; no se usa una busqueda global de proximidad.
                 (if (= lay "BG_84")
                   (and (<= (nth 1 rec) (+ (car pt) 5.0))
                        (>= (nth 3 rec) (- (car pt) 5.0))
                        (<= (nth 2 rec) (+ (cadr pt) 5.0))
                        (>= (nth 4 rec) (- (cadr pt) 5.0)))
                   (and (<= (nth 1 rec) (car pt)) (>= (nth 3 rec) (car pt))
                        (<= (nth 2 rec) (cadr pt)) (>= (nth 4 rec) (cadr pt)))))
          (progn
            (setq inOrNear
              (if (= lay "BG_84")
                (progn
                  (setq d (AS:dist-pt-poly pt pts))
                  (and (AS:bg84-parent-valid-p rec target) (<= d 5.0)))
                (AS:pt-in-poly (car pt) (cadr pt) pts)))
            (if inOrNear
              (progn
                (setq score (if (> target 0.01)
                              (AS:area-ratio (nth 5 rec) target)
                              (nth 5 rec)))
                (if (= lay "BG_84")
                  (if (or (< score (- bgScore 1e-8))
                          (and (<= (abs (- score bgScore)) 1e-8) (< d bgDist)))
                    (setq bgBest rec bgScore score bgDist d))
                  (if (< score predScore)
                    (setq predBest rec predScore score))
                )
              )
            )
          )
        )
      )
    )
  )
  ;; Coincidencia de hasta 2% con AREA_TOTAL + confirmacion DV_GIS:
  ;; es una evidencia mas especifica que el contenedor catastral generico.
  (cond
    ((and bgBest (<= bgScore 1.02))
      (princ (strcat "\n[PADRE BG_84 PRIORITARIO] area="
                     (rtos (nth 5 bgBest) 2 3)
                     " | ratio_AREA_TOTAL=" (rtos bgScore 2 8)
                     " | distancia_etiqueta=" (rtos bgDist 2 3) " m"))
      bgBest)
    (predBest predBest)
    (bgBest bgBest)
    (T nil)
  )
)

;; Selecciona una AFECTACIONES2 que realmente pertenece/intersecta el predio
;; que contiene la etiqueta. El predio es solo una mascara espacial de busqueda.
(defun AS:find-afect-in-parent (parentRec polys target pt ratioMax / parentPts best bestScore rec pts d score)
  (setq best nil bestScore 1e99)
  (if parentRec
    (progn
      (setq parentPts (AS:record-pts parentRec))
      (foreach rec polys
        (if (and (AS:poly-mode-layer-p rec "AFECTACION")
                 (<= (nth 1 rec) (nth 3 parentRec))
                 (>= (nth 3 rec) (nth 1 parentRec))
                 (<= (nth 2 rec) (nth 4 parentRec))
                 (>= (nth 4 rec) (nth 2 parentRec)))
          (progn
            (setq pts (AS:record-pts rec))
            (if (and (AS:poly-overlap-p pts parentPts)
                     (AS:poly-contained-in-poly-p pts parentPts)
                     ;; Una afectacion hija debe estar confirmada por DV_GIS;
                     ;; compartir el padre, por si solo, no basta.
                     (AS:pluma-confirmed-by-dvgis-p rec)
                     (or (null ratioMax) (<= target 0.01)
                         (< (AS:area-ratio (nth 5 rec) target) ratioMax)))
              (progn
                (setq d (AS:dist-pt-poly pt pts)
                      score (if (> target 0.01)
                              (+ (* 1000.0 (AS:area-ratio (nth 5 rec) target))
                                 (/ d 1000.0))
                              d))
                (if (< score bestScore)
                  (setq best rec bestScore score)
                )
              )
            )
          )
        )
      )
    )
  )
  best
)

;; Busca geometria secundaria en M_Pluma 0.10 dentro del predio padre.
;; Preferencia: ratio de area cercano al CSV y menor distancia a la etiqueta.
(defun AS:find-pluma-in-parent (parentRec polys target pt / parentPts best bestScore rec pts d ratio score)
  (setq best nil bestScore 1e99)
  (if parentRec
    (progn
      (setq parentPts (AS:record-pts parentRec))
      (foreach rec polys
        (if (and (AS:pluma-mode-p rec "AFECTACION")
                 (<= (nth 1 rec) (nth 3 parentRec))
                 (>= (nth 3 rec) (nth 1 parentRec))
                 (<= (nth 2 rec) (nth 4 parentRec))
                 (>= (nth 4 rec) (nth 2 parentRec)))
          (progn
            (setq pts (AS:record-pts rec))
            (if (and (AS:poly-overlap-p pts parentPts)
                     (AS:poly-contained-in-poly-p pts parentPts)
                     (AS:pluma-confirmed-by-dvgis-p rec))
              (progn
                (setq d (AS:dist-pt-poly pt pts)
                      ratio (if (> target 0.01)
                              (AS:area-ratio (nth 5 rec) target)
                              999999.0))
                (if (and (<= ratio 25.0) (< d 250.0))
                  (progn
                    (setq score (+ (* 1000.0 ratio) d))
                    (if (< score bestScore)
                      (setq best rec bestScore score)
                    )
                  )
                )
              )
            )
          )
        )
      )
    )
  )
  best
)

(defun AS:find-poly-for-pt-mode (pt polys target mode parentTarget /
                                 px py hits rec x1 y1 x2 y2 pts parentRec
                                 best sc nearBest nearDist d bestScore pool rejectedHuge)
  (setq px (car pt) py (cadr pt) hits nil rejectedHuge nil
        parentRec (if (= mode "AFECTACION")
                    (AS:find-parent-poly-for-pt pt polys parentTarget)
                    nil))

  ;; 1. Buscar contenedores solo en la capa correspondiente al modo.
  ;;    En AFECTACION nunca se consideran poligonos de Predios_Afectados.
  (foreach rec polys
    (if (and (AS:poly-mode-layer-p rec mode)
             ;; Si ya se identifico un padre, una AFECTACIONES2 que no
             ;; intersecta ese mismo padre no puede ser candidata directa.
             (or (/= mode "AFECTACION") (null parentRec)
                 (and (AS:poly-overlap-p (AS:record-pts rec)
                                         (AS:record-pts parentRec))
                      (AS:poly-contained-in-poly-p (AS:record-pts rec)
                                                   (AS:record-pts parentRec))
                      (AS:pluma-confirmed-by-dvgis-p rec))))
      (progn
        (setq x1 (nth 1 rec) y1 (nth 2 rec) x2 (nth 3 rec) y2 (nth 4 rec))
        (if (and (<= x1 px) (>= x2 px) (<= y1 py) (>= y2 py))
          (progn
            (setq pts (AS:record-pts rec))
            (if (AS:pt-in-poly px py pts)
              (setq hits (cons rec hits))
            )
          )
        )
      )
    )
  )

  ;; 2. Elegir candidato. Con padre identificado se compara contra AREA_AFECT
  ;;    y distancia real a etiqueta; sin padre se conserva la regla histórica.
  (setq best nil)
  (if hits
    (cond
      ((= mode "PREDIO")
        (setq best (car hits))
        (foreach rec (cdr hits)
          (if (> target 0.01)
            (if (< (AS:area-ratio (nth 5 rec) target)
                   (AS:area-ratio (nth 5 best) target))
              (setq best rec)
            )
            (if (> (nth 5 rec) (nth 5 best)) (setq best rec))
          )
        )
      )
      (parentRec
        (setq bestScore 1e99)
        (foreach rec hits
          (setq d (AS:dist-pt-poly pt (AS:record-pts rec))
                sc (if (> target 0.01)
                     (+ (* 1000.0 (AS:area-ratio (nth 5 rec) target))
                        (/ d 1000.0))
                     (+ d (* 0.000001 (nth 5 rec)))))
          (if (< sc bestScore)
            (setq best rec bestScore sc)
          )
        )
      )
      (T
        (setq best (car hits))
        (foreach rec (cdr hits)
          (if (< (nth 5 rec) (nth 5 best)) (setq best rec))
        )
      )
    )
  )

  ;; 3. Control contra una geometria AFECTACIONES2 desproporcionada.
  ;;    Si hay un candidato mejor dentro del predio padre, se usa ese.
  ;;    Si no existe, se rechaza la geometria dudosa en vez de dibujar el predio.
  (if (and best (= mode "AFECTACION") (> target 0.01)
           (> (nth 5 best) (* 25.0 target))
           (or (> (nth 6 best) 200.0) (> (nth 7 best) 200.0)))
    (progn
      (setq nearBest
        (AS:find-afect-in-parent parentRec polys target pt 3.5))
      (if nearBest
        (setq best nearBest)
        (setq best nil rejectedHuge T)
      )
    )
  )

  ;; 4. Si la etiqueta esta dentro de un predio pero fuera de la interseccion,
  ;;    relacionar la AFECTACIONES2 hija con ese mismo predio. El predio no se
  ;;    devuelve como geometria, solo restringe la busqueda.
  (if (and (null best) (= mode "AFECTACION") (not rejectedHuge))
    (progn
      (setq nearBest
        (AS:find-afect-in-parent parentRec polys target pt nil))
      (if nearBest (setq best nearBest))
    )
  )

  ;; 5. Respaldo de proximidad reservado al modo PREDIO. En AFECTACION no
  ;;    se elige una polilinea AFECTACIONES2 global cercana: puede pertenecer
  ;;    a otro predio/sector. Esa busqueda queda limitada al predio padre.
  (if (and (null best)
           (or (/= mode "AFECTACION") (null parentRec))
           (not rejectedHuge))
    (progn
      (setq nearBest nil bestScore 1e99 nearDist 1e99)
      (foreach rec polys
        (if (AS:poly-mode-layer-p rec mode)
          (progn
            (setq pts (AS:record-pts rec)
                  d (AS:dist-pt-poly pt pts))
            (if (and (< d 80.0)
                     (or (/= mode "AFECTACION")
                         (<= target 0.01)
                         (<= (AS:area-ratio (nth 5 rec) target) 25.0)))
              (progn
                (setq sc (if (> target 0.01)
                           (+ d (* 5.0 (min 20.0 (AS:area-ratio (nth 5 rec) target))))
                           d))
                (if (< sc bestScore)
                  (setq bestScore sc nearBest rec nearDist d)
                )
              )
            )
          )
        )
      )
      (if nearBest (setq best nearBest))
    )
  )

  ;; 6. Segundo origen permitido: M_Pluma 0.10, solo cuando falta una
  ;;    AFECTACIONES2 valida y siempre dentro del predio que contiene la etiqueta.
  ;;    No se toma un hatch global si no se puede identificar su predio padre.
  (if (and (null best) (= mode "AFECTACION"))
    (progn
      (setq nearBest
        (AS:find-pluma-in-parent parentRec polys target pt))
      (if nearBest (setq best nearBest))
    )
  )

  (if (and best (= mode "AFECTACION") (null parentRec) nearBest)
    (princ "\n[AVISO PROXIMIDAD SIN PADRE] Se selecciono AFECTACIONES2 sin Predios_Afectados/BG_84 que identifique el padre; revisar asociacion antes de confiar en sectores contiguos."))

  (if best
    (list (nth 0 best) (nth 1 best) (nth 2 best) (nth 3 best) (nth 4 best)
          (cond
            ((and (= mode "AFECTACION") (AS:pluma-record-p best)) "MPLUMA_FALLBACK")
            ((and (= mode "AFECTACION") nearBest) "AFECTACION_VINCULADA")
            (T "OK"))
          (nth 10 best) (AS:record-pts best)
          (if parentRec (nth 8 parentRec) nil)
          (if parentRec (nth 0 parentRec) nil))
    (list nil (- px 20.0) (- py 20.0) (+ px 20.0) (+ py 20.0)
          (if (= mode "AFECTACION") "SIN_AFECTACION_CERRADA" "SOLO_TEXTO") nil nil
          (if parentRec (nth 8 parentRec) nil)
          (if parentRec (nth 0 parentRec) nil))
  )
)

(defun AS:find-poly-for-pt (pt polys areaAfect areaTotal / resAfec resZoom)
  (setq resAfec (AS:find-poly-for-pt-mode pt polys areaAfect "AFECTACION" areaTotal))
  (if (= (strcase *MODO_ENCUADRE*) "PREDIO")
    (setq resZoom (AS:find-poly-for-pt-mode pt polys areaTotal "PREDIO" areaTotal))
    (setq resZoom resAfec)
  )
  (list (nth 0 resAfec)
        (nth 1 resZoom) (nth 2 resZoom) (nth 3 resZoom) (nth 4 resZoom)
        (nth 5 resAfec) (nth 6 resAfec) (nth 7 resAfec)
        (nth 8 resAfec) (nth 9 resAfec))
)

;; Devuelve (minx miny maxx maxy status afectEnts)
(defun AS:best-afect-subset-rec (items target pos sum chosen best / rec newSum score)
  ;; Busca la combinacion de afectaciones cuya suma de areas mas se aproxima
  ;; al AREA_AFECT del CSV. Se limita el numero de candidatas en el llamador.
  (if (>= pos (length items))
    (if chosen
      (progn
        (setq score (AS:area-ratio sum target))
        (if (or (null best) (< score (car best)))
          (list score sum (reverse chosen))
          best))
      best)
    (progn
      ;; Rama sin incluir la candidata actual.
      (setq best (AS:best-afect-subset-rec items target (1+ pos) sum chosen best)
            rec (nth pos items)
            newSum (+ sum (nth 5 rec)))
      ;; No se exploran sumas mayores que 3.5 veces el objetivo.
      (if (or (<= target 0.01) (<= newSum (* target 3.5)))
        (setq best
          (AS:best-afect-subset-rec items target (1+ pos) newSum
                                    (cons rec chosen) best)))
      best))
)

(defun AS:find-afect-set-in-parent (code parentRec polys target /
                                    parentPts candidates rec pts total chosen best
                                    areaRatio handles)
  ;; Devuelve TODAS las polilineas AFECTACIONES2 que pertenecen al mismo
  ;; padre, son confirmadas por DV_GIS y forman el conjunto mas compatible
  ;; con AREA_AFECT. Esto permite dos o mas intersecciones del mismo predio
  ;; aunque exista una sola etiqueta para el codigo.
  (setq candidates nil total 0.0 chosen nil best nil handles nil)
  (if parentRec
    (progn
      (setq parentPts (AS:record-pts parentRec))
      (foreach rec polys
        (if (and (AS:poly-mode-layer-p rec "AFECTACION")
                 ;; Descarte rapido por bounding box.
                 (<= (nth 1 rec) (nth 3 parentRec))
                 (>= (nth 3 rec) (nth 1 parentRec))
                 (<= (nth 2 rec) (nth 4 parentRec))
                 (>= (nth 4 rec) (nth 2 parentRec)))
          (progn
            (setq pts (AS:record-pts rec))
            (if (and pts
                     (AS:poly-overlap-p pts parentPts)
                     (AS:poly-contained-in-poly-p pts parentPts)
                     (AS:pluma-confirmed-by-dvgis-p rec)
                     (or (<= target 0.01)
                         (<= (AS:area-ratio (nth 5 rec) target) 25.0)))
              (if (not (member (nth 0 rec) handles))
                (setq candidates (cons rec candidates)
                      handles (cons (nth 0 rec) handles))
              )
            )
          )
        )
      )
      (setq candidates (reverse candidates))
      (cond
        ((null candidates) (setq chosen nil))
        ((<= target 0.01) (setq chosen candidates))
        ((= (length candidates) 1) (setq chosen candidates))
        ((<= (length candidates) 16)
          (setq best (AS:best-afect-subset-rec candidates target 0 0.0 nil nil))
          (if (and best (<= (car best) 3.5))
            (setq chosen (nth 2 best)))
        )
        (T
          ;; Defensa contra explosion combinatoria: para conjuntos atipicos
          ;; grandes se conserva la candidata individual mas compatible.
          (setq best nil)
          (foreach rec candidates
            (setq areaRatio (AS:area-ratio (nth 5 rec) target))
            (if (or (null best) (< areaRatio (car best)))
              (setq best (list areaRatio (nth 5 rec) (list rec)))
            )
          )
          (if (and best (<= (car best) 3.5))
            (setq chosen (nth 2 best)))
        )
      )
      (if chosen
        (progn
          (foreach rec chosen (setq total (+ total (nth 5 rec))))
          (princ (strcat "\n[AFECTACIONES2 DEL PADRE] " code
                         " | padre=" (strcase (nth 8 parentRec))
                         ":" (cdr (assoc 5 (entget (nth 0 parentRec))))
                         " | candidatas_DV_GIS=" (itoa (length candidates))
                         " | seleccionadas=" (itoa (length chosen))
                         " | area_seleccionada=" (rtos total 2 3)
                         " | AREA_AFECT=" (rtos target 2 3)
                         " | ratio=" (rtos (AS:area-ratio total target) 2 6)))
        )
        (princ (strcat "\n[AFECTACIONES2 DEL PADRE] " code
                       " | candidatas_DV_GIS=" (itoa (length candidates))
                       " | no se encontro conjunto compatible con AREA_AFECT."))
      )
    )
  )
  chosen
)

(defun AS:record-for-entity (en records / rec found)
  (setq found nil)
  (if en
    (foreach rec records
      (if (equal en (nth 0 rec)) (setq found rec))
    )
  )
  found
)

(defun AS:geom-for-code (code labelIdx polys areaAfect areaTotal /
                         pts minx miny maxx maxy st first r ent src srcPts hatchMap pair
                         afectEnts missing fallbackCount parentLayer parentEnt parentTrace
                         affData affLayer affHandle affTrace parentHandle
                         parentRecs parentRec affectSet affectRec addEnt addRec
                         confirmedAfectEnts keptEnts entData entLayer entBox)
  (setq pts (cdr (assoc code labelIdx)))
  (if (null pts)
    nil
    (progn
      (setq first T st "OK" afectEnts nil missing 0 hatchMap nil fallbackCount 0
            parentTrace nil affTrace nil parentRecs nil confirmedAfectEnts nil)
      (foreach pt pts
        (setq r (AS:find-poly-for-pt pt polys areaAfect areaTotal)
              ent (nth 0 r)
              src (nth 6 r)
              srcPts (nth 7 r)
              parentLayer (nth 8 r)
              parentEnt (nth 9 r))
        (if (and parentLayer parentEnt
                 (not (member (cons parentLayer parentEnt) parentTrace)))
          (progn
            (setq parentTrace (cons (cons parentLayer parentEnt) parentTrace)
                  parentRec (AS:record-for-entity parentEnt polys))
            (if parentRec (setq parentRecs (cons parentRec parentRecs)))
            (princ (strcat "\n[VINCULO PADRE] " code
                           " | capa=" parentLayer
                           " | handle=" (cdr (assoc 5 (entget parentEnt)))
                           (if (= (strcase parentLayer) "BG_84")
                             " | BG_84 solo como referencia; no como afectacion."
                             " | padre catastral.")))
          )
        )
        ;; Registra la identidad de cada geometria elegida por la etiqueta.
        (if ent
          (progn
            (setq affData (entget ent)
                  affLayer (if (assoc 8 affData) (cdr (assoc 8 affData)) "?")
                  affHandle (if (assoc 5 affData) (cdr (assoc 5 affData)) "?")
                  parentHandle (if (and parentEnt (entget parentEnt)
                                        (assoc 5 (entget parentEnt)))
                                 (cdr (assoc 5 (entget parentEnt))) "-")
                  pair (list affLayer affHandle parentLayer parentHandle))
            (if (not (member pair affTrace))
              (progn
                (setq affTrace (cons pair affTrace))
                (princ (strcat "\n[GEOMETRIA AFECTADA] " code
                               " | capa=" affLayer
                               " | handle=" affHandle
                               " | padre=" (if parentLayer parentLayer "SIN_PADRE")
                               ":" parentHandle))
              )
            )
          )
        )
        ;; La geometria secundaria M_Pluma se materializa en una polilinea
        ;; temporal; nunca se modifica la entidad fuente.
        (if (and ent (member src '("MPLUMA_POLY" "MPLUMA_HATCH")))
          (if (setq pair (assoc (nth 0 r) hatchMap))
            (setq ent (cdr pair))
            (progn
              (setq ent (AS:make-pluma-fallback-poly code srcPts))
              (if ent
                (progn
                  (setq hatchMap (cons (cons (nth 0 r) ent) hatchMap)
                        fallbackCount (1+ fallbackCount))
                  (princ (strcat "\n[AFECTACION FALLBACK] " code
                                 ": copia temporal de contorno M_Pluma 0.10 generada."))
                )
                (setq ent nil)
              )
            )
          )
        )
        (if ent
          (progn
            (if (not (member ent afectEnts))
              (setq afectEnts (cons ent afectEnts))
            )
            (if first
              (setq minx (nth 1 r) miny (nth 2 r)
                    maxx (nth 3 r) maxy (nth 4 r)
                    st (nth 5 r) first nil)
              (progn
                (if (< (nth 1 r) minx) (setq minx (nth 1 r)))
                (if (< (nth 2 r) miny) (setq miny (nth 2 r)))
                (if (> (nth 3 r) maxx) (setq maxx (nth 3 r)))
                (if (> (nth 4 r) maxy) (setq maxy (nth 4 r)))
                (if (= (nth 5 r) "OK") (setq st "OK"))
              )
            )
          )
          (setq missing (1+ missing))
        )
      )

      ;; CRITICO: una parcela puede tener varias intersecciones AFECTACIONES2
      ;; con DV_GIS aunque solo exista una etiqueta para el codigo. Completar
      ;; la seleccion desde el padre espacial, sin depender de puntos de etiqueta.
      (foreach parentRec (reverse parentRecs)
        (setq affectSet (AS:find-afect-set-in-parent code parentRec polys areaAfect))
        (foreach affectRec affectSet
          (setq addEnt (nth 0 affectRec)
                addRec affectRec)
          (if (and addEnt (not (member addEnt confirmedAfectEnts)))
            (progn
              (setq confirmedAfectEnts (cons addEnt confirmedAfectEnts)
                    affData (entget addEnt)
                    affLayer (if (assoc 8 affData) (cdr (assoc 8 affData)) "AFECTACIONES2")
                    affHandle (if (assoc 5 affData) (cdr (assoc 5 affData)) "?")
                    parentHandle (if (assoc 5 (entget (nth 0 parentRec)))
                                   (cdr (assoc 5 (entget (nth 0 parentRec)))) "?")
                    pair (list affLayer affHandle (nth 8 parentRec) parentHandle))
              (if (not (member pair affTrace))
                (progn
                  (setq affTrace (cons pair affTrace))
                  (princ (strcat "\n[GEOMETRIA AFECTADA ADICIONAL] " code
                                 " | capa=" affLayer
                                 " | handle=" affHandle
                                 " | padre=" (nth 8 parentRec) ":" parentHandle))
                )
              )
              (if first
                (setq minx (nth 1 addRec) miny (nth 2 addRec)
                      maxx (nth 3 addRec) maxy (nth 4 addRec)
                      st "OK" first nil)
                (progn
                  (if (< (nth 1 addRec) minx) (setq minx (nth 1 addRec)))
                  (if (< (nth 2 addRec) miny) (setq miny (nth 2 addRec)))
                  (if (> (nth 3 addRec) maxx) (setq maxx (nth 3 addRec)))
                  (if (> (nth 4 addRec) maxy) (setq maxy (nth 4 addRec)))
                )
              )
            )
          )
        )
      )
      ;; El conjunto calculado por padre y DV_GIS es autoritativo para
      ;; AFECTACIONES2. Quitar selecciones puntuales que no pertenezcan a la
      ;; combinacion que mejor coincide con AREA_AFECT; conservar solo fallback
      ;; M_Pluma ya materializado y sumar las candidatas confirmadas.
      (if confirmedAfectEnts
        (progn
          (setq keptEnts nil)
          (foreach addEnt afectEnts
            (setq entData (entget addEnt)
                  entLayer (if (assoc 8 entData) (strcase (cdr (assoc 8 entData))) ""))
            (if (/= entLayer (strcase *CAPA_AFECT_PRI*))
              (setq keptEnts (cons addEnt keptEnts))
            )
          )
          (setq afectEnts nil first T
                minx nil miny nil maxx nil maxy nil st "OK"
                missing 0)
          (foreach addEnt (append (reverse keptEnts) (reverse confirmedAfectEnts))
            (if (not (member addEnt afectEnts))
              (setq afectEnts (cons addEnt afectEnts))
            )
            (setq addRec (AS:record-for-entity addEnt polys)
                  entBox (if addRec
                           (list (nth 1 addRec) (nth 2 addRec) (nth 3 addRec) (nth 4 addRec))
                           (AS:ent-bbox addEnt)))
            (if entBox
              (if first
                (setq minx (nth 0 entBox) miny (nth 1 entBox)
                      maxx (nth 2 entBox) maxy (nth 3 entBox) first nil)
                (progn
                  (if (< (nth 0 entBox) minx) (setq minx (nth 0 entBox)))
                  (if (< (nth 1 entBox) miny) (setq miny (nth 1 entBox)))
                  (if (> (nth 2 entBox) maxx) (setq maxx (nth 2 entBox)))
                  (if (> (nth 3 entBox) maxy) (setq maxy (nth 3 entBox)))
                )
              )
            )
          )
          (setq afectEnts (reverse afectEnts))
          (princ (strcat "\n[AFECTACIONES2 AUTORITATIVAS] " code
                         " | intersecciones_validas=" (itoa (length confirmedAfectEnts))
                         " | total_geometrias_dibujadas=" (itoa (length afectEnts))
                         " | bbox_recalculado=SI."))
        )
      )
      (if (and (null afectEnts) (= missing (length pts)))
        (princ (strcat "\n[ERROR GEOMETRIA] " code
                       ": sin poligono AFECTACIONES2 valido ni contorno M_Pluma 0.10 confirmado por DV_GIS."))
      )
      (if afectEnts
        (progn
          (princ (strcat "\n[INTERSECCIONES SELECCIONADAS] " code
                         " | polilineas_afectadas=" (itoa (length afectEnts))
                         " | layout_base_y_layouts_por_interseccion se procesaran por separado."))
          (list minx miny maxx maxy
                (cond
                  ((> missing 0) "PARCIAL_AFECTACION")
                  ((> fallbackCount 0) "MPLUMA_FALLBACK")
                  (T st))
                (reverse afectEnts)))
        nil
      )
    )
  )
)

;; =====================================================================
;; POLILINEA 2D VERDE (#139B48) + HATCH GRIS (#939598) + RECTANGULO GUIA
;; =====================================================================

;; Crea LWPOLYLINE 2D normal cerrada (elevacion 0) lista para FULLPP
(defun AS:create-2d-green-poly (pts layName / elist p)
  (if (and pts (>= (length pts) 3))
    (progn
      (AS:ensure-layer layName *POLY_COLOR_ACI* *POLY_TRUECOLOR*)
      (setq elist
        (list
          '(0 . "LWPOLYLINE")
          '(100 . "AcDbEntity")
          '(410 . "Model")
          (cons 8 layName)
          (cons 62 *POLY_COLOR_ACI*)
          (cons 420 *POLY_TRUECOLOR*)
          (cons 370 *POLY_LWEIGHT*)
          '(100 . "AcDbPolyline")
          (cons 90 (length pts))
          '(70 . 1)
          '(38 . 0.0)
        )
      )
      (foreach p pts
        (setq elist (append elist (list (list 10 (car p) (cadr p)))))
      )
      (entmakex elist)
    )
    nil
  )
)

;; Crea rectangulo guia 2D en Espacio Modelo (capa no imprimible) para FULLPP
(defun AS:create-table-guide-rect (x1 y1 x2 y2 layName / elist)
  (AS:ensure-layer-ex layName *CUADRO_COLOR_ACI* nil 0)
  (setq elist
    (list
      '(0 . "LWPOLYLINE")
      '(100 . "AcDbEntity")
      '(410 . "Model")
      (cons 8 layName)
      (cons 62 *CUADRO_COLOR_ACI*)
      '(100 . "AcDbPolyline")
      '(90 . 4)
      '(70 . 1)
      '(38 . 0.0)
      (list 10 x1 y1)
      (list 10 x2 y1)
      (list 10 x2 y2)
      (list 10 x1 y2)
    )
  )
  (entmakex elist)
)

;; Crea HATCH solido gris #939598 con punto semilla interior + fallback _.-HATCH
(defun AS:create-gray-hatch (pts plEnt layName /
                             seedPt elist p hEnt m x1 y1 x2 y2 pad
                             oldLay oldAssoc oldFill lastBefore ed)
  (if (and pts (>= (length pts) 3))
    (progn
      (AS:ensure-layer layName *HATCH_COLOR_ACI* *HATCH_TRUECOLOR*)
      (setq seedPt (AS:interior-pt pts))

      ;; Intento 1: entmakex directo con punto semilla valido
      (setq elist
        (list
          '(0 . "HATCH")
          '(100 . "AcDbEntity")
          '(410 . "Model")
          (cons 8 layName)
          (cons 62 *HATCH_COLOR_ACI*)
          (cons 420 *HATCH_TRUECOLOR*)
          '(100 . "AcDbHatch")
          '(10 0.0 0.0 0.0)
          '(210 0.0 0.0 1.0)
          '(2 . "SOLID")
          '(70 . 1)
          '(71 . 0)
          '(91 . 1)
          '(92 . 2)
          '(72 . 0)
          '(73 . 1)
          (cons 93 (length pts))
        )
      )
      (foreach p pts
        (setq elist (append elist (list (list 10 (car p) (cadr p)))))
      )
      (setq elist
        (append elist
          (list
            '(97 . 0)
            '(75 . 0)
            '(76 . 1)
            '(98 . 1)
            (list 10 (car seedPt) (cadr seedPt))
          )
        )
      )
      (setq hEnt (entmakex elist))
      ;; Asegurar que el HATCH se regenere antes de entrar a VPLAYER/plot.
      (if hEnt
        (progn
          (if (/= (cdr (assoc 0 (entget hEnt))) "HATCH")
            (setq hEnt nil)
            (progn
              (setq ed (entget hEnt))
              (setq ed (AS:set-dxf ed 8 layName))
              (setq ed (AS:set-dxf ed 62 *HATCH_COLOR_ACI*))
              (setq ed (AS:set-dxf ed 420 *HATCH_TRUECOLOR*))
              (entmod ed)
              (entupd hEnt)
            )
          )
        )
      )

      ;; Intento 2 (Respaldo): comando _.-HATCH sobre la LWPOLYLINE 2D creada
      (if (and (null hEnt) plEnt)
        (progn
          (setq oldLay (getvar "CLAYER")
                oldAssoc (getvar "HPASSOC")
                oldFill (getvar "FILLMODE")
                lastBefore (entlast)
                m (AS:poly-metrics pts))
          (setvar "FILLMODE" 1)
          (setvar "HPASSOC" 0)
          (setvar "CLAYER" layName)
          (if m
            (progn
              (setq x1 (nth 0 m) y1 (nth 1 m) x2 (nth 2 m) y2 (nth 3 m)
                    pad (max 5.0 (* 0.25 (max (- x2 x1) (- y2 y1)))))
              (command "_.ZOOM" "_W" (list (- x1 pad) (- y1 pad))
                                     (list (+ x2 pad) (+ y2 pad)))
            )
          )
          (command "_.-HATCH" "_P" "_S" "_S" plEnt "" "")
          (while (> (getvar "CMDACTIVE") 0) (command ""))
          (setq hEnt (entlast))
          (if (and hEnt (not (equal hEnt lastBefore))
                   (= (cdr (assoc 0 (entget hEnt))) "HATCH"))
            (progn
              (setq ed (entget hEnt))
              (setq ed (AS:set-dxf ed 8 layName))
              (setq ed (AS:set-dxf ed 62 *HATCH_COLOR_ACI*))
              (setq ed (AS:set-dxf ed 420 *HATCH_TRUECOLOR*))
              (entmod ed)
              (entupd hEnt)
            )
            (setq hEnt nil)
          )
          (setvar "CLAYER" oldLay)
          (setvar "HPASSOC" oldAssoc)
          (setvar "FILLMODE" oldFill)
        )
      )
      hEnt
    )
    nil
  )
)

;; Vertices numerados opcionales (desactivado por defecto para usar FULLPP)
(defun AS:create-vertices (pts layName sc startNum /
                           n i prevPt currPt nextPt
                           dx1 dy1 l1 ux1 uy1 dx2 dy2 l2 ux2 uy2
                           nx ny nl ox oy
                           txtH offD dotR ptTxt num)
  (if (and pts (>= (length pts) 3))
    (progn
      (AS:ensure-layer layName *VERT_COLOR_ACI* nil)
      (setq n (length pts)
            txtH (* *VERT_TEXT_MM* (/ sc 1000.0))
            offD (* *VERT_OFFSET_MM* (/ sc 1000.0))
            dotR (* *VERT_DOT_MM* (/ sc 1000.0))
            i 0
            num startNum)
      (while (< i n)
        (setq prevPt (nth (if (= i 0) (1- n) (1- i)) pts)
              currPt (nth i pts)
              nextPt (nth (if (= i (1- n)) 0 (1+ i)) pts))
        (setq dx1 (- (car currPt) (car prevPt))
              dy1 (- (cadr currPt) (cadr prevPt))
              l1  (sqrt (+ (* dx1 dx1) (* dy1 dy1)))
              dx2 (- (car nextPt) (car currPt))
              dy2 (- (cadr nextPt) (cadr currPt))
              l2  (sqrt (+ (* dx2 dx2) (* dy2 dy2))))
        (if (< l1 1e-6) (setq l1 1.0))
        (if (< l2 1e-6) (setq l2 1.0))
        (setq ux1 (/ dx1 l1) uy1 (/ dy1 l1)
              ux2 (/ dx2 l2) uy2 (/ dy2 l2)
              nx (+ (- uy1) (- uy2))
              ny (+ ux1 ux2)
              nl (sqrt (+ (* nx nx) (* ny ny))))
        (if (< nl 1e-4)
          (setq nx (- uy2) ny ux2 nl 1.0)
        )
        (setq ox (/ nx nl) oy (/ ny nl))
        (if (AS:pt-in-poly (+ (car currPt) (* ox (* 0.25 offD)))
                           (+ (cadr currPt) (* oy (* 0.25 offD)))
                           pts)
          (setq ox (- ox) oy (- oy))
        )
        (setq ptTxt (list (+ (car currPt) (* ox offD))
                          (+ (cadr currPt) (* oy offD))
                          0.0))
        (entmakex
          (list
            '(0 . "CIRCLE")
            '(100 . "AcDbEntity")
            '(410 . "Model")
            (cons 8 layName)
            (cons 62 *VERT_COLOR_ACI*)
            '(100 . "AcDbCircle")
            (list 10 (car currPt) (cadr currPt) 0.0)
            (cons 40 dotR)
          )
        )
        (entmakex
          (list
            '(0 . "TEXT")
            '(100 . "AcDbEntity")
            '(410 . "Model")
            (cons 8 layName)
            (cons 62 *VERT_COLOR_ACI*)
            '(100 . "AcDbText")
            (cons 10 ptTxt)
            (cons 40 txtH)
            (cons 1 (itoa num))
            '(50 . 0.0)
            '(72 . 1)
            (cons 11 ptTxt)
            '(100 . "AcDbText")
            '(73 . 2)
          )
        )
        (setq i (1+ i) num (1+ num))
      )
      num
    )
    startNum
  )
)

;; Dibuja en Modelo: polilinea 2D verde + hatch gris + rectangulo guia para tabla FULLPP
(defun AS:count-hatches-on-layer (layName / ss)
  (if (and layName (/= layName ""))
    (if (setq ss (ssget "_X" (list '(0 . "HATCH") (cons 8 layName) '(410 . "Model"))))
      (sslength ss)
      0
    )
    0
  )
)

(defun AS:draw-sector-graphics (afectEnts sc polyLay hatchLay vertLay rectLay rectBox /
                                oldCtab oldFill en rawPts pts nextNum plEnt hEnt)
  (setq oldCtab (getvar "CTAB")
        oldFill (getvar "FILLMODE")
        nextNum 1
        *AS_LAST_HATCH_POLYS* nil)
  (setvar "CTAB" "Model")
  (setvar "FILLMODE" 1)

  (if afectEnts
    (foreach en afectEnts
      (setq rawPts (AS:poly-pts en)
            pts (AS:clean-poly-pts rawPts *VERT_MIN_DIST*))
      (if (and pts (>= (length pts) 3))
        (progn
          (setq pts (AS:orient-cw pts))
          ;; 1. Polilinea 2D normal verde (elevacion 0) lista para FULLPP
          (setq plEnt (AS:create-2d-green-poly pts polyLay))
          ;; 2. Sombreado gris solido #939598
          (if *MOSTRAR_HATCH*
            (setq hEnt (AS:create-gray-hatch pts plEnt hatchLay))
            (setq hEnt nil)
          )
          ;; Guardar la geometria exacta de cada relleno que SI se creo.
          (if hEnt
            (setq *AS_LAST_HATCH_POLYS* (append *AS_LAST_HATCH_POLYS* (list pts)))
          )
          ;; 3. Orden visual: Hatch atras, polilinea verde adelante
          (if hEnt (command "_.DRAWORDER" hEnt "" "_B"))
          (if plEnt (command "_.DRAWORDER" plEnt "" "_F"))
          ;; 4. Vertices opcionales
          (if *MOSTRAR_VERT*
            (setq nextNum (AS:create-vertices pts vertLay sc nextNum))
          )
        )
      )
    )
  )

  ;; 5. Rectangulo guia cian (no imprimible) en Modelo para generar tabla con FULLPP
  (if (and *MOSTRAR_CUADRO_GUIA* rectBox rectLay (/= rectLay ""))
    (AS:create-table-guide-rect
      (nth 0 rectBox) (nth 1 rectBox) (nth 2 rectBox) (nth 3 rectBox) rectLay)
  )

  ;; El sombreado SOLID necesita FILLMODE=1 para mostrarse tambien en viewports.
  ;; Se deja activo (es una variable guardada en el DWG) para que regen/plot posteriores
  ;; no oculten el relleno recien creado.
  (setvar "FILLMODE" 1)
  (setvar "CTAB" oldCtab)
)


;; =====================================================================
;; LECTURA DE CSV (SEPARADOR | CON DETECCION DE RESPALDO)
;; =====================================================================

(defun AS:detect-sep (line)
  (cond
    ((AS:str-pos "|" line) "|")
    ((and (AS:str-pos ";" line) (not (AS:str-pos "," line))) ";")
    (T ",")
  )
)

(defun AS:read-csv (filepath / f line sep parts rows isFirst)
  (setq rows nil isFirst T sep "|")
  (if (setq f (open filepath "r"))
    (progn
      (while (setq line (read-line f))
        (setq line (AS:strip-bom line))
        (if isFirst
          (progn
            (setq sep (AS:detect-sep line)
                  isFirst nil)
          )
          (if (> (strlen (AS:trim line)) 0)
            (progn
              (setq parts (AS:split-char line sep))
              (if (>= (length parts) 14)
                (setq rows
                  (cons
                    (list
                      (cons "CODIGO"     (strcase (AS:trim (nth 0 parts))))
                      (cons "PROGINI"    (AS:trim (nth 1 parts)))
                      (cons "PROGFIN"    (AS:trim (nth 2 parts)))
                      (cons "LADO"       (AS:trim (nth 3 parts)))
                      (cons "UC"         (AS:trim (nth 4 parts)))
                      (cons "TITULARES"  (AS:trim (nth 5 parts)))
                      (cons "PREDIO"     (AS:trim (nth 6 parts)))
                      (cons "PREGISTRAL" (AS:trim (nth 7 parts)))
                      (cons "SECTOR"     (AS:trim (nth 8 parts)))
                      (cons "DISTRITO"   (AS:trim (nth 9 parts)))
                      (cons "PROVINCIA"  (AS:trim (nth 10 parts)))
                      (cons "DEPTO"      (AS:trim (nth 11 parts)))
                      (cons "AREA_TOTAL" (atof (AS:trim (nth 12 parts))))
                      (cons "AREA_AFECT" (atof (AS:trim (nth 13 parts))))
                    )
                    rows
                  )
                )
              )
            )
          )
        )
      )
      (close f)
    )
  )
  (reverse rows)
)

(defun AS:get-csv-path (/ defp)
  (setq defp (strcat (getvar "DWGPREFIX") *CSV_DEFAULT*))
  (if (findfile defp)
    defp
    (getfiled "Selecciona el archivo SECTORES_180_REGISTROS_ACTUALIZADO.csv"
              (getvar "DWGPREFIX") "csv" 0)
  )
)


;; =====================================================================
;; ESCALA, VIEWPORTS (vpMain, vpUbic, vpTabla), VPLAYER Y MEMBRETE
;; =====================================================================

(defun AS:pick-scale (polyW polyH vpW vpH / reqW reqH sw sh sReq chosen sc fallback)
  (setq reqW (max (* polyW *MARGEN_ENCUADRE*) *MIN_VENTANA_M*)
        reqH (max (* polyH *MARGEN_ENCUADRE*) *MIN_VENTANA_M*)
        sw (/ (* reqW 1000.0) vpW)
        sh (/ (* reqH 1000.0) vpH)
        sReq (max sw sh)
        chosen nil)
  (foreach sc *ESCALAS_STD*
    (if (and (null chosen) (>= (float sc) sReq))
      (setq chosen (float sc))))
  (if chosen
    chosen
    ;; Fuera del rango configurado: escalar en saltos enteros de 1000, nunca 134/627 etc.
    (progn
      (setq fallback (* 1000.0 (AS:ceil-positive (/ sReq 1000.0))))
      (max fallback (float (car (last *ESCALAS_STD*))))
    )
  )
)

;; Escala matematica necesaria para encajar una ventana, incluidos sus margenes.
(defun AS:required-scale (polyW polyH vpW vpH / reqW reqH sw sh)
  (if (and (numberp vpW) (numberp vpH) (> vpW 0.0) (> vpH 0.0))
    (progn
      (setq reqW (max (* (max 0.0 polyW) *MARGEN_ENCUADRE*) *MIN_VENTANA_M*)
            reqH (max (* (max 0.0 polyH) *MARGEN_ENCUADRE*) *MIN_VENTANA_M*)
            sw (/ (* reqW 1000.0) vpW)
            sh (/ (* reqH 1000.0) vpH))
      (max sw sh))
    1e99
  )
)

;; Busca un punto interior de la geometria que tambien quede dentro del panel.
;; Se prueba primero el centro del panel y luego centroide, vertices y una malla.
(defun AS:view-tile-target (pts rect / x1 y1 x2 y2 cx cy c p prev mid
                                found q ix iy nSamples dx dy l2 tval qx qy cand bestDist dist)
  (setq x1 (nth 0 rect) y1 (nth 1 rect)
        x2 (nth 2 rect) y2 (nth 3 rect)
        cx (* 0.5 (+ x1 x2)) cy (* 0.5 (+ y1 y2))
        found nil)
  (if (AS:pt-in-poly cx cy pts)
    (setq found (list cx cy)))
  (if (null found)
    (progn
      (setq c (AS:poly-interior-center pts))
      (if (and c (AS:ml-point-in-rect-p c rect)) (setq found c))))
  (if (null found)
    (foreach p pts
      (if (and (null found) (AS:ml-point-in-rect-p p rect)
               (AS:point-in-poly-or-edge-p p pts))
        (setq found p)))
  )
  (if (null found)
    (progn
      (setq prev (last pts))
      (foreach p pts
        (setq mid (list (* 0.5 (+ (car prev) (car p)))
                        (* 0.5 (+ (cadr prev) (cadr p)))))
        (if (and (null found) (AS:ml-point-in-rect-p mid rect))
          (setq found mid))
        (setq prev p)))
  )
  (if (null found)
    (progn
      (setq nSamples 13
            dx (/ (- x2 x1) (float nSamples))
            dy (/ (- y2 y1) (float nSamples))
            ix 0)
      (while (and (< ix nSamples) (null found))
        (setq iy 0)
        (while (and (< iy nSamples) (null found))
          (setq q (list (+ x1 (* (+ ix 0.5) dx))
                        (+ y1 (* (+ iy 0.5) dy))))
          (if (AS:pt-in-poly (car q) (cadr q) pts) (setq found q))
          (setq iy (1+ iy)))
        (setq ix (1+ ix))))
  )
  ;; Ultimo respaldo: proyectar el centro del panel sobre los lados del poligono.
  ;; Asi tambien se obtiene un punto util en intersecciones muy estrechas.
  (if (null found)
    (progn
      (setq prev (last pts) bestDist nil)
      (foreach p pts
        (setq dx (- (car p) (car prev))
              dy (- (cadr p) (cadr prev))
              l2 (+ (* dx dx) (* dy dy)))
        (if (> l2 1e-12)
          (progn
            (setq tval (/ (+ (* (- cx (car prev)) dx)
                             (* (- cy (cadr prev)) dy)) l2)
                  tval (max 0.0 (min 1.0 tval))
                  qx (+ (car prev) (* tval dx))
                  qy (+ (cadr prev) (* tval dy))
                  cand (list qx qy))
            (if (AS:ml-point-in-rect-p cand rect)
              (progn
                (setq dist (AS:dist2d cand (list cx cy)))
                (if (or (null bestDist) (< dist bestDist))
                  (setq bestDist dist found cand)))))
        )
        (setq prev p)))
  )
  found
)

;; Devuelve registros (pts centro ancho alto rectangulo punto-interior) para
;; cada panel real de una geometria. Los paneles tienen dimensiones iguales.
(defun AS:tile-point-in-rect-p (p rect tol)
  (and p rect (>= (length p) 2) (>= (length rect) 4)
       (numberp (car p)) (numberp (cadr p))
       (<= (- (nth 0 rect) tol) (car p) (+ (nth 2 rect) tol))
       (<= (- (nth 1 rect) tol) (cadr p) (+ (nth 3 rect) tol)))
)

(defun AS:tile-segment-rect-crossings (a b rect / x1 y1 x2 y2 dx dy rx1 ry1 rx2 ry2 tval qx qy out)
  ;; Intersecciones exactas entre un lado del poligono y los cuatro bordes
  ;; de la celda. Incluye segmentos que atraviesan la celda sin vertices dentro.
  (setq x1 (car a) y1 (cadr a)
        x2 (car b) y2 (cadr b)
        dx (- x2 x1) dy (- y2 y1)
        rx1 (nth 0 rect) ry1 (nth 1 rect)
        rx2 (nth 2 rect) ry2 (nth 3 rect)
        out nil)
  (if (> (abs dx) 1e-12)
    (foreach qx (list rx1 rx2)
      (setq tval (/ (- qx x1) dx)
            qy (+ y1 (* tval dy)))
      (if (and (>= tval -1e-10) (<= tval (+ 1.0 1e-10))
               (>= qy (- ry1 1e-8)) (<= qy (+ ry2 1e-8)))
        (setq out (cons (list qx qy) out))))
  )
  (if (> (abs dy) 1e-12)
    (foreach qy (list ry1 ry2)
      (setq tval (/ (- qy y1) dy)
            qx (+ x1 (* tval dx)))
      (if (and (>= tval -1e-10) (<= tval (+ 1.0 1e-10))
               (>= qx (- rx1 1e-8)) (<= qx (+ rx2 1e-8)))
        (setq out (cons (list qx qy) out))))
  )
  out
)

(defun AS:tile-visible-geometry-points (pts rect / out prev curr hits c rx1 ry1 rx2 ry2)
  ;; Devuelve los vertices e intersecciones que delimitan la porcion visible
  ;; del poligono dentro de la celda. No depende de que haya vertices interiores.
  (setq out nil prev (last pts))
  (foreach curr pts
    (if (AS:tile-point-in-rect-p curr rect 1e-8)
      (setq out (cons (list (car curr) (cadr curr)) out)))
    (setq hits (AS:tile-segment-rect-crossings prev curr rect))
    (foreach c hits (setq out (cons c out)))
    (setq prev curr)
  )
  ;; Si la celda esta completamente dentro del poligono, no hay vertices ni
  ;; cruces de borde: sus cuatro esquinas son los limites de la geometria visible.
  (if (null out)
    (progn
      (setq rx1 (nth 0 rect) ry1 (nth 1 rect)
            rx2 (nth 2 rect) ry2 (nth 3 rect)
            c (list (* 0.5 (+ rx1 rx2)) (* 0.5 (+ ry1 ry2))))
      (if (AS:pt-in-poly (car c) (cadr c) pts)
        (setq out (list (list rx1 ry1) (list rx1 ry2)
                        (list rx2 ry1) (list rx2 ry2))))
    )
  )
  (reverse out)
)

(defun AS:tile-content-center (pts rect / hits p minx miny maxx maxy)
  ;; Centro de la caja envolvente de la geometria REAL que intersecta la celda.
  ;; La ventana mantiene las dimensiones de la celda y su escala; solo se mueve
  ;; el centro para evitar que porciones de poligono queden arrinconadas.
  (setq hits (AS:tile-visible-geometry-points pts rect))
  (if hits
    (progn
      (setq p (car hits)
            minx (car p) maxx (car p)
            miny (cadr p) maxy (cadr p))
      (foreach p (cdr hits)
        (setq minx (min minx (car p))
              maxx (max maxx (car p))
              miny (min miny (cadr p))
              maxy (max maxy (cadr p))))
      (list (* 0.5 (+ minx maxx)) (* 0.5 (+ miny maxy)))
    )
    (list (* 0.5 (+ (nth 0 rect) (nth 2 rect)))
          (* 0.5 (+ (nth 1 rect) (nth 3 rect))))
  )
)

(defun AS:build-view-pages (pts vpW vpH / m minx miny maxx maxy polyW polyH
                                reqW reqH reqScaleW reqScaleH req
                                nCols nRows xStep yStep row col x1 y1 x2 y2
                                rect target center tileW tileH tileScale records
                                innerRect eps gridCount cx cy)
  ;; Esta rutina solo subdivide por dimensiones/escala. No consulta el numero
  ;; de intersecciones ni usa el numero de vertices como criterio de corte.
  ;; Cada celda geografica es igual y no se solapa con las celdas vecinas.
  (setq m (AS:poly-metrics pts) records nil)
  (if (and m (numberp vpW) (numberp vpH) (> vpW 0.0) (> vpH 0.0))
    (progn
      (setq minx (nth 0 m) miny (nth 1 m)
            maxx (nth 2 m) maxy (nth 3 m)
            polyW (- maxx minx) polyH (- maxy miny)
            cx (* 0.5 (+ minx maxx)) cy (* 0.5 (+ miny maxy))
            reqW (max (* (max 0.0 polyW) *MARGEN_ENCUADRE*) *MIN_VENTANA_M*)
            reqH (max (* (max 0.0 polyH) *MARGEN_ENCUADRE*) *MIN_VENTANA_M*)
            reqScaleW (/ (* reqW 1000.0) vpW)
            reqScaleH (/ (* reqH 1000.0) vpH)
            req (max reqScaleW reqScaleH)
            nCols 1 nRows 1)
      (if (> req *AS_SPLIT_SCALE_LIMIT*)
        (progn
          ;; El numero de celdas se calcula por el exceso de escala de CADA eje.
          ;; Las dimensiones y el margen determinan el corte; los vertices no.
          (setq nCols (max 1 (AS:ceil-positive (/ reqScaleW *AS_SPLIT_SCALE_LIMIT*)))
                nRows (max 1 (AS:ceil-positive (/ reqScaleH *AS_SPLIT_SCALE_LIMIT*))))
        )
      )
      (if (> (* nCols nRows) 400)
        (progn
          (princ (strcat "\n[ERROR DIVISION ESCALA] La geometria requiere una reticula de "
                         (itoa nCols) " x " (itoa nRows)
                         " paneles; supera el limite preventivo de 400 celdas."))
          (setq records nil)
        )
        (if (> req *AS_SPLIT_SCALE_LIMIT*)
          (progn
            ;; Partición en celdas geográficas equivalentes, sin solapar sus
            ;; límites. Cada viewport conserva un margen de encuadre normal.
            (setq xStep (/ polyW (float nCols))
                  yStep (/ polyH (float nRows))
                  row 0)
            (while (< row nRows)
              (setq col 0)
              (while (< col nCols)
                (setq x1 (+ minx (* col xStep))
                      x2 (if (= col (1- nCols)) maxx (+ x1 xStep))
                      y1 (+ miny (* row yStep))
                      y2 (if (= row (1- nRows)) maxy (+ y1 yStep))
                      rect (list x1 y1 x2 y2)
                      ;; Centrar el viewport en la extension real del poligono
                      ;; dentro de esta celda, no en el centro vacio de la reticula.
                      center (AS:tile-content-center pts rect)
                      tileW (- x2 x1)
                      tileH (- y2 y1)
                      tileScale (min *AS_SPLIT_SCALE_LIMIT* (AS:pick-scale tileW tileH vpW vpH))
                      eps (min 0.001 (* 0.0001 tileW) (* 0.0001 tileH))
                      innerRect (list (+ x1 eps) (+ y1 eps) (- x2 eps) (- y2 eps))
                      target (AS:view-tile-target pts rect))
                ;; Agregar solamente celdas con geometria real en su interior.
                (if (AS:ml-poly-rect-hit-p pts innerRect)
                  (setq records
                    (append records
                      (list (list pts center tileW tileH rect target tileScale))))
                )
                (setq col (1+ col))
              )
              (setq row (1+ row))
            )
          )
          ;; Sin subdivisión: conserva el encuadre y la escala comercial normal.
          (setq rect (list minx miny maxx maxy)
                center (list cx cy)
                target (AS:view-tile-target pts rect)
                records (list (list pts center polyW polyH rect target nil)))
        )
      )
    )
  )
  records
)

;; Devuelve (vpMain vpUbic vpTabla) separando siempre vpTabla por su capa *CAPA_VP_TABLA*
(defun AS:find-vps (layName / ss i n en ed vpId vpW vpH area vh sc lay
                              vpMain maxArea vpUbic bestUbicDiff diff vpTabla
                              vpTablaArea vpTablaRank rank)
  (setq ss (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 layName)))
        vpMain nil maxArea -1.0
        vpUbic nil bestUbicDiff 1e99
        vpTabla nil vpTablaArea 1e99 vpTablaRank 99)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              vpId (cdr (assoc 69 ed))
              vpW (cdr (assoc 40 ed))
              vpH (cdr (assoc 41 ed))
              vh  (cdr (assoc 45 ed))
              lay (strcase (cdr (assoc 8 ed))))
        (if (and vpId (> vpId 1) vpW vpH (> vpW 1.0) (> vpH 1.0))
          (if (or (= lay (strcase *CAPA_VP_TABLA*))
                  (= lay (strcase *CAPA_VP_TABLA_ALT*)))
            (progn
              (setq area (* vpW vpH)
                    rank (if (= lay (strcase *CAPA_VP_TABLA_ALT*)) 0 1))
              ;; CUADROS tiene prioridad sobre el nombre historico AUTO_VP_TABLA.
              ;; Si hay mas de uno en la misma capa, se elige el de menor superficie.
              (if (or (< rank vpTablaRank)
                      (and (= rank vpTablaRank) (< area vpTablaArea)))
                (setq vpTabla en vpTablaArea area vpTablaRank rank)
              )
            )
            (progn
              (setq area (* vpW vpH))
              (if (> area maxArea)
                (setq maxArea area vpMain en)
              )
              (if (and vh (> vh 0.0))
                (progn
                  (setq sc (/ (* vh 1000.0) vpH)
                        diff (abs (- sc *ESCALA_UBIC*)))
                  (if (and (< area 40000.0) (< diff bestUbicDiff))
                    (setq bestUbicDiff diff vpUbic en)
                  )
                )
              )
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (if (equal vpMain vpUbic) (setq vpUbic nil))
  (list vpMain vpUbic vpTabla)
)
(defun AS:ensure-vp-on (vpEnt / ed st onFlag)
  (setq ed (entget vpEnt)
        st (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        onFlag (if (assoc 68 ed) (cdr (assoc 68 ed)) 0))
  (if (or (= onFlag 0) (/= 0 (logand st 131072)))
    (progn
      (command "_.PSPACE")
      (command "_.-VPORTS" "_ON" vpEnt "")
      (setq ed (entget vpEnt))
    )
  )
  (cdr (assoc 69 ed))
)

(defun AS:set-vp-view (vpEnt cx cy viewH lockMode / ed vpId status locked finalLock)
  (command "_.PSPACE")
  (setq vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384)))
  (if (and vpId (> vpId 1))
    (progn
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (command "_.ZOOM" "_C" (list cx cy 0.0) (rtos viewH 2 6))
      (command "_.PSPACE")
      (setq finalLock
        (cond
          ((= lockMode 'KEEP) locked)
          (lockMode T)
          (T nil)
        )
      )
      (if finalLock (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
    )
  )
)

(defun AS:set-vp-window (vpEnt x1 y1 x2 y2 lockMode / ed vpId status locked finalLock)
  (command "_.PSPACE")
  (setq vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384)))
  (if (and vpId (> vpId 1))
    (progn
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (AS:vp-zoom-anchored vpEnt x1 y1 x2 y2)
      (command "_.PSPACE")
      (setq finalLock
        (cond
          ((= lockMode 'KEEP) locked)
          (lockMode T)
          (T nil)
        )
      )
      (if finalLock (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
    )
  )
)

;; Redimensiona el rectangulo fisico del viewport de tabla a la proporcion de
;; tableBounds. Mantiene fija la arista superior y luego encuadra los datos.
(defun AS:fit-vp-physical-to-table (vpEnt bounds / ed p10 vpW oldH topY newH modelW modelH
                                           margin newP10 vpId status locked x1 y1 x2 y2)
  (if (and vpEnt bounds)
    (progn
      (command "_.PSPACE")
      (setq ed (entget vpEnt)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            oldH (cdr (assoc 41 ed))
            x1 (nth 0 bounds) y1 (nth 1 bounds)
            x2 (nth 2 bounds) y2 (nth 3 bounds)
            modelW (- x2 x1)
            modelH (- y2 y1)
            margin (if *TABLA_MARGEN_MM* *TABLA_MARGEN_MM* 1.0)
            status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
            locked (/= 0 (logand status 16384)))
      (if (and p10 vpW oldH (> vpW (* 2.0 margin))
               (> modelW 1e-9) (> modelH 1e-9))
        (progn
          (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
          (setq topY (+ (cadr p10) (* 0.5 oldH))
                newH (+ (* modelH (/ (- vpW (* 2.0 margin)) modelW))
                        (* 2.0 margin))
                newH (max 8.0 newH)
                newP10 (list (car p10) (- topY (* 0.5 newH))
                             (if (caddr p10) (caddr p10) 0.0))
                ed (AS:set-dxf ed 10 newP10)
                ed (AS:set-dxf ed 41 newH))
          (if (entmod ed)
            (progn
              (entupd vpEnt)
              ;; El zoom vuelve a encajar el contenido con el nuevo alto del marco.
              (AS:set-vp-window vpEnt x1 y1 x2 y2 T)
            )
            (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
          )
        )
      )
    )
  )
)

;; Congela TODAS las capas (*) en el viewport indicado y descongela SOLO keepLayers
(defun AS:set-vp-only-layers (vpEnt keepLayers / ed vpId status locked keepStr lay oldLay guardLay)
  ;; Congela todas las capas en el viewport y descongela solo keepLayers.
  ;; Cambia CLAYER antes del congelado global para evitar que una capa actual
  ;; (en especial 0) permanezca visible por una excepcion de AutoCAD.
  (command "_.PSPACE")
  (setq oldLay (getvar "CLAYER")
        guardLay (car keepLayers)
        vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384)))
  (if (and vpId (> vpId 1) keepLayers)
    (progn
      (foreach lay keepLayers
        (if (and lay (/= lay "")) (AS:ensure-existing-layer-on lay)))
      (if (and guardLay (tblsearch "LAYER" guardLay)) (setvar "CLAYER" guardLay))
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (command "_.VPLAYER" "_F" "*" "_C" "")
      (while (> (getvar "CMDACTIVE") 0) (command ""))
      ;; La capa 0 se congela explicitamente; no suele ser una capa cartografica deseada.
      (command "_.VPLAYER" "_F" "0" "_C" "")
      (while (> (getvar "CMDACTIVE") 0) (command ""))
      (setq keepStr "")
      (foreach lay keepLayers
        (if (and lay (/= lay "") (tblsearch "LAYER" lay))
          (setq keepStr (if (= keepStr "") lay (strcat keepStr "," lay))))
      )
      (if (/= keepStr "")
        (progn
          (command "_.VPLAYER" "_T" keepStr "_C" "")
          (while (> (getvar "CMDACTIVE") 0) (command ""))))
      (command "_.PSPACE")
      (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
      (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
      T
    )
    nil
  )
)

;; Aislamiento estricto del viewport de tabla. La capa de tabla se hace
;; temporalmente actual antes de congelar *, evitando que la capa 0 (o la
;; capa actual heredada de la plantilla) quede visible por ser la capa actual.
(defun AS:set-vp-table-only-layers (vpEnt keepLayers / ed vpId status locked keepStr lay
                                           oldLay tableLay)
  (command "_.PSPACE")
  (setq oldLay (getvar "CLAYER")
        tableLay (car keepLayers)
        vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384)))
  (if (and vpId (> vpId 1) tableLay (tblsearch "LAYER" tableLay))
    (progn
      (foreach lay keepLayers (AS:ensure-existing-layer-on lay))
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      ;; Evita que el layer 0 sea inmune al congelado global por estar actual.
      (setvar "CLAYER" tableLay)
      (command "_.VPLAYER" "_F" "*" "_C" "")
      (while (> (getvar "CMDACTIVE") 0) (command ""))
      ;; Asegura tambien el congelado explicito del layer 0.
      (command "_.VPLAYER" "_F" "0" "_C" "")
      (while (> (getvar "CMDACTIVE") 0) (command ""))
      (setq keepStr "")
      (foreach lay keepLayers
        (if (and lay (/= lay "") (tblsearch "LAYER" lay))
          (setq keepStr (if (= keepStr "") lay (strcat keepStr "," lay)))
        )
      )
      (if (/= keepStr "")
        (progn
          (command "_.VPLAYER" "_T" keepStr "_C" "")
          (while (> (getvar "CMDACTIVE") 0) (command ""))
        )
      )
      (command "_.PSPACE")
      (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
      (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
      T
    )
  )
)

(defun AS:set-mtext-str (en newStr / ed out rest chunk)
  (setq ed (entget en) out nil)
  (foreach pair ed
    (if (not (member (car pair) '(1 3)))
      (setq out (cons pair out))
    )
  )
  (setq out (reverse out)
        rest newStr)
  (while (> (strlen rest) 250)
    (setq chunk (substr rest 1 250)
          rest (substr rest 251)
          out (append out (list (cons 3 chunk))))
  )
  (setq out (append out (list (cons 1 rest))))
  (entmod out)
  (entupd en)
)

;; Actualizacion exacta de los 14 atributos del bloque MEMBRETE (identico a v4)
(defun AS:compact-tag (tag / i ch code out)
  ;; Unifica PROG. INICIAL, PROG INICIAL y PROGINICIAL.
  (setq tag (strcase (if (= (type tag) 'STR) tag "")) i 1 out "")
  (while (<= i (strlen tag))
    (setq ch (substr tag i 1) code (ascii ch))
    (if (or (and (>= code 48) (<= code 57))
            (and (>= code 65) (<= code 90)))
      (setq out (strcat out ch)))
    (setq i (1+ i)))
  out
)

(defun AS:strip-km-prefix (s / t1)
  (setq t1 (AS:trim s))
  (if (and (>= (strlen t1) 2) (= (strcase (substr t1 1 2)) "KM"))
    (AS:trim (substr t1 3)) t1)
)

(defun AS:strip-km-suffix (s / t1 n)
  (setq t1 (AS:trim s) n (strlen t1))
  (if (and (>= n 2) (= (strcase (substr t1 (- n 1) 2)) "KM"))
    (AS:trim (substr t1 1 (- n 2))) t1)
)

(defun AS:format-progress (raw / s p left right)
  ;; Conserva el dato CSV; solo unifica la escritura km 69 + 234.
  (setq s (AS:trim raw) p (AS:str-pos "+" s))
  (if p
    (progn
      (setq left (AS:strip-km-prefix (substr s 1 p))
            right (AS:strip-km-suffix (substr s (+ p 2))))
      (strcat "km " left " + " right))
    s)
)

(defun AS:normalize-title-name (s / i ch out lastSpace)
  (setq s (AS:trim s) i 1 out "" lastSpace T)
  (while (<= i (strlen s))
    (setq ch (substr s i 1))
    (if (member (ascii ch) '(9 32))
      (if (not lastSpace) (setq out (strcat out " ") lastSpace T))
      (setq out (strcat out ch) lastSpace nil))
    (setq i (1+ i)))
  (AS:trim out)
)

(defun AS:split-title-holders (raw / s up p delim a b d)
  ;; Cada titular se separa en su propio renglon. Incluye el par del ejemplo.
  (setq s (AS:trim raw) up (strcase s))
  (cond
    ((and (AS:str-pos "VEGA DE EUSTAQUIO" up)
          (AS:str-pos "EUSTAQUIO ZAVALETA AUSBERTO ALEJANDRO" up))
      (list "VEGA DE EUSTAQUIO SEGUNDA I."
            "EUSTAQUIO ZAVALETA AUSBERTO ALEJANDRO"))
    (T
      (setq p nil delim nil)
      (foreach d '(";" " / " " Y " " & " "\\P" "\\p")
        (if (null p)
          (progn
            (setq p (AS:str-pos (strcase d) up))
            (if p (setq delim d)))))
      (if p
        (progn
          (setq a (AS:normalize-title-name (substr s 1 p))
                b (AS:normalize-title-name (substr s (+ p (strlen delim) 1))))
          (if (and (/= a "") (/= b "")) (list a b)
            (list (AS:normalize-title-name s))))
        (list (AS:normalize-title-name s)))))
)

(defun AS:format-titulares-mtext (raw / names name1 name2 hscale)
  (setq names (AS:split-title-holders raw)
        name1 (if names (car names) "")
        name2 (if (cadr names) (cadr names) "")
        hscale (rtos *TITULARES_NOMBRE_SCALE* 2 2))
  (strcat "\\A1;TITULARES:\\P\\H" hscale "x;" name1
          (if (/= name2 "") (strcat "\\P\\H" hscale "x;" name2) ""))
)

(defun AS:update-membrete (layName rec / ss i n en ed sub subEd tag tagN val changed subNew)
  (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 *BLOQUE_MEMB*) (cons 410 layName))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en) changed nil)
        (if (= (cdr (assoc 66 ed)) 1)
          (progn
            (setq sub (entnext en))
            (while (and sub (/= (cdr (assoc 0 (setq subEd (entget sub)))) "SEQEND"))
              (if (= (cdr (assoc 0 subEd)) "ATTRIB")
                (progn
                  (setq tag (if (assoc 2 subEd) (cdr (assoc 2 subEd)) "")
                        tagN (AS:compact-tag tag)
                        val nil)
                  (cond
                    ((= tagN "PROGINICIAL")
                      (setq val (AS:format-progress (cdr (assoc "PROGINI" rec))))
                    )
                    ((= tagN "PROGFINAL")
                      (setq val (AS:format-progress (cdr (assoc "PROGFIN" rec))))
                    )
                    ((= tagN "LADO")             (setq val (cdr (assoc "LADO" rec))))
                    ((= tagN "UC")               (setq val (cdr (assoc "UC" rec))))
                    ((= tagN "PREDIO")           (setq val (cdr (assoc "PREDIO" rec))))
                    ((= tagN "PREGISTRAL")       (setq val (cdr (assoc "PREGISTRAL" rec))))
                    ((= tagN "SECTOR")           (setq val (cdr (assoc "SECTOR" rec))))
                    ((= tagN "DISTRITO")         (setq val (cdr (assoc "DISTRITO" rec))))
                    ((= tagN "PROVINCIA")        (setq val (cdr (assoc "PROVINCIA" rec))))
                    ((= tagN "DEPARTAMENTO")     (setq val (cdr (assoc "DEPTO" rec))))
                    ((= tagN "CODIGO")           (setq val (cdr (assoc "CODIGO" rec))))
                    ((= tagN "NRO")              (setq val (cdr (assoc "CODIGO" rec))))
                    ((member tagN '("LAMINA" "LMINA")) (setq val (cdr (assoc "CODIGO" rec))))
                  )
                  (setq subNew subEd)
                  (if (and val (assoc 1 subNew))
                    (setq subNew (subst (cons 1 val) (assoc 1 subNew) subNew)))
                  ;; Altura fija e idempotente, solo para las dos progresivas.
                  (if (member tagN '("PROGINICIAL" "PROGFINAL"))
                    (setq subNew (AS:set-dxf subNew 40 *MEMBRETE_PROG_MM*))
                  )
                  (if (or (and val (assoc 1 subNew))
                          (member tagN '("PROGINICIAL" "PROGFINAL")))
                    (progn (entmod subNew) (setq changed T)))
                )
              )
              (setq sub (entnext sub))
            )
            (if changed (entupd en))
          )
        )
        (setq i (1+ i))
      )
    )
  )
)

;; Actualizacion exacta de textos sueltos (TITULARES, ESCALA, FECHA - identico a v4)
(defun AS:update-loose-texts (layName rec scaleDenom / ss i n en ed full up escCount escUbicCount entLay)
  (setq ss (ssget "_X" (list '(0 . "MTEXT,TEXT") (cons 410 layName)))
        escCount 0 escUbicCount 0)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              entLay (if (assoc 8 ed) (strcase (cdr (assoc 8 ed))) "")
              full (AS:text-full ed)
              up (strcase full))
        (cond
          ((AS:str-pos "TITULARES" up)
            (AS:set-mtext-str en (AS:format-titulares-mtext (cdr (assoc "TITULARES" rec))))
            (if (= (cdr (assoc 0 (entget en))) "MTEXT")
              (progn (entmod (AS:set-dxf (entget en) 75 0)) (entupd en)))
          )
          ((and (AS:str-pos "ESCALA" up)
                (wcmatch entLay "AUTO_SEC_*_ESC_UBIC"))
            ;; La escala del localizador se dibuja en una capa dedicada y no
            ;; debe confundirse con el texto de escala del viewport principal.
            (setq escUbicCount (1+ escUbicCount))
          )
          ((AS:str-pos "ESCALA" up)
            (AS:set-mtext-str en (strcat "ESCALA:  1/" (AS:fmt-scale scaleDenom)))
            (setq escCount (1+ escCount))
          )
          ((and (/= *FECHA_PLANO* "") (< (strlen full) 20)
                (wcmatch full "*??.??.??*"))
            (AS:set-mtext-str en (strcat "\\A1;" *FECHA_PLANO*)))
        )
        (setq i (1+ i))
      )
    )
  )
  (if (= (+ escCount escUbicCount) 0)
    (princ (strcat "\n[AVISO ESCALA] No se encontro texto ESCALA en el layout " layName "."))
  )
  ;; La mascara se genera despues de actualizar la escala real del viewport principal.
  (AS:mask-layout-scale-texts layName)
  escCount
)

(defun AS:ceil-positive (x / n)
  (setq n (fix x))
  (if (> x n) (1+ n) (max 1 n))
)

(defun AS:sheet-name (code page / suf maxBase)
  (if (= page 1)
    code
    (progn
      (setq suf (strcat "_" (if (< page 10) "0" "") (itoa page))
            maxBase (- 31 (strlen suf)))
      (strcat (substr code 1 (min (strlen code) maxBase)) suf)
    )
  )
)

(defun AS:table-sheet-name (code partIndex / suf maxBase)
  ;; Nombre reservado para la lamina adicional de tablas de cada pieza.
  ;; Sufijo _T01... evita colisionar con las laminas cartograficas _02..._99.
  (setq suf (strcat "_T" (if (< partIndex 10) "0" "") (itoa partIndex))
        maxBase (- 31 (strlen suf)))
  (strcat (substr code 1 (min (strlen code) maxBase)) suf)
)

(setq *AS_TABLE_LAYOUTS* nil)

(defun AS:is-table-sheet (layoutName /)
  (and layoutName *AS_TABLE_LAYOUTS*
       (member (strcase layoutName) *AS_TABLE_LAYOUTS*))
)

(defun AS:delete-old-split-layouts (code / page nm oldTab)
  ;; Quita solo los nombres reservados por esta rutina (_02..._99).
  (setq oldTab (getvar "CTAB") page 2)
  (while (<= page 99)
    (setq nm (AS:sheet-name code page))
    (if (AS:layout-exists-p nm)
      (progn
        (if (= (strcase (getvar "CTAB")) (strcase nm)) (setvar "CTAB" "Model"))
        (command "_.LAYOUT" "_D" nm)
      )
    )
    (setq page (1+ page))
  )
  ;; Elimina tambien las laminas de continuacion de tabla de ejecuciones previas.
  (setq page 1)
  (while (<= page 99)
    (setq nm (AS:table-sheet-name code page))
    (if (AS:layout-exists-p nm)
      (progn
        (if (= (strcase (getvar "CTAB")) (strcase nm)) (setvar "CTAB" "Model"))
        (command "_.LAYOUT" "_D" nm)
      )
    )
    (setq page (1+ page))
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
)

(defun AS:entdel-unlock-layer (en / ed lay lo layEd flags unlocked res restoreEd)
  ;; Entdel temporalmente desbloquea la capa si hace falta y restaura su estado.
  ;; Evita que textos/bloques heredados sobrevivan por estar en capas bloqueadas.
  (setq ed (if en (entget en) nil)
        lay (if ed (cdr (assoc 8 ed)) nil)
        lo (if lay (tblobjname "LAYER" lay) nil)
        layEd (if lo (entget lo) nil)
        flags (if layEd (cdr (assoc 70 layEd)) 0)
        unlocked nil)
  (if (and lo (/= 0 (logand flags 4)))
    (progn
      (setq restoreEd (subst (cons 70 (logand flags (~ 4))) (assoc 70 layEd) layEd))
      (if (entmod restoreEd)
        (progn (entupd lo) (setq unlocked T)))
    )
  )
  (setq res (if en (entdel en) nil))
  (if unlocked
    (progn
      (setq layEd (entget lo))
      (if layEd
        (progn
          (setq layEd (subst (cons 70 flags) (assoc 70 layEd) layEd))
          (entmod layEd)
          (entupd lo)))
    )
  )
  (and res T)
)

(defun AS:paper-entity-bbox (en / obj mn mx res mnL mxL bb)
  ;; Caja real de cualquier entidad de Papel: tambien incluye extents de INSERT,
  ;; bloques de norte, textos alineados y MLeaders. Fallback DXF para casos no COM.
  (vl-load-com)
  (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list en))
        bb nil)
  (if (not (vl-catch-all-error-p obj))
    (progn
      (setq res (vl-catch-all-apply 'vla-GetBoundingBox (list obj 'mn 'mx)))
      (if (not (vl-catch-all-error-p res))
        (progn
          (setq mnL (AS:ml-variant-list mn)
                mxL (AS:ml-variant-list mx))
          (if (and mnL mxL (>= (length mnL) 2) (>= (length mxL) 2))
            (setq bb (list (car mnL) (cadr mnL) (car mxL) (cadr mxL)))))
      )
      (vlax-release-object obj)))
  (if bb bb
    (vl-catch-all-apply 'AS:ent-bbox (list en)))
)

(defun AS:clear-table-sheet-grid (layoutName / ss i en deleted remain)
  ;; GRILLA_COORD es geometria de Papel; se elimina completa solo en el layout Txx.
  (setq deleted 0
        ss (ssget "_X" (list (cons 8 *CAPA_GRILLA*) (cons 410 layoutName))))
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq en (ssname ss i))
        (if (AS:entdel-unlock-layer en)
          (setq deleted (1+ deleted)))
        (setq i (1+ i)))))
  (setq remain (ssget "_X" (list (cons 8 *CAPA_GRILLA*) (cons 410 layoutName))))
  (princ (strcat "\n[CONTINUACION TABLA] Grilla GRILLA_COORD eliminada: "
                 (itoa deleted) " | restante: "
                 (if remain (itoa (sslength remain)) "0") "."))
  (if remain (sslength remain) 0)
)

(defun AS:clear-table-sheet-map-furniture (layoutName vpMain keepEntities tableLay /
                                              oldTab ed p10 vpW vpH x1 y1 x2 y2
                                              clipSs clipHandles j vpEd clipH
                                              ss i en eed typ lay bb deleted skipped handle gridRemain)
  ;; Limpia exclusivamente la decoracion de mapa heredada por la copia _Txx.
  ;; GRILLA_COORD es la grilla real de Papel; tambien se borran titulo, escala,
  ;; datum y norte dentro de vpMain. Se conservan marco, recortes y MLeader del localizador.
  (setq oldTab (getvar "CTAB") deleted 0 skipped 0 clipHandles nil)
  (if (and layoutName vpMain (entget vpMain))
    (progn
      (setvar "CTAB" layoutName)
      (command "_.PSPACE")
      (setq ed (entget vpMain)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed)))
      (if (and p10 (numberp vpW) (numberp vpH) (> vpW 2.0) (> vpH 2.0))
        (progn
          ;; Quitar la grilla de Papel, no la capa de Modelo homonima del sector.
          (AS:clear-table-sheet-grid layoutName)
          (if (and *AS_LAST_GRID_LAYER* (/= *AS_LAST_GRID_LAYER* ""))
            (AS:clear-layer-on-layout *AS_LAST_GRID_LAYER* layoutName))
          ;; Guardar los contornos de recorte asociados a cada viewport.
          (setq clipSs (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 layoutName))))
          (if clipSs
            (progn
              (setq j 0)
              (while (< j (sslength clipSs))
                (setq vpEd (entget (ssname clipSs j))
                      clipH (if (assoc 340 vpEd) (cdr (assoc 340 vpEd)) nil))
                (if clipH (setq clipHandles (cons clipH clipHandles)))
                (setq j (1+ j)))))
          ;; Margen interior de 0.75 mm: nunca se toca el marco de vpMain.
          (setq x1 (- (car p10) (- (* 0.5 vpW) 0.75))
                x2 (+ (car p10) (- (* 0.5 vpW) 0.75))
                y1 (- (cadr p10) (- (* 0.5 vpH) 0.75))
                y2 (+ (cadr p10) (- (* 0.5 vpH) 0.75))
                ss (ssget "_X" (list (cons 410 layoutName))))
          (if ss
            (progn
              (setq i 0)
              (while (< i (sslength ss))
                (setq en (ssname ss i)
                      eed (entget en)
                      typ (if (assoc 0 eed) (cdr (assoc 0 eed)) "")
                      lay (if (assoc 8 eed) (cdr (assoc 8 eed)) "")
                      handle (if (assoc 5 eed) (cdr (assoc 5 eed)) nil))
                (if (and (/= typ "VIEWPORT")
                         (or (null tableLay) (/= (strcase lay) (strcase tableLay)))
                         (not (member handle clipHandles))
                         (not (member en keepEntities)))
                  (progn
                    (setq bb (AS:paper-entity-bbox en))
                    (if (and bb (not (vl-catch-all-error-p bb)) (>= (length bb) 4))
                      (if (and (<= (nth 0 bb) x2) (>= (nth 2 bb) x1)
                               (<= (nth 1 bb) y2) (>= (nth 3 bb) y1))
                        (if (AS:entdel-unlock-layer en)
                          (setq deleted (1+ deleted))
                          (setq skipped (1+ skipped)))
                        (setq skipped (1+ skipped)))
                      (setq skipped (1+ skipped))))
                  (setq skipped (1+ skipped)))
                (setq i (1+ i)))))
          ;; Comprobacion final en el layout duplicado: no debe quedar grilla de Papel.
          (setq gridRemain (ssget "_X" (list (cons 8 *CAPA_GRILLA*) (cons 410 layoutName))))
          (command "_.REGEN")
          (princ (strcat "\n[CONTINUACION TABLA] Limpieza de vpMain: eliminadas="
                         (itoa deleted) " | preservadas/fuera=" (itoa skipped)
                         " | GRILLA_COORD restante="
                         (if gridRemain (itoa (sslength gridRemain)) "0") ".")))
        (princ (strcat "\n[CONTINUACION TABLA] No se pudo obtener el rectangulo de vpMain en " layoutName ".")))
    )
    (princ "\n[CONTINUACION TABLA] No se encontro vpMain para limpiar la lamina."))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  deleted
)

(defun AS:panel-centers (cx cy reqW reqH vpW vpH / cols rows totalW totalH x0 y0 r c out)
  (setq cols (AS:ceil-positive (/ reqW vpW))
        rows (AS:ceil-positive (/ reqH vpH))
        totalW (* cols vpW)
        totalH (* rows vpH)
        x0 (- cx (* 0.5 totalW))
        y0 (- cy (* 0.5 totalH))
        out nil r 0)
  (while (< r rows)
    (setq c 0)
    (while (< c cols)
      (setq out (append out
        (list (list (+ x0 (* (+ c 0.5) vpW))
                    (+ y0 (* (+ r 0.5) vpH)))))
            c (1+ c))
    )
    (setq r (1+ r))
  )
  (list cols rows out)
)

(defun AS:draw-black-intersection-outlines (code pieces / lay pts p en)
  ;; Contorno negro mas grueso sobre cada poligono de interseccion, sin alterar la fuente.
  (setq lay (strcat "AUTO_SEC_" code "_CONTORNO_NEGRO"))
  (setq *AS_LAST_OUTLINE_LAYER* lay)
  (AS:ensure-layer-ex lay 7 nil 1)
  (AS:clear-layer lay)
  (foreach pts pieces
    (if (and pts (>= (length pts) 3))
      (progn
        (setq en (entmakex
          (append
            (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") '(410 . "Model")
                  (cons 8 lay) '(62 . 7) '(370 . 50) '(100 . "AcDbPolyline")
                  (cons 90 (length pts)) '(70 . 1) '(38 . 0.0))
            (mapcar '(lambda (p) (list 10 (car p) (cadr p))) pts))))
      )
    )
  )
  lay
)

(defun AS:verify-giant-panel-viewports (code mapNames / nm vps vpMain ed vpH viewH scale ok checked)
  ;; En modo gigante cada panel debe quedar exactamente en la escala de referencia 1:1000.
  (setq ok T checked 0)
  (foreach nm mapNames
    (setq vps (AS:find-vps nm)
          vpMain (nth 0 vps)
          ed (if vpMain (entget vpMain) nil)
          vpH (if ed (cdr (assoc 41 ed)) nil)
          viewH (if ed (cdr (assoc 45 ed)) nil)
          scale (if (and (numberp vpH) (numberp viewH) (> vpH 0.0) (> viewH 0.0))
                  (/ (* viewH 1000.0) vpH) nil))
    (if (and scale (< (abs (- scale 1000.0)) 1.0))
      (progn
        (setq checked (1+ checked))
        (princ (strcat "\n[OK ZOOM GIGANTE] " nm " | escala=1/" (rtos scale 2 2) ".")))
      (progn
        (setq ok nil)
        (princ (strcat "\n[ERROR ZOOM GIGANTE] " nm
                       " | escala=" (if scale (strcat "1/" (rtos scale 2 2)) "NO DISPONIBLE")
                       " | requerida=1/1000. No se exportara el sector."))))
  )
  (and ok (= checked (length mapNames)))
)

(defun AS:configure-split-layouts-CORE(code rec pBox polyLay hatchLay vertLay scaleDenom /
                                   cx cy pw ph vps vpMain vpUbic vpTabla
                                   edMain vpW vpH partPolys partPts partMetrics
                                   polyTotal pageRecords pageRec tileRecords tileRec
                                   total names page nm vps2 main2 ubic2 uEd uH uViewH
                                   i oldTab keep center partW partH partScale viewH
                                   tableLay tableOK allTablesOK ss partIdx partAnn
                                   vLay dLay haloLay kmInfo kmLay vertMm keepBase
                                   tabNm tabVps tabMain tabUbic tabBlank tabOK
                                   tabMleaders tabUbicMleaders mlEn tableNames allSheets
                                   polyIdx tileIdx tileCount pageTarget tileScale
                                   failSplit tileRect tableSheetName pagesBefore
                                   tableRowsPerSheet tablePage tablePages partTableNames partFirstTab
                                   tableBase tabRes allAnnotationsOK allIsolationOK allZoomsOK allKmOK annRetry giantMode suffix kmOnceRes
                                   tablePageCount cleanTablePts)
  ;; Flujo independiente en tres niveles:
  ;; 1) cada polilinea afectada sigue siendo una interseccion independiente;
  ;; 2) cada interseccion puede producir varios paneles SOLO por dimensiones/escala;
  ;; 3) la tabla completa se emite una vez por interseccion y solo pasa a Txx
  ;;    cuando supera 25 vertices, como en la regla preexistente.
  (if (and code pBox)
    (progn
      (setq *AS_PP_TOTAL_AREA_HA* (/ (cdr (assoc "AREA_TOTAL" rec)) 10000.0)
            cx (* 0.5 (+ (nth 0 pBox) (nth 2 pBox)))
            cy (* 0.5 (+ (nth 1 pBox) (nth 3 pBox)))
            pw (- (nth 2 pBox) (nth 0 pBox))
            ph (- (nth 3 pBox) (nth 1 pBox))
            oldTab (getvar "CTAB")
            giantMode *AS_GIANT_MODEL_ONCE*
            tableLay (if *AS_LAST_TABLE_LAYER* *AS_LAST_TABLE_LAYER*
                       (strcat "AUTO_SEC_" code "_ANOT_TABLA"))
            partPolys nil pageRecords nil tableNames nil
            tableRowsPerSheet 50
            allKmOK T
            *AS_TABLE_LAYOUTS* nil
            ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model"))))
      ;; Capturar las intersecciones ya generadas por el flujo original.
      (if ss
        (progn
          (setq i 0)
          (while (< i (sslength ss))
            (setq partPts (AS:poly-pts (ssname ss i)))
            (if giantMode
              (setq partPts (AS:orient-cw (AS:clean-poly-pts partPts *VERT_MIN_DIST*))))
            (if (and partPts (>= (length partPts) 3))
              (setq partPolys (append partPolys (list partPts))))
            (setq i (1+ i))
          )
        )
      )
      (setq polyTotal (length partPolys))
      (setvar "CTAB" code)
      (setq vps (AS:find-vps code)
            vpMain (nth 0 vps)
            vpUbic (nth 1 vps)
            vpTabla (nth 2 vps))
      (if (and vpMain (> polyTotal 0))
        (progn
          (setq edMain (entget vpMain)
                vpW (cdr (assoc 40 edMain))
                vpH (cdr (assoc 41 edMain))
                failSplit nil
                polyIdx 1)
          ;; Crear primero TODOS los registros de TODAS las intersecciones.
          ;; Este bucle termina antes de crear layouts: la subdivisión por escala
          ;; nunca se mezcla con la separacion por numero de intersecciones.
          ;; El numero de vertices no interviene en la cantidad de paneles.
          (foreach partPts partPolys
            (setq tileRecords (AS:build-view-pages partPts vpW vpH)
                  tileCount (length tileRecords)
                  tileIdx 1
                  pagesBefore (length pageRecords))
            (if (and tileRecords (> tileCount 0))
              (progn
                (if (> tileCount 1)
                  (princ
                    (strcat "\n[DIVISION POR ESCALA] Interseccion " (itoa polyIdx)
                            " de " (itoa polyTotal) ": " (itoa tileCount)
                            " paneles por largo/ancho; escala maxima 1/"
                            (AS:fmt-scale *AS_SPLIT_SCALE_LIMIT*)
                            ". Vertices originales=" (itoa (length partPts))
                            " (sin alterar el criterio de tablas).")))
                (foreach tileRec tileRecords
                  (setq pageRecords
                    (append pageRecords
                      (list (append tileRec (list polyIdx tileIdx tileCount))))
                        tileIdx (1+ tileIdx))
                )
                (if (/= (- (length pageRecords) pagesBefore) tileCount)
                  (progn
                    (setq failSplit T)
                    (princ (strcat "\n[ERROR DIVISION ESCALA] Interseccion " (itoa polyIdx)
                                   ": registros agregados no coinciden con los paneles calculados."))
                  )
                )
              )
              (progn
                (setq failSplit T)
                (princ (strcat "\n[ERROR DIVISION ESCALA] Interseccion " (itoa polyIdx)
                               ": no se pudo calcular ningun panel."))
              )
            )
            (setq polyIdx (1+ polyIdx))
          )
          (setq total (length pageRecords)
                giantMode *AS_GIANT_MODEL_ONCE*
                tablePageCount 0)
          ;; Preflight: los nombres T01..T99 son un espacio reservado y se
          ;; deben validar antes de borrar/crear layouts. Cada interseccion
          ;; aporta una sola tabla completa, nunca una por panel.
          (foreach partPts partPolys
            (setq cleanTablePts
                    (AS:orient-cw
                      (AS:clean-poly-pts partPts *VERT_MIN_DIST*)))
            (if (and cleanTablePts (>= (length cleanTablePts) 3)
                     (or giantMode (> (length cleanTablePts) 25)))
              (setq tablePageCount
                      (+ tablePageCount
                         (AS:ceil-positive
                           (/ (float (length cleanTablePts)) tableRowsPerSheet)))))
          )
          (if (and giantMode
                   (or (/= polyTotal *AS_GIANT_POLY_COUNT*)
                       (not (AS:giant-page-plans-match-p *AS_GIANT_PAGE_RECORDS* pageRecords))))
            (progn
              (setq failSplit T)
              (princ "\n[ERROR PLAN MODELO UNICO] La particion recalculada no coincide con la asignacion previa; no se crearan ni exportaran laminas.")))
          (princ (strcat "\n[PLAN LAMINAS] " code
                         " | intersecciones=" (itoa polyTotal)
                         " | paneles-mapa=" (itoa total)
                         " | hojas-tabla-previstas=" (itoa tablePageCount)
                         " | filas-por-hoja=" (itoa tableRowsPerSheet) "."))
          (cond
            (failSplit
              (princ (strcat "\n[ERROR DIVISION ESCALA] No se pudieron calcular todos los paneles de " code
                             ". No se modificaron las laminas."))
              nil)
            ((> tablePageCount 99)
              (princ (strcat "\n[ERROR PREVIO TABLAS] " code " requiere "
                             (itoa tablePageCount)
                             " hojas de coordenadas y el limite reservado es 99. No se borraron ni crearon layouts."))
              nil)
            ((or (= total 0) (> total 99))
              (princ (strcat "\n[ERROR LAMINAS] " code " tiene " (itoa polyTotal)
                             " interseccion(es) originales y requiere " (itoa total)
                             " lamina(s) cartograficas; el limite operativo es 99."))
              nil)
            (T
              (princ (strcat "\n[INTERSECCIONES] " code ": " (itoa polyTotal)
                             " polilinea(s) afectada(s). Este conteo no cambia por la subdivision de escala."))
              (princ "\n[NOTA DV_GIS] Las intersecciones siguen siendo las polilineas originales; DV_GIS no se usa como linea de corte.")
              (if (> polyTotal 0) (AS:draw-black-intersection-outlines code partPolys))
              (AS:delete-old-split-layouts code)
              (setq names (list code) page 2)
              (while (<= page total)
                (setq nm (AS:sheet-name code page))
                (setvar "CTAB" code)
                (command "_.LAYOUT" "_C" code nm)
                (if (AS:layout-exists-p nm)
                  (setq names (append names (list nm)))
                  (princ (strcat "\n[ERROR LAMINAS] No se pudo crear el layout " nm))
                )
                (setq page (1+ page))
              )
              (if (/= (length names) total)
                (progn
                  (princ (strcat "\n[ERROR LAMINAS] Layouts cartograficos creados="
                                 (itoa (length names)) " de " (itoa total)
                                 "; se cancela la configuracion sin repetirla."))
                  nil)
                (progn
                  (if giantMode
                    (princ
                      "\n[MODO GIGANTE MODELO UNICO] Se omiten las copias auxiliares KM20: no se ejecutara el recorrido/copiado COM que bloqueaba la creacion de laminas. La capa fuente C-ROAD-STAN-MAJR no se modifica; en los mapas gigantes no se generan duplicados KM20 ajustados. Vertices, distancias, mapas y tablas siguen su flujo normal."))
                  (setq keepBase (AS:build-keep-layers-map polyLay hatchLay vertLay)
                        keepBase (AS:without-layer keepBase *AS_LAST_HALO_LAYER*)
                        keepBase (AS:without-layer keepBase *AS_LAST_KM_LAYER*)
                        i 0 partIdx 1 allTablesOK T allIsolationOK T allZoomsOK T allSheets nil)
                  (while (< i total)
                    (setq pageRec (nth i pageRecords)
                          partPts (nth 0 pageRec)
                          center (nth 1 pageRec)
                          partW (nth 2 pageRec)
                          partH (nth 3 pageRec)
                          tileRect (nth 4 pageRec)
                          pageTarget (nth 5 pageRec)
                          tileScale (nth 6 pageRec)
                          polyIdx (nth 7 pageRec)
                          tileIdx (nth 8 pageRec)
                          tileCount (nth 9 pageRec)
                          nm (nth i names)
                          tabNm nil
                          tableSheetName nil)
                    (princ (strcat "\n[INICIO HOJA MAPA] " nm
                                   " | interseccion=" (itoa polyIdx) "/" (itoa polyTotal)
                                   " | panel=" (itoa tileIdx) "/" (itoa tileCount) "."))
                    (princ (strcat "\n[CENTRO REAL PANEL] " nm
                                   " | centro=" (AS:fmt-xy center)
                                   " | celda=" (if tileRect
                                      (strcat (rtos (nth 0 tileRect) 2 2) ","
                                              (rtos (nth 1 tileRect) 2 2) " a "
                                              (rtos (nth 2 tileRect) 2 2) ","
                                              (rtos (nth 3 tileRect) 2 2))
                                      "N/D") "."))
                    (if (= tileIdx 1)
                      (setq partTableNames nil partFirstTab nil
                            *AS_ANN_DONE_VERTICES* nil
                            *AS_ANN_DONE_EDGES* nil))
                    (setvar "CTAB" nm)
                    (command "_.PSPACE")
                    (setq vps2 (AS:find-vps nm)
                          main2 (nth 0 vps2)
                          ubic2 (nth 1 vps2)
                          vpTabla (nth 2 vps2))
                    (if giantMode
                      (progn
                        ;; Limpieza defensiva despues de clonar: ningun mapa puede
                        ;; heredar una tabla en Papel ni un viewport CUADROS activo.
                        (AS:clear-layer-on-layout tableLay nm)
                        (if (or (null vpTabla)
                                (and (not (AS:viewport-off-p vpTabla))
                                     (not (AS:pp-blank-table-viewport vpTabla))))
                          (progn
                            (setq allTablesOK nil)
                            (princ (strcat "\n[ERROR MAPA SIN CUADROS] " nm
                                           " | no se pudo apagar el viewport de tabla."))))
                        (if (> (AS:count-layout-table-entities nm tableLay) 0)
                          (progn
                            (setq allTablesOK nil)
                            (princ (strcat "\n[ERROR MAPA CON TABLA] " nm
                                           " | quedan entidades graficas en la capa de tabla.")))))
                    )
                    (if main2
                      (progn
                        ;; Un panel dividido se encuadra a su propia escala comercial
                        ;; (siempre <=1:1000); una geometria no dividida conserva su escala.
                        (setq edMain (entget main2)
                              vpW (cdr (assoc 40 edMain))
                              vpH (cdr (assoc 41 edMain))
                              partMetrics (AS:poly-metrics partPts)
                              partScale (if giantMode
                                          *AS_SPLIT_SCALE_LIMIT*
                                          (if tileScale
                                            tileScale
                                            (if (and (> vpW 0.0) (> vpH 0.0))
                                              (min *AS_SPLIT_SCALE_LIMIT*
                                                (AS:pick-scale partW partH vpW vpH))
                                              (min *AS_SPLIT_SCALE_LIMIT* scaleDenom))))
                              viewH (* vpH (/ partScale 1000.0)))
                        (AS:set-vp-view main2 (car center) (cadr center) viewH 'KEEP)
                        ;; Modo gigante: las anotaciones ya se calcularon una sola vez en Modelo.
                        ;; Aqui solo cambia el encuadre; no se redibujan textos, halos ni distancias.
                        (if giantMode
                          (progn
                            ;; En modo gigante las entidades ya existen en Modelo.
                            ;; Este bucle solo vincula las capas asignadas al panel actual.
                            (setq suffix (if (< partIdx 10) (strcat "0" (itoa partIdx)) (itoa partIdx))
                                  vLay (strcat "AUTO_SEC_" code "_VTX_" suffix)
                                  haloLay (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
                                  dLay (strcat "AUTO_SEC_" code "_DST_" suffix)
                                  kmLay (strcat "AUTO_SEC_" code "_KM20_" suffix)
                                  vertMm 1.90)
                          )
                          (progn
                            (setq partAnn (AS:draw-part-annotations code partIdx partPts partScale nm tileRect)
                                  vLay (nth 0 partAnn) dLay (nth 1 partAnn)
                                  vertMm (nth 2 partAnn) haloLay (nth 3 partAnn)
                                  kmInfo (AS:copy-km20-labels code nm main2 partScale vertMm)
                                  kmLay (car kmInfo)
                                  keep (AS:without-layer keepBase *AS_LAST_VERT_LAYER*)
                                  keep (AS:without-layer keep *AS_LAST_DIST_LAYER*)
                                  keep (append keep (list haloLay vLay dLay kmLay)))))
                        ;; La visibilidad de anotaciones se aplica en una pasada final,
                        ;; cuando existen las capas de TODOS los paneles. No congelar "*" aqui.
                        (if *GRILLA_ACTIVA* (AS:draw-grid nm main2 (car center) (cadr center)))
                        (if pageTarget
                          (AS:update-sector-red-mleader-at nm main2 (list partPts)
                            (list pageTarget) code)
                          (AS:update-sector-red-mleader nm main2 (list partPts) code))
                      )
                    )
                    (if ubic2
                      (progn
                        (setq uEd (entget ubic2)
                              uH (cdr (assoc 41 uEd))
                              uViewH (* uH (/ *ESCALA_UBIC* 1000.0)))
                        ;; El localizador conserva la vista general del sector.
                        (AS:set-vp-view ubic2 cx cy uViewH 'KEEP)
                        (AS:vp-freeze-layers ubic2
                          (append *CAPAS_UBIC_OCULTAS*
                            (list *AS_LAST_VERT_LAYER* *AS_LAST_HALO_LAYER* *AS_LAST_DIST_LAYER*
                                  *AS_LAST_TABLE_LAYER* *AS_LAST_GRID_LAYER*
                                  *AS_LAST_KM_LAYER* vLay haloLay dLay kmLay "C-ROAD-STAN-MAJR"
                                  *AS_LAST_VIV_BORDER_LAYER* *AS_LAST_VIV_HATCH_LAYER* *AS_LAST_COLIND_LAYER*
                                  *AS_LAST_OUTLINE_LAYER*)))
                        (AS:update-sector-ubic-mleader nm ubic2 (list partPts)
                          (cdr (assoc "SECTOR" rec)) code)
                      )
                    )
                    ;; TABLAS: una sola por interseccion, nunca una por panel.
                    (cond
                      ((and (= tileIdx 1) (<= (length partPts) 25) (not giantMode))
                        (setq tableOK (AS:rebuild-part-table code partScale partPts
                                          *AS_LAST_RECTBOX* tableLay nm))
                        (if (not tableOK) (setq allTablesOK nil))
                      )
                      ((and (= tileIdx 1) (or (> (length partPts) 25) giantMode))
                        (AS:clear-layer-on-layout tableLay nm)
                        (setq tablePages
                                (AS:ceil-positive
                                  (/ (float (length (AS:orient-cw
                                                   (AS:clean-poly-pts partPts *VERT_MIN_DIST*))))
                                     tableRowsPerSheet))
                              tablePage 1
                              partTableNames nil
                              partFirstTab nil)
                        (princ (strcat "\n[TABLA INDEPENDIENTE] Interseccion " (itoa polyIdx)
                                       " | vertices=" (itoa (length partPts))
                                       " | hojas extra=" (itoa tablePages)
                                       " | capacidad=" (itoa tableRowsPerSheet)
                                       " vertices/hoja."))
                        ;; Numeracion global sin colisiones entre intersecciones.
                        (setq tableBase (length tableNames))
                        (while (and (<= tablePage tablePages)
                                    (or (= tablePage 1) partFirstTab))
                          (setq tabNm (AS:table-sheet-name code (+ tableBase tablePage))
                                tabRes nil tabOK nil)
                          (princ (strcat "\n[TABLA PAGINA INICIO] interseccion=" (itoa polyIdx)
                                         " | pagina=" (itoa tablePage) "/" (itoa tablePages)
                                         " | layout=" tabNm
                                         " | fuente=" (if (= tablePage 1) nm partFirstTab) "."))
                          ;; Captura cualquier fallo local para imprimirlo y no dejar
                          ;; el resultado ambiguo como ERROR_CONFIGURANDO_LAMINAS.
                          (setq tabRes
                            (vl-catch-all-apply 'AS:create-table-continuation-page
                              (list code rec partScale partPts tableLay nm tabNm
                                    tablePage tableRowsPerSheet partFirstTab)))
                          (if (vl-catch-all-error-p tabRes)
                            (progn
                              (setq allTablesOK nil)
                              (princ (strcat "\n[ERROR TABLA PAGINA EXCEPCION] " tabNm
                                             " | " (vl-catch-all-error-message tabRes) ".")))
                            (progn
                              (setq tabOK tabRes)
                              (if (AS:layout-exists-p tabNm)
                                (progn
                                  (if (null partFirstTab) (setq partFirstTab tabNm))
                                  (setq partTableNames (append partTableNames (list tabNm))
                                        tableNames (append tableNames (list tabNm)))
                                  (if (not tabOK) (setq allTablesOK nil))
                                  (princ (strcat "\n[TABLA PAGINADA ESTADO] interseccion=" (itoa polyIdx)
                                                 " | hoja=" (itoa tablePage) "/" (itoa tablePages)
                                                 " | layout=" tabNm
                                                 " | resultado=" (if tabOK "OK" "FALLO") "."))
                                )
                                (progn
                                  (setq allTablesOK nil)
                                  (princ (strcat "\n[ERROR TABLA PAGINADA] El layout no existe tras la llamada: " tabNm ".")))
                            )
                          )
                          )
                          (princ (strcat "\n[TABLA PAGINA FIN] interseccion=" (itoa polyIdx)
                                         " | pagina=" (itoa tablePage) "/" (itoa tablePages)
                                         " | layout=" tabNm
                                         " | creado=" (if (AS:layout-exists-p tabNm) "SI" "NO")
                                         " | tabla=" (if tabOK "OK" "NO_VERIFICADA") "."))
                          (setq tablePage (1+ tablePage))
                        )
                        (if (/= (length partTableNames) tablePages)
                          (progn
                            (setq allTablesOK nil)
                            (princ (strcat "\n[ERROR TABLA PAGINADA INCOMPLETA] interseccion=" (itoa polyIdx)
                                           " | esperadas=" (itoa tablePages)
                                           " | creadas=" (itoa (length partTableNames))
                                           " | primera-fuente=" (if partFirstTab partFirstTab "NO_DISPONIBLE") "."))))
                      )
                      (T
                        ;; Paneles posteriores de la misma interseccion no duplican
                        ;; la tabla (ni una tabla corta ni la continuacion Txx).
                        (AS:clear-layer-on-layout tableLay nm)
                      )
                    )
                    (AS:update-loose-texts nm rec partScale)
                    (setq allSheets (append allSheets (list nm)))
                    ;; La hoja complementaria se inserta una sola vez, despues del
                    ;; ultimo panel de SU interseccion, nunca entre paneles.
                    (if (and (= tileIdx tileCount)
                             (or giantMode (> (length partPts) 25))
                             partTableNames)
                      (setq allSheets (append allSheets partTableNames))
                    )
                    (princ (strcat "\n[HOJA MAPA] " nm
                                   " | interseccion=" (itoa polyIdx) "/" (itoa polyTotal)
                                   " | panel=" (itoa tileIdx) "/" (itoa tileCount)
                                   " | vertices originales=" (itoa (length partPts))
                                   " | celda=" (rtos partW 2 2) " x " (rtos partH 2 2) " m"
                                   " | escala=1/" (AS:fmt-scale partScale)))
                    (setq i (1+ i)
                          partIdx (1+ partIdx))
                  )
                  ;; Auditoria final: los mapas no contienen tabla y cada Txx si.
                  (if giantMode
                    (if (not (AS:verify-giant-table-layouts names tableNames tableLay))
                      (setq allTablesOK nil)))
                  ;; La visibilidad por viewport se valida aparte de las tablas.
                  ;; Cada viewport ya ejecuta su propia via rapida y su fallback
                  ;; exacto. Repetir los 14 paneles completos no aporta reparacion
                  ;; adicional y en v80 duplico el tiempo del aislamiento.
                  (setq allIsolationOK
                    (AS:finalize-panel-layer-isolation code polyLay hatchLay vertLay names))
                  (if (not allIsolationOK)
                    (princ "\n[AVISO AISLAMIENTO] Uno o mas paneles no superaron la verificacion tras el fallback local; no se repetira la pasada completa."))
                  ;; Validacion exacta por panel: cada hoja debe contener su reparto
                  ;; esperado de vertices, halos (8 por vertice) y lados.
                  (setq allAnnotationsOK
                    (AS:verify-sector-panel-annotations code polyLay total)
                        allZoomsOK (if giantMode
                                   (AS:verify-giant-panel-viewports code names)
                                   T))
                  ;; Si falla una primera pasada, AUTO_TODO regenera las anotaciones
                  ;; de todos los paneles existentes una sola vez y vuelve a verificar.
                  (if (and (not allAnnotationsOK) (not giantMode))
                    (progn
                      (princ "\n[REINTENTO ANOTACIONES] La validacion por panel fallo; se regeneraran una vez antes de exportar.")
                      (setq annRetry
                        (vl-catch-all-apply 'AS:regenerate-sector-panel-annotations (list code)))
                      (if (vl-catch-all-error-p annRetry)
                        (princ (strcat "\n[ERROR REINTENTO ANOTACIONES] "
                                       (vl-catch-all-error-message annRetry) ".")))
                      (setq allAnnotationsOK
                        (AS:verify-sector-panel-annotations code polyLay total)
                            allIsolationOK
                        (AS:finalize-panel-layer-isolation code polyLay hatchLay vertLay names))))
                  (if (and giantMode (not allAnnotationsOK))
                    (princ "\n[ERROR MODELO UNICO] No se repetira el dibujo por panel: se bloquea la exportacion para conservar la generacion unica."))
                  (setvar "CTAB" code)
                  (command "_.PSPACE")
                  (if giantMode
                    (command "_.REGEN")
                    (command "_.REGENALL"))
                  (if (or (not allTablesOK) (not allAnnotationsOK) (not allIsolationOK) (not allZoomsOK))
                    (progn
                      (if (not allTablesOK)
                        (princ (strcat "\n[ERROR TABLAS] No se verificaron todas las tablas unicas de las "
                                       (itoa polyTotal) " interseccion(es) de " code
                                       " | continuaciones creadas=" (itoa (length tableNames))
                                       " | laminas de mapa=" (itoa (length allSheets)) ".")))
                      (if (not allIsolationOK)
                        (princ (strcat "\n[ERROR AISLAMIENTO VP] No se pudo verificar la visibilidad exclusiva de anotaciones en todos los viewports de " code ".")))
                      (if (not allZoomsOK)
                        (princ (strcat "\n[ERROR ESCALAS VP] Uno o mas viewports gigantes no estan en 1:1000. No se exportara " code ".")))
                      (if (not allAnnotationsOK)
                        (if giantMode
                          (princ (strcat "\n[ERROR ANOTACIONES] La generacion unica de Modelo no supero el conteo por panel de " code
                                         ". No se redibujaran etiquetas ni se exportara."))
                          (princ (strcat "\n[ERROR ANOTACIONES] Paneles cartograficos de " code
                                         " incompletos tras un reintento. AUTO_TODO no exportara estos layouts."))))
                      (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
                      nil
                    )
                    (progn
                      (princ (strcat "\n[OK LAMINAS] " code ": " (itoa polyTotal)
                                     " interseccion(es) originales -> " (itoa total)
                                     " lamina(s) cartograficas + " (itoa (length tableNames))
                                     (if giantMode " hoja(s) de coordenadas independientes."
                                       " continuacion(es) de tabla (regla normal de 25 vertices).")))
                      (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
                      allSheets
                    )
                  )
                )
              )
            )
          )
        )
        (progn
          (princ (strcat "\n[ERROR LAMINAS] No se encontro vpMain o polilineas afectadas en " code "."))
          nil
        )
      )
    )
    nil
  )
)

;; Capas visibles en vpMain: DV_GIS, L53, extras, VERTICES, ANGULOS, polilinea verde, hatch
(defun AS:draw-afect2-3d-copies (code regionBox / ss i n en ed flags bb srcLay srcEd aci tc lw lt
                                      newLay src copyObj copied failed oldTab layObj layRec)
  ;; Copia entidades POLYLINE 3D de AFECTACIONES2 a una capa limpia por sector.
  ;; Se conserva el objeto 3D y su color: no se muestran los HATCH del layer fuente.
  (vl-load-com)
  (setq oldTab (getvar "CTAB")
        srcLay "AFECTACIONES2"
        newLay (strcat "AUTO_SEC_" code "_AFECT2_3D")
        *AS_LAST_AFECT3D_LAYER* newLay
        copied 0 failed 0 eligible 0)
  (setvar "CTAB" "Model")
  (setq srcEd (tblsearch "LAYER" srcLay)
        aci (if (and srcEd (assoc 62 srcEd)) (abs (cdr (assoc 62 srcEd))) 3)
        tc (if (and srcEd (assoc 420 srcEd)) (cdr (assoc 420 srcEd)) nil)
        lw (if (and srcEd (assoc 370 srcEd)) (cdr (assoc 370 srcEd)) 25)
        lt (if (and srcEd (assoc 6 srcEd)) (cdr (assoc 6 srcEd)) "Continuous"))
  (AS:ensure-layer-ex newLay aci tc 1)
  (setq layObj (tblobjname "LAYER" newLay))
  (if layObj
    (progn
      (setq layRec (entget layObj)
            layRec (AS:set-dxf layRec 370 lw)
            layRec (AS:set-dxf layRec 6 lt))
      (entmod layRec)))
  (AS:clear-layer newLay)
  (setq ss (if srcEd
             (ssget "_X" (list '(0 . "POLYLINE") (cons 8 srcLay) '(410 . "Model")))
             nil))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              flags (if (assoc 70 ed) (cdr (assoc 70 ed)) 0)
              bb (AS:ent-bbox en))
        ;; Bit 8 = 3D Polyline. Se excluyen polilineas 2D y cualquier HATCH.
        (if (and (/= 0 (logand flags 8)) bb (AS:bbox-intersects-p bb regionBox))
          (progn
            (setq src (vlax-ename->vla-object en)
                  copyObj (vl-catch-all-apply 'vla-Copy (list src)))
            (if (not (vl-catch-all-error-p copyObj))
              (progn
                (vl-catch-all-apply 'vlax-put-property (list copyObj 'Layer newLay))
                (setq copied (1+ copied))
              )
              (setq failed (1+ failed))
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (if (> copied 0)
    (princ (strcat "\n[AFECTACIONES2] Copias 3D: " (itoa copied)
                   " en " newLay "; HATCH originales excluidos de los viewports."))
    (princ "\n[AVISO AFECTACIONES2] No se hallaron POLYLINE 3D dentro de la extension del sector.")
  )
  (if (> failed 0) (princ (strcat "\n[AFECTACIONES2] Copias fallidas: " (itoa failed) ".")))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (list copied failed newLay)
)

(defun AS:build-keep-layers-ubic (/ out lay)
  ;; El viewport de localizacion muestra cartografia, predios y vias, sin anotaciones.
  (setq out (append *CAPAS_UBIC_VISIBLES*))
  out
)

(defun AS:build-keep-layers-map (polyLay hatchLay vertLay / lst lay)
  (setq lst (append *CAPAS_FIJAS_VP* *CAPAS_EXTRA_VP* *CAPAS_FULLPP_MAPA*
                    (list "PREDIOS AFECTADOS" "PREDIOS_AFECTADOS" "Predios_Afectados")))
  ;; AFECTACIONES2 se excluye: puede contener HATCH ademas de polilineas 3D.
  ;; Las polilineas 3D se copian a una capa limpia y con el mismo color de origen.
  (if (and *AS_LAST_AFECT3D_LAYER* (/= *AS_LAST_AFECT3D_LAYER* ""))
    (setq lst (append lst (list *AS_LAST_AFECT3D_LAYER*))))
  (if (and *AS_LAST_OUTLINE_LAYER* (/= *AS_LAST_OUTLINE_LAYER* ""))
    (setq lst (append lst (list *AS_LAST_OUTLINE_LAYER*))))
  (if (and polyLay (/= polyLay "")) (setq lst (append lst (list polyLay))))
  (if (and *MOSTRAR_HATCH* hatchLay (/= hatchLay "")) (setq lst (append lst (list hatchLay))))
  (if (and *MOSTRAR_VERT* vertLay (/= vertLay "")) (setq lst (append lst (list vertLay))))
  (foreach lay (list *AS_LAST_VERT_LAYER* *AS_LAST_HALO_LAYER* *AS_LAST_DIST_LAYER* *AS_LAST_GRID_LAYER*
                   *AS_LAST_KM_LAYER*
                   *AS_LAST_VIV_BORDER_LAYER* *AS_LAST_VIV_HATCH_LAYER* *AS_LAST_COLIND_LAYER*)
    (if (and lay (/= lay "")) (setq lst (append lst (list lay))))
  )
  lst
)


;; v70: AISLAMIENTO CONSERVADOR DE ANOTACIONES POR VIEWPORT.
;; Restablece las sobreescrituras del viewport a la visibilidad global y
;; congela solamente las capas de rotulos generadas por FULLPP/paneles.
;; No utiliza VPLAYER Freeze "*" + lista blanca, que puede ocultar cartografia
;; necesaria y dejar visibles capas futuras si el conjunto se construye mal.
(defun AS:panel-annotation-layer-list (code / out i sx lay)
  (setq out
    (list (strcat "AUTO_SEC_" code "_VERT")
          (strcat "AUTO_SEC_" code "_VERT_HALO")
          (strcat "AUTO_SEC_" code "_ANOT_VERT")
          (strcat "AUTO_SEC_" code "_ANOT_VERT_HALO")
          (strcat "AUTO_SEC_" code "_ANOT_DIST")
          (strcat "AUTO_SEC_" code "_ANOT_DIST_HALO"))
        i 1)
  (while (<= i 99)
    (setq sx (if (< i 10) (strcat "0" (itoa i)) (itoa i)))
    (foreach lay
      (list (strcat "AUTO_SEC_" code "_VTX_" sx)
            (strcat "AUTO_SEC_" code "_VTX_HALO_" sx)
            (strcat "AUTO_SEC_" code "_DST_" sx)
            (strcat "AUTO_SEC_" code "_KM20_" sx))
      (if (and (tblsearch "LAYER" lay) (not (member lay out)))
        (setq out (append out (list lay))))
    )
    (setq i (1+ i))
  )
  (vl-remove-if-not '(lambda (x) (and x (/= x "") (tblsearch "LAYER" x))) out)
)

(defun AS:layer-name-batches (layers maxLen / out cur item test)
  (setq out nil cur "")
  (foreach item layers
    (setq test (if (= cur "") item (strcat cur "," item)))
    (if (and (/= cur "") (> (strlen test) maxLen))
      (progn
        (setq out (append out (list cur))
              cur item))
      (setq cur test))
  )
  (if (/= cur "") (setq out (append out (list cur))))
  out
)

(defun AS:vplayer-current (mode layerNames /)
  ;; El llamador debe haber activado el layout correcto y entrado en su viewport.
  ;; Se usa la palabra completa _Current para no depender de abreviaturas/localizacion.
  (if (and layerNames (/= layerNames ""))
    (progn
      (command "_.VPLAYER" mode layerNames "_Current" "")
      (while (> (getvar "CMDACTIVE") 0) (command ""))))
  T
)
(defun AS:vp-frozen-layer-names (vpEnt / ed pair layRef layEn layEd out nm typ)
  ;; En VIEWPORT, algunos AutoCAD devuelven el grupo DXF 331 como ENAME
  ;; (referencia directa a LAYER) y otros wrappers lo exponen como handle STR.
  ;; Aceptar ambos formatos evita pasar un ENAME a HANDENT (stringp).
  (setq ed (if vpEnt (entget vpEnt) nil) out nil)
  (foreach pair ed
    (if (= (car pair) 331)
      (progn
        (setq layRef (cdr pair)
              typ (type layRef)
              layEn (cond
                      ((= typ 'ENAME) layRef)
                      ((= typ 'STR) (handent layRef))
                      (T nil))
              layEd (if (and layEn (entget layEn)) (entget layEn) nil)
              nm (if (and layEd (equal (cdr (assoc 0 layEd)) "LAYER")
                          (assoc 2 layEd))
                   (cdr (assoc 2 layEd)) nil))
        (if (and (= (type nm) 'STR)
                 (not (member (strcase nm) (mapcar 'strcase out))))
          (setq out (append out (list nm)))))))
  out
)

(defun AS:panel-layer-freeze-check (vpEnt code suffix / frozen allAnn own missing ownBad lay)
  (setq frozen (mapcar 'strcase (AS:vp-frozen-layer-names vpEnt))
        allAnn (mapcar 'strcase (AS:panel-annotation-layer-list code))
        own (mapcar 'strcase
              (list (strcat "AUTO_SEC_" code "_VTX_" suffix)
                    (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
                    (strcat "AUTO_SEC_" code "_DST_" suffix)
                    (strcat "AUTO_SEC_" code "_KM20_" suffix)))
        missing nil ownBad nil)
  (foreach lay allAnn
    (if (and (not (member lay own)) (not (member lay frozen)))
      (setq missing (cons lay missing))))
  (foreach lay own
    (if (and (tblsearch "LAYER" lay) (member lay frozen))
      (setq ownBad (cons lay ownBad))))
  (list (length frozen) (reverse missing) (reverse ownBad))
)

(defun AS:set-vp-panel-annotation-visibility (vpEnt code suffix polyLay /
                                               ed vpId status locked oldLay allAnn
                                               ownLayers batches batch ok check
                                               patternCandidates patternList patternFound
                                               legacyLayers pat lay res fallbackOK)
  ;; IMPORTANTE: este procedimiento se ejecuta solo despues de que el llamador
  ;; active CTAB = layoutName. CVPORT es relativo al layout activo; nunca se debe
  ;; aplicar VPLAYER a un viewport de otro layout que solo comparte el mismo ID.
  (command "_.PSPACE")
  (setq vpId (AS:ensure-vp-on vpEnt)
        ed (if vpEnt (entget vpEnt) nil)
        status (if (and ed (assoc 90 ed)) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384))
        oldLay (getvar "CLAYER")
        allAnn (AS:panel-annotation-layer-list code)
        ownLayers (list (strcat "AUTO_SEC_" code "_VTX_" suffix)
                        (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
                        (strcat "AUTO_SEC_" code "_DST_" suffix)
                        (strcat "AUTO_SEC_" code "_KM20_" suffix))
        ownLayers (vl-remove-if-not '(lambda (x) (tblsearch "LAYER" x)) ownLayers)
        legacyLayers
          (list (strcat "AUTO_SEC_" code "_VERT")
                (strcat "AUTO_SEC_" code "_VERT_HALO")
                (strcat "AUTO_SEC_" code "_ANOT_VERT")
                (strcat "AUTO_SEC_" code "_ANOT_VERT_HALO")
                (strcat "AUTO_SEC_" code "_ANOT_DIST")
                (strcat "AUTO_SEC_" code "_ANOT_DIST_HALO"))
        legacyLayers (vl-remove-if-not '(lambda (x) (tblsearch "LAYER" x)) legacyLayers)
        patternCandidates
          (list (strcat "AUTO_SEC_" code "_VTX_*")
                (strcat "AUTO_SEC_" code "_DST_*")
                (strcat "AUTO_SEC_" code "_KM20_*"))
        patternList nil ok nil fallbackOK nil)
  (if (and vpId (> vpId 1) ed)
    (progn
      ;; Capa segura: ninguna de las capas que se van a congelar debe ser actual.
      (if (and polyLay (tblsearch "LAYER" polyLay))
        (setvar "CLAYER" polyLay)
        (if (tblsearch "LAYER" "DV_GIS") (setvar "CLAYER" "DV_GIS")))
      ;; Desbloquear temporalmente el viewport para permitir el cambio de espacio.
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)

      ;; VIA RAPIDA: tres patrones cubren SOLO las familias de anotaciones de
      ;; este sector. No se resetean todas las capas (eso borraba overrides ajenos)
      ;; ni se recorren decenas de nombres en cada panel.
      (setq fallbackOK T)
      ;; Las seis capas heredadas se envian por nombre exacto; no se incluye
      ;; ANOT_TABLA ni ninguna otra capa de papel/modelo ajena al rotulado.
      (foreach batch (AS:layer-name-batches legacyLayers 180)
        (setq res (vl-catch-all-apply 'AS:vplayer-current
                     (list "_Freeze" batch)))
        (if (vl-catch-all-error-p res) (setq fallbackOK nil)))
      (foreach pat patternCandidates
        (setq patternFound nil)
        (foreach lay allAnn
          (if (wcmatch (strcase lay) (strcase pat))
            (setq patternFound T)))
        (if patternFound
          (setq patternList (append patternList (list pat))))
      )
      ;; Lotes max. 180 caracteres para evitar limites de la linea de comando.
      (if fallbackOK
        (foreach batch (AS:layer-name-batches patternList 180)
          (setq res (vl-catch-all-apply 'AS:vplayer-current
                       (list "_Freeze" batch)))
          (if (vl-catch-all-error-p res) (setq fallbackOK nil))))
      ;; Descongelar unicamente las capas de este panel. Las de los otros paneles
      ;; permanecen congeladas gracias a los patrones anteriores.
      (if fallbackOK
        (foreach batch (AS:layer-name-batches ownLayers 180)
          (setq res (vl-catch-all-apply 'AS:vplayer-current
                       (list "_Thaw" batch)))
          (if (vl-catch-all-error-p res) (setq fallbackOK nil)))
      )

      (command "_.PSPACE")
      (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
      (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
      (setq check (AS:panel-layer-freeze-check vpEnt code suffix)
            ok (and check (= (length (cadr check)) 0)
                    (= (length (caddr check)) 0)))

      ;; RESCATE DETERMINISTA: si la expresion wildcard no cubrio todos los
      ;; nombres (versiones/localizaciones o capas atipicas), repetir con la
      ;; lista exacta en lotes cortos. No vuelve a hacer RESET *.
      (if (not ok)
        (progn
          (princ (strcat "\n[AISLAMIENTO FALLBACK EXACTO] " code
                         " | panel=" suffix " | aplicando nombres de capa explicitos."))
          (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
          (command "_.MSPACE")
          (setvar "CVPORT" vpId)
          (setq batches (AS:layer-name-batches allAnn 180))
          (foreach batch batches
            (setq res (vl-catch-all-apply 'AS:vplayer-current
                         (list "_Freeze" batch))))
          (foreach batch (AS:layer-name-batches ownLayers 180)
            (setq res (vl-catch-all-apply 'AS:vplayer-current
                         (list "_Thaw" batch))))
          (command "_.PSPACE")
          (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
          (setq check (AS:panel-layer-freeze-check vpEnt code suffix)
                ok (and check (= (length (cadr check)) 0)
                        (= (length (caddr check)) 0)))
        )
      )
      (if ok
        (princ (strcat "\n[AISLAMIENTO VP VERIFICADO] " code " | panel=" suffix
                       " | capas de anotacion congeladas=" (itoa (car check))
                       " | anotaciones propias descongeladas=SI."))
        (princ (strcat "\n[ERROR AISLAMIENTO VP] " code " | panel=" suffix
                       " | capas ajenas no congeladas="
                       (if check (itoa (length (cadr check))) "N/D")
                       " | capas propias congeladas="
                       (if check (itoa (length (caddr check))) "N/D") ".")))
    )
    (princ (strcat "\n[ERROR AISLAMIENTO VP] No hay viewport valido para panel " suffix "."))
  )
  ok
)
(defun AS:annotation-layer-text-stats (lay / ss i n ed h hmin hmax)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 8 lay) '(410 . "Model")))
        n 0 hmin nil hmax nil)
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq ed (entget (ssname ss i))
              h (if (assoc 40 ed) (cdr (assoc 40 ed)) nil))
        (if (numberp h)
          (progn
            (setq n (1+ n)
                  hmin (if hmin (min hmin h) h)
                  hmax (if hmax (max hmax h) h)))
        )
        (setq i (1+ i))
      )
    )
  )
  (list n hmin hmax)
)

(defun AS:count-model-text-layer (lay / ss)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 8 lay) '(410 . "Model"))))
  (if ss (sslength ss) 0)
)

(defun AS:count-model-entity-layer (lay entType / ss)
  (setq ss (ssget "_X" (list (cons 0 entType) (cons 8 lay) '(410 . "Model"))))
  (if ss (sslength ss) 0)
)

(defun AS:verify-sector-panel-annotations (code polyLay mapCount /
                                           ss ssAnn i annI en pts npts expectedV expectedD
                                           pageNo sx vLay hLay dLay actualV actualH actualD actualC
                                           baseVps baseMain baseEd baseW baseH tiles tileRec
                                           tileIdx idx rect seenV seenD prev next mid
                                           expPanelV expPanelD actPanelV actPanelH actPanelD actPanelC nm ok
                                           annEd annLay annType annTextCounts annCircleCounts annItem annKey)
  ;; La geometria se recalcula como antes, pero los objetos generados se
  ;; contabilizan con una sola seleccion filtrada por sector. La version anterior
  ;; ejecutaba cuatro SSGET _X completos por panel (56 barridos para 14 paneles).
  (setq expectedV 0 expectedD 0 actualV 0 actualH 0 actualD 0 actualC 0
        pageNo 1 ok T
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model")))
        ssAnn (ssget "_X"
                 (list '(0 . "TEXT,MTEXT,CIRCLE")
                       (cons 8 (strcat "AUTO_SEC_" code "_*"))
                       '(410 . "Model")))
        annTextCounts nil annCircleCounts nil
        baseVps (AS:find-vps code)
        baseMain (nth 0 baseVps))
  ;; Conteo de entidades existentes por capa, diferenciando textos y circulos.
  (if ssAnn
    (progn
      (setq annI 0)
      (while (< annI (sslength ssAnn))
        (setq annEd (entget (ssname ssAnn annI))
              annLay (if (assoc 8 annEd) (strcase (cdr (assoc 8 annEd))) "")
              annType (if (assoc 0 annEd) (strcase (cdr (assoc 0 annEd))) ""))
        (cond
          ((or (= annType "TEXT") (= annType "MTEXT"))
            (setq annItem (assoc annLay annTextCounts))
            (if annItem
              (setq annTextCounts
                (subst (cons annLay (1+ (cdr annItem))) annItem annTextCounts))
              (setq annTextCounts (cons (cons annLay 1) annTextCounts))))
          ((= annType "CIRCLE")
            (setq annItem (assoc annLay annCircleCounts))
            (if annItem
              (setq annCircleCounts
                (subst (cons annLay (1+ (cdr annItem))) annItem annCircleCounts))
              (setq annCircleCounts (cons (cons annLay 1) annCircleCounts))))
        )
        (setq annI (1+ annI))
      )
    )
  )
  (if (not (and ss baseMain))
    (progn
      (princ (strcat "\n[ERROR VERIFICACION ANOTACIONES] No se encontro geometria o viewport base para " code "."))
      nil)
    (progn
      (setq baseEd (entget baseMain)
            baseW (if baseEd (cdr (assoc 40 baseEd)) nil)
            baseH (if baseEd (cdr (assoc 41 baseEd)) nil))
      (if (not (and (numberp baseW) (numberp baseH) (> baseW 0.0) (> baseH 0.0)))
        (setq ok nil)
        (progn
          (setq i 0)
          (while (< i (sslength ss))
            (setq en (ssname ss i)
                  pts (AS:poly-pts en))
            (if *AS_GIANT_MODEL_ONCE*
              (setq pts (AS:orient-cw (AS:clean-poly-pts pts *VERT_MIN_DIST*))))
            (if (and pts (>= (length pts) 3))
              (progn
                (setq npts (length pts)
                      expectedV (+ expectedV npts)
                      expectedD (+ expectedD npts)
                      tiles (AS:build-view-pages pts baseW baseH)
                      tileIdx 0 seenV nil seenD nil)
                (if (null tiles)
                  (setq ok nil)
                  (progn
                    (foreach tileRec tiles
                      (setq tileIdx (1+ tileIdx)
                            rect (nth 4 tileRec)
                            expPanelV 0 expPanelD 0
                            idx 0)
                      (while (< idx npts)
                        (if (and (AS:point-in-owned-tile-p (nth idx pts) rect nil)
                                 (not (member idx seenV)))
                          (setq expPanelV (1+ expPanelV)
                                seenV (cons idx seenV)))
                        (setq prev (nth idx pts)
                              next (nth (if (= idx (1- npts)) 0 (1+ idx)) pts)
                              mid (list (* 0.5 (+ (car prev) (car next)))
                                        (* 0.5 (+ (cadr prev) (cadr next)))))
                        (if (and (AS:point-in-owned-tile-p mid rect nil)
                                 (not (member idx seenD)))
                          (setq expPanelD (1+ expPanelD)
                                seenD (cons idx seenD)))
                        (setq idx (1+ idx))
                      )
                      (setq sx (if (< pageNo 10) (strcat "0" (itoa pageNo)) (itoa pageNo))
                            nm (AS:sheet-name code pageNo)
                            vLay (strcat "AUTO_SEC_" code "_VTX_" sx)
                            hLay (strcat "AUTO_SEC_" code "_VTX_HALO_" sx)
                            dLay (strcat "AUTO_SEC_" code "_DST_" sx)
                            annItem (assoc (strcase vLay) annTextCounts)
                            actPanelV (if annItem (cdr annItem) 0)
                            annItem (assoc (strcase hLay) annTextCounts)
                            actPanelH (if annItem (cdr annItem) 0)
                            annItem (assoc (strcase dLay) annTextCounts)
                            actPanelD (if annItem (cdr annItem) 0)
                            annItem (assoc (strcase vLay) annCircleCounts)
                            actPanelC (if annItem (cdr annItem) 0)
                            actualV (+ actualV actPanelV)
                            actualH (+ actualH actPanelH)
                            actualD (+ actualD actPanelD)
                            actualC (+ actualC actPanelC))
                      (if (or (/= actPanelV expPanelV)
                              (/= actPanelH (* 8 expPanelV))
                              (/= actPanelD expPanelD)
                              (/= actPanelC expPanelV))
                        (progn
                          (setq ok nil)
                          (princ (strcat "\n[ERROR ANOTACION PANEL] " nm
                                         " | vertices=" (itoa actPanelV) "/" (itoa expPanelV)
                                         " | halos=" (itoa actPanelH) "/" (itoa (* 8 expPanelV))
                                         " | lados=" (itoa actPanelD) "/" (itoa expPanelD)
                                         " | circulos=" (itoa actPanelC) "/" (itoa expPanelV) ".")))
                        (princ (strcat "\n[OK ANOTACION PANEL] " nm
                                       " | vertices=" (itoa actPanelV)
                                       " | lados=" (itoa actPanelD)
                                       " | circulos=" (itoa actPanelC) ".")))
                      (setq pageNo (1+ pageNo))
                    )
                    (if (or (/= (length tiles) tileIdx)
                            (/= (length seenV) npts)
                            (/= (length seenD) npts))
                      (progn
                        (setq ok nil)
                        (princ (strcat "\n[ERROR REPARTO ANOTACIONES] Interseccion "
                                       (itoa i) " | paneles=" (itoa (length tiles))
                                       " | vertices asignados=" (itoa (length seenV)) "/" (itoa npts)
                                       " | lados asignados=" (itoa (length seenD)) "/" (itoa npts) ".")))
                  )
                )
              )
            )
            )
            (setq i (1+ i))
          )
          (if (/= (1- pageNo) mapCount)
            (progn
              (setq ok nil)
              (princ (strcat "\n[ERROR VERIFICACION ANOTACIONES] Paneles recalculados="
                             (itoa (1- pageNo)) " | layouts recibidos=" (itoa mapCount) ".")))
          )
          (if (or (/= actualV expectedV)
                  (/= actualH (* 8 expectedV))
                  (/= actualD expectedD)
                  (/= actualC expectedV))
            (setq ok nil)
          )
        )
      )
      (princ (strcat "\n[VERIFICACION ANOTACIONES GLOBAL] vertices=" (itoa actualV) "/" (itoa expectedV)
                     " | halos=" (itoa actualH) "/" (itoa (* 8 expectedV))
                     " | lados=" (itoa actualD) "/" (itoa expectedD)
                     " | circulos=" (itoa actualC) "/" (itoa expectedV)
                     " | paneles=" (itoa (1- pageNo)) "/" (itoa mapCount)
                     " | resultado=" (if ok "COMPLETO" "INCOMPLETO") "."))
      ok
    )
  )
)

(defun AS:regenerate-sector-panel-annotations (code / *error* oldErr oldTab oldCmd oldOsm oldLay
                                                  polyLay ss baseVps baseMain baseEd baseW baseH
                                                  i n en pts tiles tileRec tileNo tileNoMax polyNo pageNo
                                                  jobs job maps mapCount nm vps vpMain vpEd vpW vpH
                                                  center partW partH tileRect tileScale partScale viewH
                                                  partAnn vertMm kmInfo drawRes kmRes ok fail
                                                  expectedV finalIso verifyOk)
  (setq oldErr *error* oldTab (getvar "CTAB")
        oldCmd (getvar "CMDECHO") oldOsm (getvar "OSMODE") oldLay (getvar "CLAYER"))
  (defun *error* (msg)
    (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    (if (tblsearch "LAYER" oldLay) (setvar "CLAYER" oldLay))
    (setvar "CMDECHO" oldCmd) (setvar "OSMODE" oldOsm)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\n[ERROR REGENERAR ANOTACIONES] " msg)))
    (princ))
  (setq polyLay (strcat "AUTO_SEC_" code "_POLY")
        baseVps (AS:find-vps code)
        baseMain (nth 0 baseVps)
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model")))
        maps (AS:map-layouts-for-sector code)
        jobs nil pageNo 1 polyNo 0 expectedV 0 ok 0 fail 0)
  (if (and baseMain ss (> (sslength ss) 0))
    (progn
      (setq baseEd (entget baseMain)
            baseW (cdr (assoc 40 baseEd))
            baseH (cdr (assoc 41 baseEd))
            i 0 n (sslength ss))
      ;; Construir primero el plan completo. Si no coincide con los layouts
      ;; existentes, no borrar ni volver a dibujar ninguna anotacion.
      (while (< i n)
        (setq en (ssname ss i) pts (AS:poly-pts en)
              polyNo (1+ polyNo))
        (if (and pts (>= (length pts) 3))
          (progn
            (setq expectedV (+ expectedV (length pts))
                  tiles (AS:build-view-pages pts baseW baseH)
                  tileNo 0)
            (foreach tileRec tiles
              (setq tileNo (1+ tileNo)
                    jobs (append jobs
                      (list (list pts tileRec pageNo polyNo tileNo (length tiles))))
                    pageNo (1+ pageNo))))
        (setq i (1+ i))))
      (setq mapCount (length maps))
      (if (or (= (length jobs) 0) (/= (length jobs) mapCount))
        (princ (strcat "\n[REGENERAR ANOTACIONES CANCELADO] paneles recalculados="
                       (itoa (length jobs)) " | layouts existentes=" (itoa mapCount)
                       ". No se modifico ninguna capa."))
        (progn
          (setvar "CMDECHO" 0) (setvar "OSMODE" 0)
          (princ (strcat "\n[REGENERAR ANOTACIONES] Sector=" code
                         " | intersecciones=" (itoa polyNo)
                         " | vertices esperados=" (itoa expectedV)
                         " | paneles=" (itoa mapCount) "."))
          (foreach job jobs
            (setq pts (nth 0 job) tileRec (nth 1 job)
                  pageNo (nth 2 job) polyNo (nth 3 job)
                  tileNo (nth 4 job) tileNoMax (nth 5 job)
                  nm (AS:sheet-name code pageNo)
                  center (nth 1 tileRec)
                  partW (nth 2 tileRec) partH (nth 3 tileRec)
                  tileRect (nth 4 tileRec) tileScale (nth 6 tileRec)
                  vps (AS:find-vps nm) vpMain (nth 0 vps)
                  vpEd (if vpMain (entget vpMain) nil)
                  vpW (if vpEd (cdr (assoc 40 vpEd)) nil)
                  vpH (if vpEd (cdr (assoc 41 vpEd)) nil)
                  partScale (if tileScale tileScale
                              (if (and vpW vpH (> vpW 0.0) (> vpH 0.0))
                                (min *AS_SPLIT_SCALE_LIMIT* (AS:pick-scale partW partH vpW vpH))
                                (min *AS_SPLIT_SCALE_LIMIT* (AS:pick-scale partW partH baseW baseH))))
                  viewH (if (and vpH partScale) (* vpH (/ partScale 1000.0)) nil))
            (if (and vpMain center viewH (> viewH 0.0))
              (progn
                (if (= tileNo 1)
                  (setq *AS_ANN_DONE_VERTICES* nil *AS_ANN_DONE_EDGES* nil))
                (setvar "CTAB" nm)
                (command "_.PSPACE")
                (AS:set-vp-view vpMain (car center) (cadr center) viewH 'KEEP)
                (setq drawRes
                  (vl-catch-all-apply 'AS:draw-part-annotations
                    (list code pageNo pts partScale nm tileRect)))
                (if (vl-catch-all-error-p drawRes)
                  (progn
                    (setq fail (1+ fail))
                    (princ (strcat "\n[ERROR ANOTACIONES PANEL] " nm " | "
                                   (vl-catch-all-error-message drawRes) ".")))
                  (progn
                    (setq vertMm (nth 2 drawRes)
                          kmRes (vl-catch-all-apply 'AS:copy-km20-labels
                                  (list code nm vpMain partScale vertMm)))
                    (if (vl-catch-all-error-p kmRes)
                      (princ (strcat "\n[AVISO KM20 REGENERACION] " nm " | "
                                     (vl-catch-all-error-message kmRes) "."))
                      (setq ok (1+ ok)))))
              )
              (progn
                (setq fail (1+ fail))
                (princ (strcat "\n[ERROR ANOTACIONES PANEL] " nm
                               " | viewport o escala no disponible."))))
          )
          (setq finalIso
            (AS:finalize-panel-layer-isolation code polyLay
              (strcat "AUTO_SEC_" code "_HATCH")
              (strcat "AUTO_SEC_" code "_VERT") maps))
          (setq verifyOk (AS:verify-sector-panel-annotations code polyLay mapCount))
          (setvar "CTAB" code)
          (command "_.PSPACE")
          (command "_.REGENALL")
          (if (and (= fail 0) (= ok mapCount) finalIso verifyOk)
            (princ (strcat "\n[REGENERACION ANOTACIONES COMPLETA] Paneles="
                           (itoa ok) "/" (itoa mapCount)
                           " | vertices=" (itoa expectedV)
                           " | legacy FULLPP congelado por viewport="
                           (if finalIso "SI" "NO") "."))
            (princ (strcat "\n[REGENERACION ANOTACIONES INCOMPLETA] Paneles procesados="
                           (itoa ok) "/" (itoa mapCount)
                           " | fallos=" (itoa fail)
                           " | aislamiento=" (if finalIso "OK" "FALLO")
                           " | verificacion=" (if verifyOk "OK" "FALLO") ". No exportes aun.")))
        )
      )
    )
    (princ (strcat "\n[REGENERAR ANOTACIONES CANCELADO] No se encontro geometria de " code
                   " o viewport base.")))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (if (tblsearch "LAYER" oldLay) (setvar "CLAYER" oldLay))
  (setvar "CMDECHO" oldCmd) (setvar "OSMODE" oldOsm)
  (setq *error* oldErr)
  (princ)
)

(defun AS:sector-needs-multipanel-p (code / polyLay vps vpMain ed vpW vpH ss i pts tiles found res)
  ;; Detecta modo gigante antes de permitir la regeneracion manual por paneles.
  ;; Si no se puede clasificar con certeza, bloquea la regeneracion manual.
  (setq polyLay (strcat "AUTO_SEC_" code "_POLY")
        vps (AS:find-vps code)
        vpMain (nth 0 vps)
        ed (if vpMain (entget vpMain) nil)
        vpW (if ed (cdr (assoc 40 ed)) nil)
        vpH (if ed (cdr (assoc 41 ed)) nil)
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model")))
        found nil)
  (if (not (and ss (numberp vpW) (numberp vpH) (> vpW 0.0) (> vpH 0.0)))
    (setq found T)
    (progn
      (setq i 0)
      (while (and (< i (sslength ss)) (not found))
        (setq pts (AS:orient-cw
                    (AS:clean-poly-pts (AS:poly-pts (ssname ss i)) *VERT_MIN_DIST*))
              res (vl-catch-all-apply 'AS:build-view-pages (list pts vpW vpH)))
        (if (or (vl-catch-all-error-p res) (null res) (> (length res) 1))
          (setq found T))
        (setq i (1+ i)))
    )
  )
  found
)

(defun c:REGENERAR_ANOTACIONES_PANELES (/ code)
  (setq code (getstring T (strcat "\nCodigo del sector a reparar <"
                  (if (and *AS_LAST_CODE* (/= *AS_LAST_CODE* "")) *AS_LAST_CODE* "LI-119-VIR_VIR-247") ">: ")))
  (if (= code "") (setq code (if *AS_LAST_CODE* *AS_LAST_CODE* "LI-119-VIR_VIR-247")))
  (setq code (strcase code))
  (if (AS:sector-needs-multipanel-p code)
    (princ "\n[REGENERACION BLOQUEADA] Este sector necesita varios paneles. No se ejecutara la antigua regeneracion panel por panel; vuelve a ejecutar AUTO_TODO sobre una copia del DWG.")
    (AS:regenerate-sector-panel-annotations code))
  (princ)
)

(defun c:DIAG_ANOTACIONES_PANEL (/ code i sx lay stats nm vps vpMain check checkErr)
  (setq code (getstring T (strcat "\nCodigo del sector a diagnosticar <"
                  (if (and *AS_LAST_CODE* (/= *AS_LAST_CODE* "")) *AS_LAST_CODE* "LI-119-VIR_VIR-247") ">: ")))
  (if (= code "") (setq code (if *AS_LAST_CODE* *AS_LAST_CODE* "LI-119-VIR_VIR-247")))
  (setq code (strcase code))
  (princ (strcat "\n[DIAG ANOTACIONES] Sector=" code " | alturas en unidades de Modelo."))
  (foreach lay (list (strcat "AUTO_SEC_" code "_VERT")
                     (strcat "AUTO_SEC_" code "_VERT_HALO")
                     (strcat "AUTO_SEC_" code "_ANOT_VERT")
                     (strcat "AUTO_SEC_" code "_ANOT_VERT_HALO")
                     (strcat "AUTO_SEC_" code "_ANOT_DIST")
                     (strcat "AUTO_SEC_" code "_ANOT_DIST_HALO"))
    (setq stats (AS:annotation-layer-text-stats lay))
    (princ (strcat "\n[DIAG CAPA ANOTACION LEGACY] " lay
                   " | textos=" (itoa (car stats))
                   " | altura min=" (if (cadr stats) (rtos (cadr stats) 2 4) "N/D")
                   " | altura max=" (if (caddr stats) (rtos (caddr stats) 2 4) "N/D")))
  )
  (setq i 1)
  (while (<= i 14)
    (setq sx (if (< i 10) (strcat "0" (itoa i)) (itoa i))
          nm (if (= i 1) code (strcat code "_" sx))
          vps (AS:find-vps nm)
          vpMain (nth 0 vps)
          check nil checkErr nil)
    (foreach lay (list (strcat "AUTO_SEC_" code "_VTX_" sx)
                       (strcat "AUTO_SEC_" code "_VTX_HALO_" sx)
                       (strcat "AUTO_SEC_" code "_DST_" sx)
                       (strcat "AUTO_SEC_" code "_KM20_" sx))
      (setq stats (AS:annotation-layer-text-stats lay))
      (princ (strcat "\n[DIAG CAPA ANOTACION PANEL] " lay
                     " | textos=" (itoa (car stats))
                     " | altura min=" (if (cadr stats) (rtos (cadr stats) 2 4) "N/D")
                     " | altura max=" (if (caddr stats) (rtos (caddr stats) 2 4) "N/D")))
    )
    (if vpMain
      (progn
        (setq check (vl-catch-all-apply 'AS:panel-layer-freeze-check (list vpMain code sx)))
        (if (vl-catch-all-error-p check)
          (setq checkErr (vl-catch-all-error-message check) check nil)))
    )
    (princ (strcat "\n[DIAG AISLAMIENTO VP] " nm
                   " | vpMain=" (if vpMain "SI" "NO")
                   " | capas congeladas=" (if check (itoa (car check)) "N/D")
                   " | capas ajenas no congeladas="
                   (if check (itoa (length (cadr check))) "N/D")
                   " | propias congeladas="
                   (if check (itoa (length (caddr check))) "N/D")
                   (if checkErr (strcat " | error lectura=" checkErr) "")))
    (setq i (1+ i))
  )
  (princ "\n[DIAG ANOTACIONES FIN] Sin modificaciones.")
  (princ)
)

;; v71: pasada final una vez creadas todas las anotaciones.
(defun AS:finalize-panel-layer-isolation (code polyLay hatchLay vertLay mapNames /
                                           oldTab oldLay nm suffix tabRes vps vpMain res ok fail)
  ;; Corregido v81: CTAB se cambia a cada layout ANTES de resolver CVPORT/VPLAYER.
  ;; Los IDs CVPORT se repiten entre layouts; no basta con pasar el ENAME de otro
  ;; layout y cambiar CVPORT sin activar primero su pestaña.
  (setq oldTab (getvar "CTAB")
        oldLay (getvar "CLAYER")
        ok 0 fail 0)
  (princ (strcat "\n[AISLAMIENTO FINAL V81] Activando el layout correcto para cada viewport. Paneles="
                 (itoa (length mapNames)) "."))
  (command "_.PSPACE")
  (foreach nm mapNames
    (command "_.PSPACE")
    (setq suffix (if (= (strcase nm) (strcase code)) "01"
                   (substr nm (max 1 (- (strlen nm) 1)) 2))
          tabRes (vl-catch-all-apply 'setvar (list "CTAB" nm))
          res nil vps nil vpMain nil)
    (if (not (vl-catch-all-error-p tabRes))
      (progn
        (command "_.PSPACE")
        (setq vps (AS:find-vps nm)
              vpMain (nth 0 vps))
        (if vpMain
          (setq res (vl-catch-all-apply 'AS:set-vp-panel-annotation-visibility
                       (list vpMain code suffix polyLay)))
        )
      )
    )
    (if (and vpMain res (not (vl-catch-all-error-p res)))
      (if res
        (progn
          (setq ok (1+ ok))
          (princ (strcat "\n[AISLAMIENTO PANEL APLICADO] " nm
                         " | CTAB verificado | sufijo=" suffix ".")))
        (progn
          (setq fail (1+ fail))
          (princ (strcat "\n[ERROR AISLAMIENTO PANEL] " nm
                         " | verificacion de capas no superada.")))
      )
      (progn
        (setq fail (1+ fail))
        (princ (strcat "\n[ERROR AISLAMIENTO PANEL] " nm " | "
                       (cond
                         ((vl-catch-all-error-p tabRes) (vl-catch-all-error-message tabRes))
                         ((vl-catch-all-error-p res) (vl-catch-all-error-message res))
                         (T "no se encontro vpMain o no se pudo activar el layout")) ".")))
    )
    (setq i (1+ i))
  )
  (command "_.PSPACE")
  ;; Restaurar la pestaña y capa que estaban activas antes de la auditoria.
  (if (and oldTab (AS:layout-exists-p oldTab))
    (setvar "CTAB" oldTab)
    (if (AS:layout-exists-p code) (setvar "CTAB" code)))
  (command "_.PSPACE")
  (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
  (princ (strcat "\n[AISLAMIENTO FINAL RESUMEN] Aplicados=" (itoa ok)
                 "/" (itoa (length mapNames)) " | fallidos=" (itoa fail) "."))
  (and (= fail 0) (= ok (length mapNames)))
)
(defun AS:build-keep-layers-table (rectLay /)
  (if (and *AS_LAST_TABLE_LAYER* (/= *AS_LAST_TABLE_LAYER* ""))
    (list *AS_LAST_TABLE_LAYER*)
    nil
  )
)

(defun AS:print-fullpp-guide (code sc hasVpTabla)
  (princ "\n  --------------------------------------------------------------")
  (princ (strcat "\n  [FULLPP PROPIO] Sector " code " | Escala: 1/" (AS:fmt-scale sc)))
  (princ "\n    Ejecuta FULLPP_AUTO para volver a generar las anotaciones del sector.")
  (princ "\n    Se dibujan circulos magenta y solo numeros en los vertices, iniciando al sur.")
  (princ "\n    Las distancias se escriben como texto; no se dibujan angulos ni arcos en el plano.")
  (princ "\n    El cuadro UTM incluye angulos interiores; no se dibujan en el plano.")
  (if hasVpTabla
    (princ "\n    [OK] Viewport CUADROS detectado; se ajusta y apaga despues de generar la tabla.")
    (princ "\n    [AVISO] No hay viewport de tabla; revisa la plantilla antes de procesar.")
  )
  (princ "\n  --------------------------------------------------------------")
)

;; Aplica sector al layout: polilinea 2D verde + hatch gris + cuadro guia + VPs + VPLAYER + membrete
;; =====================================================================
;; MULTILEADER ROJA: flechas al centro de cada HATCH SOLID del sector
;; La plantilla se clona por layout; solo se modifica la copia de ese layout.
;; =====================================================================

(defun AS:polygon-area-centroid (pts / prev curr cross area2 cxNum cyNum cx cy c)
  (if (and pts (>= (length pts) 3))
    (progn
      (setq prev (last pts) area2 0.0 cxNum 0.0 cyNum 0.0)
      (foreach curr pts
        (setq cross (- (* (car prev) (cadr curr))
                       (* (car curr) (cadr prev)))
              area2 (+ area2 cross)
              cxNum (+ cxNum (* (+ (car prev) (car curr)) cross))
              cyNum (+ cyNum (* (+ (cadr prev) (cadr curr)) cross))
              prev curr)
      )
      (if (> (abs area2) 1e-10)
        (progn
          ;; Centroide geometrico de area: divisor 3*area2.
          (setq cx (/ cxNum (* 3.0 area2))
                cy (/ cyNum (* 3.0 area2))
                c (list cx cy))
          ;; En poligonos concavos el centroide puede caer fuera del relleno.
          (if (AS:pt-in-poly cx cy pts)
            c
            (AS:interior-pt pts)
          )
        )
        (AS:interior-pt pts)
      )
    )
    nil
  )
)

(defun AS:ml-model-point-to-paper (pt vpEnt layoutName / oldTab vpId dcs pps result)
  ;; Convierte WCS->DCS->PSDCS usando el viewport principal actualmente activo.
  ;; La transformacion incluye escala, centro y giro del viewport.
  (setq oldTab (getvar "CTAB") result nil)
  (vl-catch-all-apply 'setvar (list "CTAB" layoutName))
  (command "_.PSPACE")
  (setq vpId (AS:ensure-vp-on vpEnt))
  (if (and vpId (> vpId 1))
    (progn
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (setq dcs (trans (list (car pt) (cadr pt) 0.0) 0 2)
            pps (trans dcs 2 3)
            result (list (car pps) (cadr pps) 0.0))
      (command "_.PSPACE")
    )
  )
  (if (and oldTab (/= (strcase oldTab) (strcase (getvar "CTAB"))))
    (setvar "CTAB" oldTab)
  )
  result
)

(defun AS:ml-variant-list (v / raw)
  (setq raw v)
  (if (= (type raw) 'VARIANT)
    (setq raw (vlax-variant-value raw))
  )
  (if (= (type raw) 'SAFEARRAY)
    (vlax-safearray->list raw)
    (if (listp raw) raw nil)
  )
)

(defun AS:ml-double-array (vals / sa)
  (if (and vals (> (length vals) 0))
    (progn
      (setq sa (vlax-make-safearray vlax-vbDouble (cons 0 (1- (length vals)))))
      (vlax-safearray-fill sa vals)
      sa
    )
    nil
  )
)

(defun AS:ml-line-indexes (obj / leaderCount k res out)
  ;; GetLeaderLineIndexes requiere el indice del cluster (LeaderCount).
  (setq res (vl-catch-all-apply 'vlax-get-property (list obj 'LeaderCount)))
  (if (or (vl-catch-all-error-p res) (not (numberp res)))
    nil
    (progn
      (setq leaderCount res k 0 out nil)
      (while (< k leaderCount)
        (setq res (vl-catch-all-apply 'vlax-invoke-method
                     (list obj 'GetLeaderLineIndexes k)))
        (if (not (vl-catch-all-error-p res))
          (setq out (append out (AS:ml-variant-list res)))
        )
        (setq k (1+ k))
      )
      (AS:sort-nums out)
    )
  )
)

(defun AS:ml-line-vertices (obj lineIdx / res)
  (setq res (vl-catch-all-apply 'vlax-invoke-method
               (list obj 'GetLeaderLineVertices lineIdx)))
  (if (vl-catch-all-error-p res)
    nil
    (AS:ml-variant-list res)
  )
)

(defun AS:ml-set-line-tip (obj lineIdx target / verts vals arr res)
  ;; Conserva todos los vertices, dogleg y punto de conexion; solo mueve la punta.
  (setq verts (AS:ml-line-vertices obj lineIdx))
  (if (and verts (>= (length verts) 6))
    (progn
      (setq vals (append target (cdddr verts))
            arr (AS:ml-double-array vals)
            res (vl-catch-all-apply 'vlax-invoke-method
                   (list obj 'SetLeaderLineVertices lineIdx arr)))
      (not (vl-catch-all-error-p res))
    )
    nil
  )
)

(defun AS:ml-add-line-to-target (obj leaderIdx target baseVerts / vals arr res)
  (if (and baseVerts (>= (length baseVerts) 6))
    (progn
      (setq vals (append target (cdddr baseVerts))
            arr (AS:ml-double-array vals)
            res (vl-catch-all-apply 'vlax-invoke-method
                   (list obj 'AddLeaderLine leaderIdx arr)))
      (not (vl-catch-all-error-p res))
    )
    nil
  )
)

(defun AS:ml-fit-lines-to-targets (obj targets / indexes targetCount firstIdx baseVerts leaderIdx
                                      res idx ok addTarget remaining prevCount refreshed)
  ;; Mantiene una sola Multileader/anotacion y adapta su numero de ramas a los rellenos.
  (setq indexes (AS:ml-line-indexes obj)
        targetCount (length targets)
        ok T)
  (if (or (null indexes) (= targetCount 0))
    nil
    (progn
      (setq firstIdx (car indexes)
            baseVerts (AS:ml-line-vertices obj firstIdx)
            res (vl-catch-all-apply 'vlax-invoke-method
                   (list obj 'GetLeaderIndex firstIdx)))
      (if (or (vl-catch-all-error-p res) (null baseVerts) (< (length baseVerts) 6))
        nil
        (progn
          (setq leaderIdx res)
          ;; Quitar ramas sobrantes (de atras hacia adelante), sin tocar la anotacion.
          (while (and ok (> (length indexes) targetCount))
            (setq prevCount (length indexes)
                  idx (car (last indexes))
                  res (vl-catch-all-apply 'vlax-invoke-method
                         (list obj 'RemoveLeaderLine idx)))
            (if (vl-catch-all-error-p res)
              (setq ok nil indexes nil)
              (progn
                (setq refreshed (AS:ml-line-indexes obj))
                (if (< (length refreshed) prevCount)
                  (setq indexes refreshed)
                  (setq ok nil indexes nil)
                )
              )
            )
          )
          (if (and ok indexes)
            (progn
              ;; Anadir una rama por cada relleno faltante a la misma anotacion.
              (while (and ok indexes (< (length indexes) targetCount))
                (setq prevCount (length indexes)
                      addTarget (nth prevCount targets))
                (if (AS:ml-add-line-to-target obj leaderIdx addTarget baseVerts)
                  (progn
                    (setq refreshed (AS:ml-line-indexes obj))
                    (if (> (length refreshed) prevCount)
                      (setq indexes refreshed)
                      (setq ok nil indexes nil)
                    )
                  )
                  (setq ok nil indexes nil)
                )
              )
              ;; Poner cada punta sobre su propio relleno.
              (if (and ok indexes (= (length indexes) targetCount))
                (progn
                  (setq remaining targets)
                  (foreach idx indexes
                    (if remaining
                      (progn
                        (if (not (AS:ml-set-line-tip obj idx (car remaining)))
                          (setq ok nil)
                        )
                        (setq remaining (cdr remaining))
                      )
                    )
                  )
                  (if ok
                    (vl-catch-all-apply 'vlax-invoke-method (list obj 'Update))
                  )
                )
                (setq ok nil)
              )
              (if ok targetCount nil)
            )
            nil
          )
        )
      )
    )
  )
)

(defun AS:ml-paper-points-valid-p (pts / ok p)
  (setq ok T)
  (foreach p pts
    (if (or (null p) (not (numberp (car p))) (not (numberp (cadr p))))
      (setq ok nil)
    )
  )
  ok
)

(defun AS:ml-red-p (ed / c tc lay layEd layC)
  (setq c (if (assoc 62 ed) (cdr (assoc 62 ed)) nil)
        tc (if (assoc 420 ed) (cdr (assoc 420 ed)) nil)
        lay (if (assoc 8 ed) (cdr (assoc 8 ed)) "0")
        layEd (tblsearch "LAYER" lay)
        layC (if (and layEd (assoc 62 layEd)) (cdr (assoc 62 layEd)) nil))
  (or (= c 1)
      (= tc 16711680)
      (and (or (null c) (= c 256)) (= layC 1))
  )
)

(defun AS:ml-get-text (obj / res)
  (setq res (vl-catch-all-apply 'vlax-get-property (list obj 'TextString)))
  (if (or (vl-catch-all-error-p res) (not (= (type res) 'STR))) nil res)
)

(defun AS:ml-text-has-area-p (txt)
  ;; Etiquetas gestionadas por el automatismo: principal o localizacion.
  (and (= (type txt) 'STR)
       (or (vl-string-search "AFECTADA" (strcase txt))
           (vl-string-search "CODIGO" (strcase txt))
           (vl-string-search "SECTOR" (strcase txt))))
)

(defun AS:ml-block-area-ids (obj / nameRes app docRes blocksRes defRes blockDef
                                   item objName oid val ids)
  ;; Para MLeader con contenido de bloque, recuperar los ObjectID de los atributos
  ;; cuyo valor actual contiene "AFECTADA".
  (vl-load-com)
  (setq ids nil
        nameRes (vl-catch-all-apply 'vlax-get-property (list obj 'ContentBlockName)))
  (if (and (not (vl-catch-all-error-p nameRes)) (= (type nameRes) 'STR) (/= nameRes ""))
    (progn
      (setq app (vlax-get-acad-object)
            docRes (vl-catch-all-apply 'vlax-get-property (list app 'ActiveDocument)))
      (if (not (vl-catch-all-error-p docRes))
        (progn
          (setq blocksRes (vl-catch-all-apply 'vlax-get-property (list docRes 'Blocks)))
          (if (not (vl-catch-all-error-p blocksRes))
            (progn
              (setq defRes (vl-catch-all-apply 'vla-Item (list blocksRes nameRes)))
              (if (not (vl-catch-all-error-p defRes))
                (progn
                  (setq blockDef defRes)
                  (vlax-for item blockDef
                    (setq objName (vl-catch-all-apply 'vlax-get-property (list item 'ObjectName)))
                    (if (and (not (vl-catch-all-error-p objName))
                             (= (strcase objName) "ACDBATTRIBUTEDEFINITION"))
                      (progn
                        (setq oid (vl-catch-all-apply 'vlax-get-property (list item 'ObjectID)))
                        (if (not (vl-catch-all-error-p oid))
                          (progn
                            (setq val (vl-catch-all-apply 'vlax-invoke-method
                                         (list obj 'GetBlockAttributeValue oid)))
                            (if (and (not (vl-catch-all-error-p val))
                                     (AS:ml-text-has-area-p val))
                              (setq ids (append ids (list oid)))
                            )
                          )
                        )
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )
    )
  )
  ids
)

(defun AS:ml-entity-has-area-text-p (en / objRes obj txt ed item found)
  ;; Leer ActiveX, DXF MText y atributos de bloque para identificar la etiqueta.
  (setq found nil
        objRes (vl-catch-all-apply 'vlax-ename->vla-object (list en)))
  (if (not (vl-catch-all-error-p objRes))
    (progn
      (setq obj objRes txt (AS:ml-get-text obj))
      (if (AS:ml-text-has-area-p txt) (setq found T))
      (if (not found)
        (if (AS:ml-block-area-ids obj) (setq found T))
      )
    )
  )
  (if (not found)
    (progn
      (setq ed (entget en))
      (foreach item ed
        (if (and (member (car item) '(300 302 304))
                 (AS:ml-text-has-area-p (cdr item)))
          (setq found T)
        )
      )
    )
  )
  found
)

(defun AS:ml-dxf-has-content-p (en desired / ed item ok)
  ;; MULTILEADER almacena el texto visible en el contexto MText (304) y
  ;; tambien conserva el texto por defecto (300); revisar ambos grupos.
  (setq ed (entget en) ok nil)
  (foreach item ed
    (if (and (member (car item) '(300 302 304))
             (= (type (cdr item)) 'STR)
             (vl-string-search (strcase desired) (strcase (cdr item))))
      (setq ok T)
    )
  )
  ok
)

(defun AS:ml-dxf-set-content (en desired / ed newEd changed pair modRes)
  ;; Respaldo cuando TextString de ActiveX devuelve exito pero no persiste
  ;; el contenido en el contexto MText de la entidad.
  (setq ed (entget en) changed 0 newEd nil)
  (foreach pair ed
    (if (and (= (type (cdr pair)) 'STR)
             (or (member (car pair) '(300 304))
                 (and (= (car pair) 302)
                      (or (AS:ml-text-has-area-p (cdr pair))
                          (vl-string-search "CODIGO" (strcase (cdr pair)))
                          (vl-string-search "SECTOR" (strcase (cdr pair)))))))
      (progn
        (setq newEd (cons (cons (car pair) desired) newEd)
              changed (1+ changed))
      )
      (setq newEd (cons pair newEd))
    )
  )
  (setq newEd (reverse newEd))
  (setq modRes
    (if (> changed 0)
      (vl-catch-all-apply 'entmod (list newEd))
      nil
    )
  )
  (if (and modRes (not (vl-catch-all-error-p modRes)))
    (progn
      (entupd en)
      (AS:ml-dxf-has-content-p en desired)
    )
    nil
  )
)

(defun AS:ml-set-block-area-text (obj desired / ids id putRes getRes ok)
  ;; Soporte para Multileader cuyo contenido sea un bloque con atributo.
  ;; Autodesk requiere el ObjectID de la definicion de atributo para SetBlockAttributeValue.
  (setq ids (AS:ml-block-area-ids obj) ok nil)
  (foreach id ids
    (setq putRes (vl-catch-all-apply 'vlax-invoke-method
                  (list obj 'SetBlockAttributeValue id desired)))
    (if (not (vl-catch-all-error-p putRes))
      (progn
        (setq getRes (vl-catch-all-apply 'vlax-invoke-method
                      (list obj 'GetBlockAttributeValue id)))
        (if (and (not (vl-catch-all-error-p getRes))
                 (AS:ml-text-has-area-p getRes)
                 (vl-string-search (strcase desired) (strcase getRes)))
          (setq ok T)
        )
      )
    )
  )
  (vl-catch-all-apply 'vlax-invoke-method (list obj 'Update))
  ok
)

(defun AS:ml-set-block-text (obj desired / ids id putRes getRes ok)
  ;; Contenido de bloque de una Multileader: escribir y verificar el atributo.
  (setq ids (AS:ml-block-area-ids obj) ok nil)
  (foreach id ids
    (setq putRes (vl-catch-all-apply 'vlax-invoke-method
                  (list obj 'SetBlockAttributeValue id desired)))
    (if (not (vl-catch-all-error-p putRes))
      (progn
        (setq getRes (vl-catch-all-apply 'vlax-invoke-method
                      (list obj 'GetBlockAttributeValue id)))
        (if (and (not (vl-catch-all-error-p getRes))
                 (vl-string-search (strcase desired) (strcase getRes)))
          (setq ok T)
        )
      )
    )
  )
  (vl-catch-all-apply 'vlax-invoke-method (list obj 'Update))
  ok
)

(defun AS:ml-set-text-value (obj en desired / putRes updRes getRes ok)
  ;; Setter comun para texto MText o contenido de bloque de la Multileader.
  (vl-load-com)
  (setq ok (AS:ml-set-block-text obj desired))
  (if (not ok)
    (progn
      (setq putRes (vl-catch-all-apply 'vlax-put-property (list obj 'TextString desired)))
      (if (not (vl-catch-all-error-p putRes))
        (progn
          (setq updRes (vl-catch-all-apply 'vlax-invoke-method (list obj 'Update)))
          (if (not (vl-catch-all-error-p updRes))
            (progn
              (entupd en)
              (setq getRes (AS:ml-get-text obj))
              (if (and getRes (vl-string-search (strcase desired) (strcase getRes)))
                (setq ok T)
              )
            )
          )
        )
      )
    )
  )
  (if (not ok)
    (if (AS:ml-dxf-set-content en desired) (setq ok T))
  )
  (if (not ok)
    (progn
      (setq getRes (AS:ml-get-text obj))
      (if (and getRes (vl-string-search (strcase desired) (strcase getRes)))
        (setq ok T)
      )
      (if (and (not ok) (AS:ml-dxf-has-content-p en desired)) (setq ok T))
    )
  )
  ok
)

(defun AS:ml-set-sector-text (obj en code / desired)
  ;; Plano principal: dos lineas, con la identificacion de la interseccion.
  (setq desired (strcat "AREA AFECTADA:\\P" code))
  (AS:ml-set-text-value obj en desired)
)

(defun AS:ml-set-ubic-text (obj en code sectorName / desired)
  ;; Dentro de la Multileader queda unicamente el codigo.
  (setq desired (strcat "CODIGO: " code))
  (AS:ml-set-text-value obj en desired)
)

(defun AS:clear-sector-name-labels (layoutName / ss i en ed lay)
  ;; Elimina el texto y la mascara de TODAS las etiquetas de nombre heredadas al clonar layouts.
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT,SOLID") (cons 410 layoutName))))
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq en (ssname ss i) ed (entget en) lay (strcase (cdr (assoc 8 ed))))
        (if (and lay (wcmatch lay "AUTO_SEC_*_NOMBRE")) (entdel en))
        (setq i (1+ i))))
  )
  T
)

(defun AS:draw-sector-name-label (layoutName mlEnt sectorName / lay obj loc res bb mn mx
                                   p x y h w pad x1 y1 x2 y2 solid txt oldTab)
  ;; Nombre independiente, sin la palabra SECTOR y sin rama de Multileader.
  ;; Se ancla debajo del texto del leader y se protege con una mascara blanca vectorial.
  (if (and layoutName mlEnt (= (type sectorName) 'STR) (/= (AS:trim sectorName) ""))
    (progn
      (setq lay (strcat "AUTO_SEC_" layoutName "_NOMBRE")
            oldTab (getvar "CTAB")
            h 1.80
            w (* h (max 4.0 (* 0.72 (strlen sectorName))))
            pad 0.65)
      (AS:ensure-layer-ex lay 7 nil 1)
      (AS:clear-sector-name-labels layoutName)
      (AS:clear-layer-on-layout lay layoutName)
      (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list mlEnt))
            loc nil)
      (if (not (vl-catch-all-error-p obj))
        (progn
          (setq res (vl-catch-all-apply 'vlax-get-property (list obj 'TextLocation)))
          (if (not (vl-catch-all-error-p res))
            (setq loc (AS:ml-variant-list res))
          )
        )
      )
      (if (and loc (>= (length loc) 2))
        (setq x (car loc) y (- (cadr loc) (* 1.30 h)))
        (progn
          (setq bb (AS:ml-bbox-ps mlEnt))
          (if bb
            (progn
              (setq mn (car bb) mx (cadr bb)
                    x (car mn) y (- (cadr mn) (* 1.30 h)))
            )
          )
        )
      )
      (if (and x y)
        (progn
          (setq x1 (- x pad) y1 (- y (* 0.25 h) pad)
                x2 (+ x w pad) y2 (+ y h pad))
          (setvar "CTAB" layoutName)
          (command "_.PSPACE")
          ;; Crear primero el texto y medir sus extensiones reales. La mascara
          ;; se ajusta al ancho completo (incluidos glifos anchos), no a una
          ;; estimacion basada en la cantidad de caracteres.
          (setq txt
            (entmakex
              (list '(0 . "TEXT") '(100 . "AcDbEntity") '(67 . 1)
                    (cons 410 layoutName) (cons 8 lay) '(62 . 7) '(370 . 13)
                    '(100 . "AcDbText") (cons 10 (list x y 0.0))
                    (cons 40 h) (cons 1 sectorName) '(50 . 0.0)
                    '(72 . 0) '(73 . 0))))
          (if txt
            (progn
              (entupd txt)
              (setq bb (AS:ml-bbox-ps txt))
              (if (and bb (car bb) (cadr bb))
                (setq x1 (- (car (car bb)) pad)
                      y1 (- (cadr (car bb)) pad)
                      x2 (+ (car (cadr bb)) pad)
                      y2 (+ (cadr (cadr bb)) pad)))
            )
          )
          (setq solid
            (entmakex
              (list '(0 . "SOLID") '(100 . "AcDbEntity") '(67 . 1)
                    (cons 410 layoutName) (cons 8 lay)
                    '(62 . 7) '(420 . 16777215) '(370 . 0)
                    '(100 . "AcDbTrace")
                    (cons 10 (list x1 y1 0.0))
                    (cons 11 (list x2 y1 0.0))
                    (cons 12 (list x1 y2 0.0))
                    (cons 13 (list x2 y2 0.0))))
          )
          (if solid (command "_.DRAWORDER" solid "" "_B"))
          (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
          (if (and solid txt) T nil)
        )
        (progn
          (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
          nil
        )
      )
    )
    nil
  )
)

(defun AS:ml-bbox-ps (en / obj mn mx res mnL mxL)
  ;; Extensiones reales de una Multileader de Espacio Papel.
  ;; GetBoundingBox devuelve coordenadas WCS del espacio propietario (aqui Papel).
  (vl-load-com)
  (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list en))
        mn nil mx nil)
  (if (not (vl-catch-all-error-p obj))
    (progn
      (setq res (vl-catch-all-apply 'vla-GetBoundingBox (list obj 'mn 'mx)))
      (if (not (vl-catch-all-error-p res))
        (progn
          (setq mnL (AS:ml-variant-list mn)
                mxL (AS:ml-variant-list mx))
          (if (and mnL mxL (>= (length mnL) 2) (>= (length mxL) 2))
            (list mnL mxL)
            nil
          )
        )
        nil
      )
    )
    nil
  )
)

(defun AS:ml-rect-overlap-p (a b)
  (and a b (< (nth 0 a) (nth 2 b)) (> (nth 2 a) (nth 0 b))
       (< (nth 1 a) (nth 3 b)) (> (nth 3 a) (nth 1 b)))
)

(defun AS:ml-point-in-rect-p (p r)
  (and p r (>= (car p) (nth 0 r)) (<= (car p) (nth 2 r))
       (>= (cadr p) (nth 1 r)) (<= (cadr p) (nth 3 r)))
)

(defun AS:ml-cross2 (a b c)
  (- (* (- (car b) (car a)) (- (cadr c) (cadr a)))
     (* (- (cadr b) (cadr a)) (- (car c) (car a))))
)

(defun AS:ml-on-segment-p (a b p eps)
  (and (<= (abs (AS:ml-cross2 a b p)) eps)
       (>= (car p) (- (min (car a) (car b)) eps))
       (<= (car p) (+ (max (car a) (car b)) eps))
       (>= (cadr p) (- (min (cadr a) (cadr b)) eps))
       (<= (cadr p) (+ (max (cadr a) (cadr b)) eps)))
)

(defun AS:ml-segments-hit-p (a b c d / o1 o2 o3 o4 eps)
  ;; Interseccion real, incluyendo contactos y segmentos colineales solapados.
  (setq o1 (AS:ml-cross2 a b c) o2 (AS:ml-cross2 a b d)
        o3 (AS:ml-cross2 c d a) o4 (AS:ml-cross2 c d b)
        eps 1e-8)
  (or
    (and (< (* o1 o2) 0.0) (< (* o3 o4) 0.0))
    (AS:ml-on-segment-p a b c eps)
    (AS:ml-on-segment-p a b d eps)
    (AS:ml-on-segment-p c d a eps)
    (AS:ml-on-segment-p c d b eps))
)

(defun AS:ml-poly-rect-hit-p (pts r / hit p q i n corners)
  (setq hit nil n (length pts)
        corners (list (list (nth 0 r) (nth 1 r))
                      (list (nth 2 r) (nth 1 r))
                      (list (nth 2 r) (nth 3 r))
                      (list (nth 0 r) (nth 3 r))))
  (foreach p corners
    (if (and (not hit) (AS:pt-in-poly (car p) (cadr p) pts)) (setq hit T)))
  (foreach p pts
    (if (and (not hit) (AS:ml-point-in-rect-p p r)) (setq hit T)))
  (if (and (not hit) (> n 1))
    (progn
      (setq i 0)
      (while (and (< i n) (not hit))
        (setq p (nth i pts) q (nth (if (= i (1- n)) 0 (1+ i)) pts))
        (if (or (AS:ml-segments-hit-p p q (nth 0 corners) (nth 1 corners))
                (AS:ml-segments-hit-p p q (nth 1 corners) (nth 2 corners))
                (AS:ml-segments-hit-p p q (nth 2 corners) (nth 3 corners))
                (AS:ml-segments-hit-p p q (nth 3 corners) (nth 0 corners)))
          (setq hit T))
        (setq i (1+ i)))))
  hit
)

(defun AS:ml-text-anchor-from-lines (obj / indexes idx verts n px py count lastPt)
  ;; El primer triplete de cada rama es la punta de flecha; el ultimo
  ;; es el punto de conexion del texto. Se promedian ramas si las hubiera.
  (setq indexes (AS:ml-line-indexes obj) px 0.0 py 0.0 count 0)
  (foreach idx indexes
    (setq verts (AS:ml-line-vertices obj idx)
          n (if verts (length verts) 0))
    (if (>= n 6)
      (progn
        (setq lastPt (list (nth (- n 3) verts)
                           (nth (- n 2) verts)
                           (nth (- n 1) verts)))
        (setq px (+ px (car lastPt))
              py (+ py (cadr lastPt))
              count (1+ count))))
  )
  (if (> count 0) (list (/ px count) (/ py count) 0.0) nil)
)

(defun AS:ml-text-box (en obj content / loc indexes idx verts n prev lastPt dx dy
                         bb wr hr width height lineCount pos rest maxLen ln
                         x1 x2 y1 y2 pad estimateW estimateH)
  ;; Estima solo la caja del MText, no la trayectoria completa de las flechas.
  ;; Combina TextWidth/TextHeight de ActiveX con una estimacion por caracteres,
  ;; tomando siempre la dimension mayor y agregando un margen de seguridad.
  (setq loc (AS:ml-text-anchor-from-lines obj)
        indexes (AS:ml-line-indexes obj)
        wr (vl-catch-all-apply 'vlax-get-property (list obj 'TextWidth))
        hr (vl-catch-all-apply 'vlax-get-property (list obj 'TextHeight))
        width (if (and (not (vl-catch-all-error-p wr)) (numberp wr) (> wr 0.1)) wr nil)
        height (if (and (not (vl-catch-all-error-p hr)) (numberp hr) (> hr 0.1)) hr nil)
        lineCount 1 maxLen 0 rest (if (= (type content) 'STR) content "")
        bb (AS:ml-bbox-ps en) pad 1.75)
  (while (setq pos (vl-string-search "\\P" rest))
    (setq ln (substr rest 1 pos)
          maxLen (max maxLen (strlen ln))
          rest (substr rest (+ pos 3))
          lineCount (1+ lineCount)))
  (setq maxLen (max maxLen (strlen rest)))
  (if (and loc (null height)) (setq height 2.0))
  (if (and loc height)
    (progn
      (setq estimateW (* height (max 6.0 (* 0.82 maxLen)))
            estimateH (* height (max 1.0 (* 1.35 lineCount)))
            width (if width (max width estimateW) estimateW)
            height (if height (max estimateH (* height 1.35)) estimateH))))
  (if (and loc width height (> width 0.1) (> height 0.1))
    (progn
      ;; La ultima rama determina el lado de anclaje de la caja del texto.
      (setq dx 0.0 dy 0.0 lastPt nil)
      (if indexes
        (progn
          (setq idx (car indexes)
                verts (AS:ml-line-vertices obj idx)
                n (if verts (length verts) 0))
          (if (>= n 6)
            (setq prev (list (nth (- n 6) verts) (nth (- n 5) verts))
                  lastPt (list (nth (- n 3) verts) (nth (- n 2) verts))
                  dx (- (car lastPt) (car prev))
                  dy (- (cadr lastPt) (cadr prev)))))
      )
      ;; Para segmentos casi verticales se utiliza el centro real del MLeader
      ;; como desempate; en los demas casos se sigue el sentido del dogleg.
      (if (or (> dx 0.05)
              (and (<= (abs dx) 0.05) bb
                   (<= (car loc) (* 0.5 (+ (car (car bb)) (car (cadr bb)))))))
        (setq x1 (- (car loc) pad) x2 (+ (car loc) width pad))
        (setq x1 (- (car loc) width pad) x2 (+ (car loc) pad)))
      (setq height (+ height (* 2.0 pad))
            y1 (- (cadr loc) (* 0.5 height))
            y2 (+ (cadr loc) (* 0.5 height)))
      (list x1 y1 x2 y2))
    nil)
)
(defun AS:ml-grid-label-boxes (layoutName / ss i en bb mn mx out pad)
  ;; Caja de exclusion conservadora para TODAS las etiquetas E/N de GRILLA_COORD.
  ;; Se amplia 2.0 mm alrededor de la extension real para impedir que el texto
  ;; del MLeader quede visualmente pegado o por detras de una coordenada.
  (setq out nil pad 2.0
        ss (ssget "_X" (list '(0 . "TEXT,MTEXT,ATTRIB")
                             (cons 8 *CAPA_GRILLA*) (cons 410 layoutName))))
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq en (ssname ss i) bb (AS:ml-bbox-ps en))
        (if (and bb (car bb) (cadr bb))
          (progn
            (setq mn (car bb) mx (cadr bb))
            (setq out
              (cons (list (- (car mn) pad) (- (cadr mn) pad)
                          (+ (car mx) pad) (+ (cadr mx) pad)) out))))
        (setq i (1+ i)))
    )
  )
  out
)
(defun AS:ml-project-hatch-polys (layoutName vpMain hatchPolys / result pts p q one)
  (setq result nil)
  (foreach pts hatchPolys
    (setq one nil)
    (foreach p pts
      (setq q (AS:ml-model-point-to-paper p vpMain layoutName))
      (if q (setq one (append one (list q))))
    )
    (if (>= (length one) 3) (setq result (cons one result)))
  )
  result
)

(defun AS:ml-main-text-collision-p (box gridBoxes paperPolys / hit b p)
  (setq hit nil)
  (foreach b gridBoxes
    (if (and (not hit) (AS:ml-rect-overlap-p box b)) (setq hit T)))
  (foreach p paperPolys
    (if (and (not hit) (AS:ml-poly-rect-hit-p p box)) (setq hit T)))
  hit
)

(defun AS:ml-shift-y-keep-tips (obj en dy / indexes idx verts tips res ok moved pair rollback)
  ;; Desplaza la caja/dogleg en Y, pero deja todas las puntas exactamente en XY.
  (setq indexes (AS:ml-line-indexes obj) tips nil ok T moved nil)
  (foreach idx indexes
    (setq verts (AS:ml-line-vertices obj idx))
    (if (and verts (>= (length verts) 6))
      (setq tips (cons (list idx (list (nth 0 verts) (nth 1 verts) (nth 2 verts))) tips)))
  )
  (if (null tips) (setq ok nil))
  (if ok
    (progn
      (setq res (vl-catch-all-apply 'vlax-invoke-method
                   (list obj 'Move (vlax-3d-point '(0.0 0.0 0.0))
                         (vlax-3d-point (list 0.0 dy 0.0)))))
      (if (vl-catch-all-error-p res)
        (setq ok nil)
        (setq moved T))
      (if (and ok moved)
        (foreach pair tips
          (if (not (AS:ml-set-line-tip obj (car pair) (cadr pair)))
            (setq ok nil)))
      )
      (if (not ok)
        (progn
          ;; Vuelve a la posicion previa y reestablece de nuevo todas las puntas;
          ;; esto tambien recupera las que se hubieran restaurado antes del fallo.
          (if moved
            (progn
              (setq rollback
                (vl-catch-all-apply 'vlax-invoke-method
                  (list obj 'Move (vlax-3d-point (list 0.0 dy 0.0))
                        (vlax-3d-point '(0.0 0.0 0.0)))))
              (if (vl-catch-all-error-p rollback) (setq ok nil)))
          )
          (foreach pair tips
            (if (not (AS:ml-set-line-tip obj (car pair) (cadr pair)))
              (setq ok nil)))
        )
        (progn
          (vl-catch-all-apply 'vlax-invoke-method (list obj 'Update))
          (entupd en))
      )
    )
  )
  ok
)

(defun AS:ml-auto-place-main-text (layoutName vpMain hatchPolys obj en content /
                                   baseBox gridBoxes paperPolys ed p10 w h vx1 vx2 vy1 vy2
                                   step maxSteps k dy candidate found actualBox shifted)
  ;; Evita colisiones reales de la caja de texto con etiquetas GRILLA_COORD y hatch.
  ;; X y puntas de flecha permanecen fijos. Se verifica de nuevo despues de mover.
  (setq baseBox (AS:ml-text-box en obj content)
        gridBoxes (AS:ml-grid-label-boxes layoutName)
        paperPolys (AS:ml-project-hatch-polys layoutName vpMain hatchPolys)
        ed (entget vpMain) p10 (cdr (assoc 10 ed))
        w (cdr (assoc 40 ed)) h (cdr (assoc 41 ed))
        found nil step 1.0 maxSteps 150 shifted nil)
  (if (and baseBox p10 w h (> w 0.0) (> h 0.0))
    (progn
      ;; Limites interiores correctos del viewport (margen de 2 mm por lado).
      (setq vx1 (+ (- (car p10) (* 0.5 w)) 2.0)
            vx2 (- (+ (car p10) (* 0.5 w)) 2.0)
            vy1 (+ (- (cadr p10) (* 0.5 h)) 2.0)
            vy2 (- (+ (cadr p10) (* 0.5 h)) 2.0))
      (if (not (AS:ml-main-text-collision-p baseBox gridBoxes paperPolys))
        (setq found 0.0)
        (progn
          (setq k 1)
          (while (and (<= k maxSteps) (null found))
            (foreach dy (list (* k step) (* -1.0 k step))
              (if (null found)
                (progn
                  (setq candidate (list (nth 0 baseBox) (+ (nth 1 baseBox) dy)
                                        (nth 2 baseBox) (+ (nth 3 baseBox) dy)))
                  (if (and (>= (nth 0 candidate) vx1) (<= (nth 2 candidate) vx2)
                           (>= (nth 1 candidate) vy1) (<= (nth 3 candidate) vy2)
                           (not (AS:ml-main-text-collision-p candidate gridBoxes paperPolys)))
                    (progn
                      ;; No basta con la caja prevista: mover, recalcular y comprobar.
                      (if (AS:ml-shift-y-keep-tips obj en dy)
                        (progn
                          (setq shifted T
                                actualBox (AS:ml-text-box en obj content))
                          (if (and actualBox
                                   (not (AS:ml-main-text-collision-p actualBox gridBoxes paperPolys)))
                            (setq found dy)
                            (progn
                              (AS:ml-shift-y-keep-tips obj en (- dy))
                              (setq shifted nil)))))))))
            )
            (setq k (1+ k))))
      )
      (cond
        ((and found (/= found 0.0))
          (princ (strcat "\n[MLEADER AJUSTE Y] " layoutName
                         ": texto desplazado " (rtos found 2 1)
                         " mm; caja verificada, X y puntas conservados.")))
        ((and found (= found 0.0))
          (princ (strcat "\n[MLEADER OK] " layoutName
                         ": caja libre de etiquetas GRILLA_COORD y hatch.")))
        ((null found)
          (princ (strcat "\n[AVISO MLEADER Y] No se encontro posicion libre verificada en Y dentro de vpMain para "
                         layoutName ". Se conservaron X y las puntas.")))
      )
    )
  )
  found
)
(defun AS:ml-inside-paper-vp-p (en vpEnt margin / ed p10 w h vx1 vy1 vx2 vy2
                                   bb mn mx cx cy indexes idx verts tip found)
  ;; Prioriza la punta real de sus flechas: el texto puede quedar fuera del marco
  ;; mientras la flecha apunta dentro del mapa pequeno.
  (setq ed (entget vpEnt)
        p10 (cdr (assoc 10 ed))
        w (cdr (assoc 40 ed))
        h (cdr (assoc 41 ed))
        found nil)
  (if (and p10 w h (> w 0.0) (> h 0.0))
    (progn
      (setq vx1 (- (car p10) (* 0.5 w))
            vx2 (+ (car p10) (* 0.5 w))
            vy1 (- (cadr p10) (* 0.5 h))
            vy2 (+ (cadr p10) (* 0.5 h))
            indexes (AS:ml-line-indexes (vlax-ename->vla-object en)))
      (foreach idx indexes
        (setq verts (AS:ml-line-vertices (vlax-ename->vla-object en) idx))
        (if (and verts (>= (length verts) 3))
          (progn
            (setq tip (list (nth 0 verts) (nth 1 verts)))
            (if (and (>= (car tip) (- vx1 margin))
                     (<= (car tip) (+ vx2 margin))
                     (>= (cadr tip) (- vy1 margin))
                     (<= (cadr tip) (+ vy2 margin)))
              (setq found T)
            )
          )
        )
      )
      ;; Respaldo: si la rama todavia no tiene una punta legible, usa la caja
      ;; de seleccion de la entidad y comprueba su centro dentro del viewport.
      (if (not found)
        (progn
          (setq bb (AS:ml-bbox-ps en))
          (if bb
            (progn
              (setq mn (car bb) mx (cadr bb)
                    cx (* 0.5 (+ (car mn) (car mx)))
                    cy (* 0.5 (+ (cadr mn) (cadr mx))))
              (setq found
                (and (>= cx (- vx1 margin)) (<= cx (+ vx2 margin))
                     (>= cy (- vy1 margin)) (<= cy (+ vy2 margin))))
            )
          )
        )
      )
    )
  )
  found
)

(defun AS:ml-model-area-count (/ ss i n en count)
  ;; Diagnostico: si el rótulo secundario esta en Modelo, no se modifica a ciegas
  ;; porque seria compartido por todos los layouts del mismo DWG.
  (setq count 0
        ss (ssget "_X" (list '(0 . "MULTILEADER") '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i))
        (if (AS:ml-entity-has-area-text-p en) (setq count (1+ count)))
        (setq i (1+ i))
      )
    )
  )
  count
)

(defun AS:ml-find-paper-mleader-in-vp (layoutName vpEnt / ss i n en ed
                                         candidates areaCandidates redAreaCandidates
                                         redCandidates chosen margin)
  ;; La anotacion secundaria se identifica por su caja dentro de vpUbic.
  ;; Prioridad al texto AFECTADA; si no existe, acepta una unica roja en esa zona.
  (setq ss (ssget "_X" (list '(0 . "MULTILEADER") (cons 410 layoutName)))
        candidates nil areaCandidates nil redAreaCandidates nil redCandidates nil
        margin 2.0)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en))
        (if (AS:ml-inside-paper-vp-p en vpEnt margin)
          (progn
            (setq candidates (cons en candidates))
            (if (AS:ml-red-p ed)
              (setq redCandidates (cons en redCandidates)))
            (if (AS:ml-entity-has-area-text-p en)
              (progn
                (setq areaCandidates (cons en areaCandidates))
                (if (AS:ml-red-p ed)
                  (setq redAreaCandidates (cons en redAreaCandidates)))
              )
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (setq chosen
    (cond
      ((= (length redAreaCandidates) 1) (car redAreaCandidates))
      ((= (length areaCandidates) 1) (car areaCandidates))
      ((= (length redCandidates) 1) (car redCandidates))
      ((= (length candidates) 1) (car candidates))
      (T nil)
    )
  )
  (list chosen (length candidates))
)

(defun AS:ml-paper-candidates-in-vp (layoutName vpEnt / ss i n en out)
  (setq ss (ssget "_X" (list '(0 . "MULTILEADER") (cons 410 layoutName)))
        out nil)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i))
        (if (AS:ml-inside-paper-vp-p en vpEnt 3.0)
          (setq out (append out (list en))))
        (setq i (1+ i))))
  )
  out
)

(defun AS:ml-distance-to-target (en target / obj indexes idx verts tip d best bb mn mx)
  (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list en))
        best 1e99)
  (if (not (vl-catch-all-error-p obj))
    (progn
      (setq indexes (AS:ml-line-indexes obj))
      (foreach idx indexes
        (setq verts (AS:ml-line-vertices obj idx))
        (if (and verts (>= (length verts) 3))
          (progn
            (setq d (distance (list (nth 0 verts) (nth 1 verts) 0.0)
                              (list (car target) (cadr target) 0.0)))
            (if (< d best) (setq best d))))
      )
      (vlax-release-object obj)))
  (if (= best 1e99)
    (progn
      (setq bb (AS:ml-bbox-ps en))
      (if bb
        (progn (setq mn (car bb) mx (cadr bb)
                     best (distance (list (* 0.5 (+ (car mn) (car mx)))
                                          (* 0.5 (+ (cadr mn) (cadr mx))) 0.0)
                                    (list (car target) (cadr target) 0.0)))
        (setq best 1e99)))))
  best
)

(defun AS:ml-closest-paper-candidate (candidates target / best bestD en d)
  (setq best nil bestD 1e99)
  (foreach en candidates
    (setq d (AS:ml-distance-to-target en target))
    (if (< d bestD) (setq best en bestD d)))
  best
)

(defun AS:ml-delete-paper-candidates-except (candidates keep / en n)
  (setq n 0)
  (foreach en candidates
    (if (and en (not (equal en keep)) (entget en))
      (if (entdel en) (setq n (1+ n)))))
  n
)

(defun AS:ml-create-paper-one (layoutName vpEnt target content / acad doc lo blk arr pts p10 w h cx cy
                               left right bottom top tx ty endPt obj res lay oldTab en)
  ;; Crea un MLeader nativo de Espacio Papel cuando la plantilla solo tenia uno en Modelo.
  (vl-load-com)
  (setq oldTab (getvar "CTAB")
        p10 (cdr (assoc 10 (entget vpEnt)))
        w (cdr (assoc 40 (entget vpEnt)))
        h (cdr (assoc 41 (entget vpEnt)))
        obj nil)
  (if (and p10 w h (> w 10.0) (> h 10.0) target)
    (progn
      (setvar "CTAB" layoutName)
      (command "_.PSPACE")
      (setq cx (car p10) cy (cadr p10)
            left (+ (- cx (* 0.5 w)) 2.5)
            right (- (+ cx (* 0.5 w)) 2.5)
            bottom (+ (- cy (* 0.5 h)) 2.5)
            top (- (+ cy (* 0.5 h)) 2.5)
            ;; Texto en el borde opuesto a la punta para que la flecha atraviese lo minimo.
            tx (if (< (car target) cx) right left)
            ty (if (< (cadr target) cy) top bottom)
            endPt (list tx ty 0.0)
            pts (vlax-make-safearray vlax-vbDouble '(0 . 5)))
      (vlax-safearray-fill pts (list (car target) (cadr target) 0.0
                                     (car endPt) (cadr endPt) 0.0))
      (setq acad (vlax-get-acad-object)
            doc (vla-get-ActiveDocument acad)
            lo (vla-get-ActiveLayout doc)
            blk (vla-get-Block lo)
            res (vl-catch-all-apply 'vla-AddMLeader (list blk pts 0)))
      (if (not (vl-catch-all-error-p res))
        (progn
          (setq obj res
                lay (strcat "AUTO_SEC_" layoutName "_ML_" (if (vl-string-search "CODIGO" (strcase content)) "UBIC" "MAIN")))
          (AS:ensure-layer-ex lay 1 nil 1)
          (vl-catch-all-apply 'vlax-put-property (list obj 'Layer lay))
          (vl-catch-all-apply 'vlax-put-property (list obj 'Color 1))
          (vl-catch-all-apply 'vlax-put-property (list obj 'ContentType 2))
          (vl-catch-all-apply 'vlax-put-property (list obj 'TextString content))
          (vl-catch-all-apply 'vlax-put-property (list obj 'TextHeight 1.8))
          (vl-catch-all-apply 'vlax-put-property (list obj 'ArrowheadSize 1.8))
          (vl-catch-all-apply 'vlax-put-property (list obj 'LandingGap 0.8))
          (vl-catch-all-apply 'vlax-put-property (list obj 'DoglegLength 2.5))
          (vl-catch-all-apply 'vlax-invoke-method (list obj 'Update))
          (setq en (vlax-vla-object->ename obj))
          (entupd en)
          (princ (strcat "\n[LEADER NUEVO] MLeader independiente creado en Papel: " layoutName "."))
        )
        (princ (strcat "\n[ERROR LEADER] AddMLeader fallo en " layoutName "."))
      )
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (if (and obj (not (vl-catch-all-error-p obj))) obj nil)
)

(defun AS:clear-paper-texts-in-vp (layoutName vpEnt /
                                      p10 w h x1 x2 y1 y2 ss i n en bb cx cy lay deleted)
  ;; Elimina TEXT/MTEXT superpuestos dentro del viewport pequeno en Espacio Papel.
  ;; El nombre se vuelve a crear despues; no toca textos del Modelo ni otros layouts.
  (setq deleted 0
        p10 (cdr (assoc 10 (entget vpEnt)))
        w (cdr (assoc 40 (entget vpEnt)))
        h (cdr (assoc 41 (entget vpEnt))))
  (if (and p10 w h (> w 0.0) (> h 0.0))
    (progn
      (setq x1 (- (car p10) (* 0.5 w)) x2 (+ (car p10) (* 0.5 w))
            y1 (- (cadr p10) (* 0.5 h)) y2 (+ (cadr p10) (* 0.5 h))
            ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 layoutName))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i) bb (AS:ent-bbox en))
            (if bb
              (progn
                (setq cx (* 0.5 (+ (nth 0 bb) (nth 2 bb)))
                      cy (* 0.5 (+ (nth 1 bb) (nth 3 bb))))
                (if (and (>= cx x1) (<= cx x2) (>= cy y1) (<= cy y2))
                  (if (entdel en) (setq deleted (1+ deleted)))))
              (progn
                (setq lay (cdr (assoc 8 (entget en))))
                (if (and lay (wcmatch (strcase lay) "AUTO_SEC_*_NOMBRE"))
                  (if (entdel en) (setq deleted (1+ deleted)))))
            )
            (setq i (1+ i))
          )
        )
      )
    )
  )
  (princ (strcat "\n[LIMPIEZA UBICACION] Textos/MText heredados eliminados: " (itoa deleted) "."))
  deleted
)

(defun AS:finish-model-draworder (layoutName polyLay hatchLay vertLay / ss lay oldTab)
  ;; Orden final tras crear predios, viviendas y polilineas GIS.
  ;; El hatch gris se mantiene sobre el mapa de contexto; el contorno y vertices arriba.
  (setq oldTab (getvar "CTAB"))
  (setvar "CTAB" "Model")
  (foreach lay (list *AS_LAST_AFECT3D_LAYER* *AS_LAST_COLIND_LAYER*
                    *AS_LAST_VIV_HATCH_LAYER* *AS_LAST_VIV_BORDER_LAYER*)
    (if (and lay (/= lay "")
             (setq ss (ssget "_X" (list (cons 8 lay) '(410 . "Model")))))
      (command "_.DRAWORDER" ss "" "_B")))
  (if (and hatchLay (setq ss (ssget "_X" (list '(0 . "HATCH") (cons 8 hatchLay) '(410 . "Model")))))
    (command "_.DRAWORDER" ss "" "_F"))
  (if (and polyLay (setq ss (ssget "_X" (list (cons 8 polyLay) '(410 . "Model")))))
    (command "_.DRAWORDER" ss "" "_F"))
  (if (and *AS_LAST_OUTLINE_LAYER*
           (setq ss (ssget "_X" (list (cons 8 *AS_LAST_OUTLINE_LAYER*) '(410 . "Model")))))
    (command "_.DRAWORDER" ss "" "_F"))
  ;; Orden del FULLPP base: distancias < halo blanco < numeros/circulos negros.
  (foreach lay (list *AS_LAST_DIST_LAYER* *AS_LAST_HALO_LAYER* *AS_LAST_VERT_LAYER*)
    (if (and lay (setq ss (ssget "_X" (list (cons 8 lay) '(410 . "Model")))))
      (command "_.DRAWORDER" ss "" "_F")))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  T
)

(defun AS:poly-interior-center (pts / c m sumx sumy n p bx by)
  ;; Punto dentro del relleno. Nunca devuelve un vertice ni el centro del bbox
  ;; cuando estos caen fuera de un poligono concavo.
  (setq c (AS:polygon-area-centroid pts)
        m (AS:poly-metrics pts)
        sumx 0.0 sumy 0.0 n (length pts))
  (foreach p pts (setq sumx (+ sumx (car p)) sumy (+ sumy (cadr p))))
  (setq bx (if m (* 0.5 (+ (nth 0 m) (nth 2 m))) 0.0)
        by (if m (* 0.5 (+ (nth 1 m) (nth 3 m))) 0.0))
  (cond
    ((and c (AS:pt-in-poly (car c) (cadr c) pts)) c)
    ((and m (setq c (AS:interior-pt pts)) c (AS:pt-in-poly (car c) (cadr c) pts)) c)
    ((and (> n 0)
          (setq c (list (/ sumx n) (/ sumy n)))
          (AS:pt-in-poly (car c) (cadr c) pts)) c)
    (T nil)
  )
)

(defun AS:make-layout-white-solid (layoutName lay bounds / x1 y1 x2 y2 pad solid)
  ;; Mascara vectorial blanca en Espacio Papel; no depende de WIPEOUT.
  (if (and layoutName lay bounds)
    (progn
      (setq pad 0.65
            x1 (- (nth 0 bounds) pad)
            y1 (- (nth 1 bounds) pad)
            x2 (+ (nth 2 bounds) pad)
            y2 (+ (nth 3 bounds) pad))
      (setq solid
        (entmakex
          (list '(0 . "SOLID") '(100 . "AcDbEntity") '(67 . 1)
                (cons 410 layoutName) (cons 8 lay)
                '(62 . 7) '(420 . 16777215) '(370 . 0)
                '(100 . "AcDbTrace")
                (cons 10 (list x1 y1 0.0))
                (cons 11 (list x2 y1 0.0))
                (cons 12 (list x1 y2 0.0))
                (cons 13 (list x2 y2 0.0)))))
      (if solid
        (progn (entupd solid) (command "_.DRAWORDER" solid "" "_F")))
      solid
    )
    nil
  )
)

(defun AS:draw-ubic-scale-label (layoutName vpUbic / oldTab ed p w h cx cy txt ht padX padY tw x y lay ss i en eed ept raw vx1 vx2 vy1 vy2)
  ;; Etiqueta fija del viewport de localizacion, dibujada en Papel dentro
  ;; de su esquina inferior derecha y posteriormente protegida con mascara blanca.
  (if (and layoutName vpUbic (entget vpUbic))
    (progn
      (setq oldTab (getvar "CTAB")
            ed (entget vpUbic)
            p (cdr (assoc 10 ed))
            w (cdr (assoc 40 ed))
            h (cdr (assoc 41 ed))
            txt (strcat "ESCALA: 1/" (AS:fmt-scale *ESCALA_UBIC*))
            ht 1.50 padX 1.00 padY 3.50
            tw (* ht 0.88 (strlen txt))
            lay (strcat "AUTO_SEC_" layoutName "_ESC_UBIC"))
      (if (and p w h (> w (+ tw (* 2.0 padX))) (> h (+ ht (* 2.0 padY))))
        (progn
          (setvar "CTAB" layoutName)
          (command "_.PSPACE")
          (AS:ensure-layer-ex lay 7 nil 1)
          ;; Al clonar el layout base pueden heredarse etiquetas de 1/25,000
          ;; con el nombre del layer original; se borran por texto y ubicacion.
          (setq vx1 (- (car p) (* 0.5 w)) vx2 (+ (car p) (* 0.5 w))
                vy1 (- (cadr p) (* 0.5 h)) vy2 (+ (cadr p) (* 0.5 h))
                ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 layoutName))))
          (if ss
            (progn
              (setq i 0)
              (while (< i (sslength ss))
                (setq en (ssname ss i) eed (entget en)
                      raw (strcase (AS:text-full eed))
                      ept (cdr (assoc 10 eed)))
                (if (and ept (AS:str-pos "1/25,000" raw)
                         (>= (car ept) vx1) (<= (car ept) vx2)
                         (>= (cadr ept) vy1) (<= (cadr ept) vy2))
                  (entdel en))
                (setq i (1+ i)))))
          (AS:clear-layer-on-layout lay layoutName)
          (setq cx (car p) cy (cadr p)
                x (- (+ cx (* 0.5 w)) padX tw)
                y (+ (- cy (* 0.5 h)) padY))
          (setq en
            (entmakex
              (list '(0 . "TEXT") '(100 . "AcDbEntity") '(67 . 1)
                    (cons 410 layoutName) (cons 8 lay)
                    '(62 . 7) '(370 . 18)
                    '(100 . "AcDbText")
                    (cons 10 (list x y 0.0))
                    (cons 40 ht) (cons 1 txt) '(50 . 0.0)
                    '(7 . "STANDARD") '(72 . 0) '(73 . 0))))
          (if en (entupd en))
          (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
          en
        )
        (progn
          (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
          nil
        )
      )
    )
    nil
  )
)

(defun AS:mask-layout-scale-texts (layoutName / oldTab ss i n en ed full lay bb mn mx maskLay bounds created failed ht txtWidth)
  ;; Rehace mascaras de los textos de escala para que la grilla no los atraviese.
  ;; Limpia residuos clonados desde el layout base y vuelve a crear una mascara por texto.
  (setq oldTab (getvar "CTAB")
        maskLay (strcat "AUTO_SEC_" layoutName "_ESC_MASK")
        created 0 failed 0)
  (setvar "CTAB" layoutName)
  (command "_.PSPACE")
  (setq ss (ssget "_X" (list '(0 . "SOLID") (cons 410 layoutName))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en) lay (cdr (assoc 8 ed)))
        (if (and lay (wcmatch (strcase lay) "AUTO_SEC_*_ESC_MASK")) (entdel en))
        (setq i (1+ i)))))
  (AS:ensure-layer-ex maskLay 7 nil 1)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 layoutName))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en)
              full (strcase (AS:text-full ed)))
        (if (AS:str-pos "ESCALA" full)
          (progn
            (setq bb (AS:ml-bbox-ps en))
            (if (and bb (car bb) (cadr bb))
              (progn
                (setq mn (car bb) mx (cadr bb)
                      bounds (list (car mn) (cadr mn) (car mx) (cadr mx)))
              )
              ;; Fallback para textos donde el driver COM no devuelve extents.
              (progn
                (setq mn (cdr (assoc 10 ed))
                      ht (if (assoc 40 ed) (cdr (assoc 40 ed)) 1.5)
                      txtWidth (* ht 0.88 (strlen (AS:text-full ed)))
                      bounds (if mn
                               (list (car mn) (- (cadr mn) (* 0.25 ht))
                                     (+ (car mn) txtWidth) (+ (cadr mn) ht))
                               nil)))
            )
            (if (and bounds (AS:make-layout-white-solid layoutName maskLay bounds))
              (progn
                (setq created (1+ created))
                (command "_.DRAWORDER" en "" "_F"))
              (setq failed (1+ failed)))
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (if (> failed 0)
    (princ (strcat "\n[ESCALA FONDO] " layoutName ": mascaras creadas=" (itoa created)
                   ", sin bbox=" (itoa failed) "."))
    (princ (strcat "\n[ESCALA FONDO] " layoutName ": " (itoa created) " texto(s) protegidos con fondo blanco.")))
  created
)

(defun AS:vp-set-color-current (vpEnt color layers / ed vpId status locked layStr lay oldLay res)
  ;; Sobrescribe color de capas solo en el viewport indicado (no altera Modelo).
  (command "_.PSPACE")
  (setq oldLay (getvar "CLAYER")
        vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384))
        layStr "")
  (foreach lay layers
    (if (and lay (/= lay "") (tblsearch "LAYER" lay))
      (setq layStr (if (= layStr "") lay (strcat layStr "," lay)))))
  (if (and vpId (> vpId 1) (/= layStr ""))
    (progn
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (setq res
        (vl-catch-all-apply
          '(lambda ()
             (command "_.VPLAYER" "_Color" (itoa color) layStr "_Current" "")
             T)))
      (command "_.PSPACE")
      (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
      (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
      (and res (not (vl-catch-all-error-p res)))
    )
    nil
  )
)

(defun AS:vp-set-lweight-current (vpEnt lineweight layers / ed vpId status locked layStr lay oldLay res)
  ;; Sobrescribe lineweight solo en el viewport indicado.
  (command "_.PSPACE")
  (setq oldLay (getvar "CLAYER")
        vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384))
        layStr "")
  (foreach lay layers
    (if (and lay (/= lay "") (tblsearch "LAYER" lay))
      (setq layStr (if (= layStr "") lay (strcat layStr "," lay))))
  )
  (if (and vpId (> vpId 1) (/= layStr ""))
    (progn
      (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (setq res
        (vl-catch-all-apply
          '(lambda ()
             (command "_.VPLAYER" "_LWeight" (rtos lineweight 2 2) layStr "_Current" "")
             T)))
      (command "_.PSPACE")
      (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
      (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
      (and res (not (vl-catch-all-error-p res)))
    )
    nil
  )
)

(defun AS:apply-ubic-color-overrides (vpUbic / blackLayers okGray okBlue okWeight)
  ;; Cartografia del localizador en gris fino; DV_GIS conserva azul y grosor propio.
  ;; Todos los cambios son overrides del viewport, no alteran las capas globales.
  (setq blackLayers (AS:without-layer *CAPAS_UBIC_VISIBLES* "DV_GIS")
        okGray (AS:vp-set-color-current vpUbic 8 blackLayers)
        okBlue (AS:vp-set-color-current vpUbic 5 '("DV_GIS"))
        okWeight (AS:vp-set-lweight-current vpUbic 0.13 blackLayers))
  (if (and okGray okBlue okWeight)
    (princ "\n[LOCALIZACION COLOR] Cartografia gris ACI 8 a 0.13 mm; DV_GIS azul sin cambio.")
    (princ "\n[AVISO LOCALIZACION COLOR] No se confirmaron todos los overrides de color/grosor del viewport."))
  (and okGray okBlue okWeight)
)

(defun AS:update-sector-ubic-mleader (layoutName vpUbic hatchPolys sectorName sectorCode /
                                      targets pts c paperPts target candidates chosen obj res
                                      total textOK newObj content en objEn showCode)
  ;; El codigo visible es el codigo base del sector, nunca el sufijo interno del layout.
  (setq showCode (if (and (= (type sectorCode) 'STR) (/= (AS:trim sectorCode) "")) sectorCode layoutName)
        targets nil paperPts nil total 0 textOK nil obj nil newObj nil objEn nil
        content (strcat "CODIGO: " showCode))
  (foreach pts hatchPolys
    (setq c (AS:poly-interior-center pts))
    (if (and c (AS:pt-in-poly (car c) (cadr c) pts))
      (setq targets (append targets (list c))))
  )
  (cond
    ((or (null vpUbic) (null targets))
      (if (null targets) (princ "\n[AVISO FLECHA UBIC] No hay punto interior valido para apuntar.")))
    ((> (length targets) 1)
      (princ "\n[AVISO FLECHA UBIC] Se recibieron varias geometrias; el ajuste se difiere hasta separar las laminas."))
    (T
      (setq target (AS:ml-model-point-to-paper (car targets) vpUbic layoutName))
      (if (AS:ml-paper-points-valid-p (list target))
        (progn
          (setq paperPts (list target)
                candidates (AS:ml-paper-candidates-in-vp layoutName vpUbic)
                chosen (AS:ml-closest-paper-candidate candidates target))
          ;; Eliminar ramificaciones/entidades sobrantes de la ventana pequena.
          (if chosen (AS:ml-delete-paper-candidates-except candidates chosen)
            (foreach en candidates (if (entget en) (entdel en))))
          (if chosen
            (progn
              (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list chosen)))
              (if (not (vl-catch-all-error-p obj))
                (progn
                  (setq res (vl-catch-all-apply 'AS:ml-fit-lines-to-targets (list obj paperPts)))
                  (if (and (not (vl-catch-all-error-p res)) res
                           (AS:ml-set-ubic-text obj chosen showCode sectorName))
                    (setq objEn chosen textOK T)
                    (progn
                      (if (entget chosen) (entdel chosen))
                      (setq obj nil))))
                (setq obj nil)))
          )
          ;; Si no existe un MLeader utilizable (p.ej. estaba solo en Modelo), crear uno
          ;; independiente en Papel para esta lamina. Asi no hereda las otras tres flechas.
          (if (not textOK)
            (progn
              (setq newObj (AS:ml-create-paper-one layoutName vpUbic target content))
              (if (and newObj (not (vl-catch-all-error-p newObj)))
                (progn
                  (setq obj newObj
                        objEn (vl-catch-all-apply 'vlax-vla-object->ename (list newObj)))
                  (if (and (not (vl-catch-all-error-p objEn)) objEn
                           (AS:ml-set-text-value obj objEn content))
                    (setq textOK T)
                    (progn
                      (if (and objEn (not (vl-catch-all-error-p objEn)) (entget objEn)) (entdel objEn))
                      (setq obj nil objEn nil))))))
          )
          (if (and textOK obj objEn (entget objEn))
            (progn
              (setq total 1)
              (AS:clear-sector-name-labels layoutName)
              (AS:clear-paper-texts-in-vp layoutName vpUbic)
              (if (AS:draw-sector-name-label layoutName objEn sectorName)
                (princ (strcat "\n[FLECHA UBIC OK] " layoutName
                               ": una sola punta a su interseccion; CODIGO en leader y nombre limpio."))
                (princ (strcat "\n[AVISO UBIC] Leader correcto, pero no se pudo dibujar el nombre en " layoutName ".")))
            )
            (princ (strcat "\n[ERROR UBIC] No se pudo crear/verificar el leader de " layoutName "."))
          )
        )
        (princ (strcat "\n[ERROR UBIC] No se pudo transformar el centro al viewport en " layoutName "."))
      )
    )
  )
  ;; La etiqueta de escala fija pertenece al viewport de localizacion; se crea
  ;; incluso si no se pudo reutilizar la Multileader del plano base.
  (AS:draw-ubic-scale-label layoutName vpUbic)
  total
)

(defun AS:update-sector-red-mleader-at (layoutName vpMain hatchPolys targets sectorCode /
                                     pts c target paperPts candidates chosen obj res
                                     total textOK newObj content en objEn showCode)
  ;; Se ejecuta tambien en la primera hoja; el sufijo del layout no forma parte del codigo.
  (setq showCode (if (and (= (type sectorCode) 'STR) (/= (AS:trim sectorCode) "")) sectorCode layoutName)
        paperPts nil total 0 textOK nil obj nil newObj nil objEn nil
        content (strcat "AREA AFECTADA:\\P" showCode))
  (cond
    ((null vpMain) (princ (strcat "\n[ERROR FLECHA] No existe viewport principal en " layoutName ".")))
    ((null targets) (princ (strcat "\n[AVISO FLECHA] Sin punto interior valido para " layoutName ".")))
    ((> (length targets) 1)
      (princ (strcat "\n[AVISO FLECHA] Se difiere el ajuste de varias piezas en " layoutName ".")))
    (T
      (setq target (AS:ml-model-point-to-paper (car targets) vpMain layoutName))
      (if (AS:ml-paper-points-valid-p (list target))
        (progn
          (setq paperPts (list target)
                candidates (AS:ml-paper-candidates-in-vp layoutName vpMain)
                chosen (AS:ml-closest-paper-candidate candidates target))
          (if chosen (AS:ml-delete-paper-candidates-except candidates chosen)
            (foreach en candidates (if (entget en) (entdel en))))
          (if chosen
            (progn
              (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list chosen)))
              (if (not (vl-catch-all-error-p obj))
                (progn
                  (setq res (vl-catch-all-apply 'AS:ml-fit-lines-to-targets (list obj paperPts)))
                  (if (and (not (vl-catch-all-error-p res)) res
                           (AS:ml-set-sector-text obj chosen showCode))
                    (setq objEn chosen textOK T)
                    (progn
                      (if (entget chosen) (entdel chosen))
                      (setq obj nil))))
                (setq obj nil)))
          )
          (if (not textOK)
            (progn
              (setq newObj (AS:ml-create-paper-one layoutName vpMain target content))
              (if (and newObj (not (vl-catch-all-error-p newObj)))
                (progn
                  (setq obj newObj
                        objEn (vl-catch-all-apply 'vlax-vla-object->ename (list newObj)))
                  (if (and (not (vl-catch-all-error-p objEn)) objEn
                           (AS:ml-set-text-value obj objEn content))
                    (setq textOK T)
                    (progn
                      (if (and objEn (not (vl-catch-all-error-p objEn)) (entget objEn)) (entdel objEn))
                      (setq obj nil objEn nil))))))
          )
          (if (and textOK obj objEn (entget objEn))
            (progn
              (AS:ml-auto-place-main-text layoutName vpMain hatchPolys obj objEn content)
              (setq total 1)
              (princ (strcat "\n[FLECHA PRINCIPAL OK] " layoutName
                             ": codigo base sin sufijo; texto anti-solapamiento en eje Y."))
            )
            (princ (strcat "\n[ERROR FLECHA] No se pudo crear/verificar el leader principal en " layoutName "."))
          )
        )
        (princ (strcat "\n[ERROR FLECHA] No se pudo transformar el centro al viewport en " layoutName "."))
      )
    )
  )
  total
)

(defun AS:update-sector-red-mleader (layoutName vpMain hatchPolys sectorCode / targets pts c)
  ;; Compatibilidad con las llamadas originales: calcula el centro de cada geometria.
  (setq targets nil)
  (foreach pts hatchPolys
    (setq c (AS:poly-interior-center pts))
    (if (and c (AS:pt-in-poly (car c) (cadr c) pts))
      (setq targets (append targets (list c))))
  )
  (AS:update-sector-red-mleader-at layoutName vpMain hatchPolys targets sectorCode)
)

(defun AS:poly-closed-p (en / ed typ flags)
  (setq ed (entget en)
        typ (cdr (assoc 0 ed))
        flags (if (assoc 70 ed) (cdr (assoc 70 ed)) 0))
  (and (member typ '("LWPOLYLINE" "POLYLINE")) (/= 0 (logand flags 1)))
)

(defun AS:bbox-intersects-p (a b)
  (and a b
       (< (nth 0 a) (nth 2 b)) (> (nth 2 a) (nth 0 b))
       (< (nth 1 a) (nth 3 b)) (> (nth 3 a) (nth 1 b)))
)

(defun AS:make-vivienda-hatch (boundaryObj hatchLayer / acad doc ms hatch arr res)
  (vl-load-com)
  (setq acad (vlax-get-acad-object)
        doc (vla-get-ActiveDocument acad)
        ms (vla-get-ModelSpace doc)
        hatch nil)
  (setq res (vl-catch-all-apply 'vla-AddHatch
              (list ms 0 "ANSI31" :vlax-true)))
  (if (not (vl-catch-all-error-p res))
    (progn
      (setq hatch res)
      (vl-catch-all-apply 'vlax-put-property (list hatch 'Layer hatchLayer))
      (vl-catch-all-apply 'vlax-put-property (list hatch 'Color 8))
      (vl-catch-all-apply 'vlax-put-property (list hatch 'PatternScale *VIVIENDAS_HATCH_SCALE*))
      (vl-catch-all-apply 'vlax-put-property (list hatch 'PatternAngle (* pi (/ *VIVIENDAS_HATCH_ANG* 180.0))))
      (setq arr (vlax-make-safearray vlax-vbObject '(0 . 0)))
      (vlax-safearray-put-element arr 0 boundaryObj)
      (setq res (vl-catch-all-apply 'vla-AppendOuterLoop (list hatch arr)))
      (if (not (vl-catch-all-error-p res))
        (progn
          (setq res (vl-catch-all-apply 'vla-Evaluate (list hatch)))
          (if (vl-catch-all-error-p res)
            (progn (vl-catch-all-apply 'vla-Delete (list hatch)) nil)
            hatch
          )
        )
        (progn (vl-catch-all-apply 'vla-Delete (list hatch)) nil)
      )
    )
    nil
  )
)

(defun AS:finalize-sheet-viewports (layoutName polyLay hatchLay vertLay /
                                   vps vpMain vpUbic oldTab code suffix vLay dLay haloLay kmLay keep ss lay)
  (setq oldTab (getvar "CTAB")
        code (substr polyLay 10 (- (strlen polyLay) 14))
        suffix (if (= (strcase layoutName) (strcase code)) "01"
                 (substr layoutName (max 1 (- (strlen layoutName) 1)) 2))
        vLay (strcat "AUTO_SEC_" code "_VTX_" suffix)
        dLay (strcat "AUTO_SEC_" code "_DST_" suffix)
        haloLay (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
        kmLay (strcat "AUTO_SEC_" code "_KM20_" suffix))
  (setvar "CTAB" layoutName)
  (command "_.PSPACE")
  (setq vps (AS:find-vps layoutName)
        vpMain (nth 0 vps)
        vpUbic (nth 1 vps))
  (if vpMain
    (AS:set-vp-panel-annotation-visibility vpMain code suffix polyLay))
  ;; Localizacion aislada: cartografia negra, salvo la 3D polilinea azul DV_GIS.
  ;; El Multileader es una entidad de Papel y conserva su color rojo original.
  (if vpUbic
    (progn
      (AS:set-vp-only-layers vpUbic (AS:build-keep-layers-ubic))
      (AS:apply-ubic-color-overrides vpUbic)
      (AS:draw-ubic-scale-label layoutName vpUbic)))
  (AS:mask-layout-scale-texts layoutName)
  (AS:finish-model-draworder layoutName polyLay hatchLay vertLay)
  ;; Orden de anotaciones en Modelo: distancias < halo blanco < vertices negros.
  ;; La grilla esta en Espacio Papel y se traza despues del viewport, por lo que
  ;; permanece por encima de todos estos numeros sin ocultar el halo local.
  (setvar "CTAB" "Model")
  (foreach lay (list dLay haloLay vLay)
    (if (setq ss (ssget "_X" (list (cons 8 lay) '(410 . "Model"))))
      (command "_.DRAWORDER" ss "" "_F")))
  (if (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 8 vLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  (setvar "CTAB" layoutName)
  (command "_.PSPACE")
  (command "_.REGEN")
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  T
)

(defun AS:force-sheet-annotation-order (code layoutName polyLay hatchLay /
                                         oldTab suffix vLay dLay haloLay outlineLay gridLay kmLay ejeLay ss)
  ;; Orden final requerido:
  ;; HATCH gris < L53 roja < grilla < KM20 (texto + marca) < contornos/anotaciones.
  ;; Asi L53 nunca queda tapada por el relleno, pero no tapa la grilla ni el kilometraje.
  (setq oldTab (getvar "CTAB")
        suffix (if (= (strcase layoutName) (strcase code)) "01"
                 (substr layoutName (max 1 (- (strlen layoutName) 1)) 2))
        vLay (strcat "AUTO_SEC_" code "_VTX_" suffix)
        dLay (strcat "AUTO_SEC_" code "_DST_" suffix)
        haloLay (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
        kmLay (strcat "AUTO_SEC_" code "_KM20_" suffix)
        gridLay (strcat "AUTO_SEC_" code "_GRILLA")
        ejeLay (if (and *CAPA_EJE_VIA* (/= *CAPA_EJE_VIA* "")) *CAPA_EJE_VIA* "L53")
        outlineLay (strcat "AUTO_SEC_" code "_CONTORNO_NEGRO"))
  (setvar "CTAB" "Model")
  ;; 1. Base cartografica con hatch gris por encima del mapa de contexto.
  (if (setq ss (ssget "_X" (list '(0 . "HATCH") (cons 8 hatchLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  ;; 2. La linea vial roja L53 debe quedar por encima del hatch gris.
  (if (setq ss (ssget "_X" (list (cons 8 ejeLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  ;; 3. La grilla se sube despues de L53 para que siempre quede delante de la linea.
  (if (setq ss (ssget "_X" (list (cons 8 gridLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  ;; 4. Progresivas KM20 y su marca exacta por encima de grilla y L53.
  (if (setq ss (ssget "_X" (list (cons 8 kmLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  ;; 5. Borde del sector y contorno negro; despues distancias y vertices.
  (if (setq ss (ssget "_X" (list (cons 8 polyLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  (if (setq ss (ssget "_X" (list (cons 8 outlineLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  (if (setq ss (ssget "_X" (list (cons 8 dLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  ;; Halo blanco por debajo de los numeros negros; ambos quedan sobre el mapa.
  (if (setq ss (ssget "_X" (list (cons 8 haloLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  (if (setq ss (ssget "_X" (list '(0 . "CIRCLE") (cons 8 vLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  (if (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 8 vLay) '(410 . "Model"))))
    (command "_.DRAWORDER" ss "" "_F"))
  (command "_.REGENALL")
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (princ (strcat "\n[ORDEN ANOTACIONES] " layoutName
                 ": Modelo HATCH < L53 < KM20 < contornos < distancias < halo blanco < vertices; GRILLA_COORD de Papel encima del viewport."))
  T
)

(defun AS:draw-vivienda-overlays (code regionBox / ss i n en bb src copyObj borderLay hatchLay created copied failed oldTab)
  ;; Copia solo polilineas cerradas de Viviendas que intersectan la extension del conjunto de laminas.
  ;; Se conserva intacta la capa GIS de origen.
  (vl-load-com)
  (setq oldTab (getvar "CTAB"))
  (setvar "CTAB" "Model")
  (setq created 0 copied 0 failed 0
        borderLay (strcat "AUTO_SEC_" code "_VIV_BORDE")
        hatchLay (strcat "AUTO_SEC_" code "_VIV_HATCH"))
  (setq *AS_LAST_VIV_BORDER_LAYER* borderLay
        *AS_LAST_VIV_HATCH_LAYER* hatchLay)
  (if (and *VIVIENDAS_HATCH* (tblsearch "LAYER" *CAPA_VIVIENDAS*))
    (progn
      (AS:ensure-layer-ex borderLay 3 nil 1)
      (AS:ensure-layer-ex hatchLay 8 nil 1)
      (AS:clear-layer borderLay)
      (AS:clear-layer hatchLay)
      (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE")
                                  (cons 8 *CAPA_VIVIENDAS*) '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i) bb (AS:ent-bbox en))
            (if (and (AS:poly-closed-p en) (AS:bbox-intersects-p bb regionBox))
              (progn
                (setq src (vlax-ename->vla-object en)
                      copyObj (vl-catch-all-apply 'vla-Copy (list src)))
                (if (not (vl-catch-all-error-p copyObj))
                  (progn
                    (vl-catch-all-apply 'vlax-put-property (list copyObj 'Layer borderLay))
                    (vl-catch-all-apply 'vlax-put-property (list copyObj 'Color 3))
                    (vl-catch-all-apply 'vlax-put-property (list copyObj 'Lineweight *VIVIENDAS_BORDE_LW*))
                    (if (AS:make-vivienda-hatch copyObj hatchLay)
                      (progn
                        (vl-catch-all-apply 'vl-cmdf
                          (list "_.DRAWORDER" (vlax-vla-object->ename copyObj) "" "_F"))
                        (setq created (1+ created) copied (1+ copied))
                      )
                      (progn
                        (setq failed (1+ failed))
                        (princ "\n[AVISO VIVIENDA] No se pudo crear ANSI31 en una polilinea cerrada.")
                      )
                    )
                  )
                  (setq failed (1+ failed))
                )
              )
            )
            (setq i (1+ i))
          )
        )
      )
      (if (> created 0)
        (princ (strcat "\n[VIVIENDA] " (itoa created)
                       " poligono(s) cerrados con hatch ANSI31 y borde 0.25 mm."))
        (princ "\n[VIVIENDA] No se detectaron polilineas cerradas dentro del area de las laminas.")
      )
    )
    (if (not (tblsearch "LAYER" *CAPA_VIVIENDAS*))
      (princ (strcat "\n[AVISO VIVIENDA] No existe la capa " *CAPA_VIVIENDAS* "."))
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (list created failed borderLay hatchLay)
)

(defun AS:draw-colindantes (code regionBox / ss i n lay en bb pts seed seeds copyObj copied skipped failed borderLay affectedP oldTab)
  ;; Copia predios completos visibles en el marco; excluye el predio que contiene
  ;; una semilla del area afectada. La fuente GIS no se modifica.
  (vl-load-com)
  (setq oldTab (getvar "CTAB"))
  (setvar "CTAB" "Model")
  (setq borderLay (strcat "AUTO_SEC_" code "_COLIND")
        *AS_LAST_COLIND_LAYER* borderLay
        copied 0 skipped 0 failed 0 seeds nil)
  (foreach pts *AS_LAST_HATCH_POLYS*
    (setq seed (AS:interior-pt pts))
    (if seed (setq seeds (append seeds (list seed))))
  )
  (AS:ensure-layer-ex borderLay 3 nil 1)
  (AS:clear-layer borderLay)
  (foreach lay *CAPAS_PREDIOS_COMPLETOS*
    (if (tblsearch "LAYER" lay)
      (progn
        (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 lay) '(410 . "Model"))))
        (if ss
          (progn
            (setq i 0 n (sslength ss))
            (while (< i n)
              (setq en (ssname ss i)
                    bb (AS:ent-bbox en)
                    pts (AS:poly-pts en))
              (if (and bb pts (AS:poly-closed-p en) (AS:bbox-intersects-p bb regionBox))
                (progn
                  (setq affectedP nil)
                  (foreach seed seeds
                    (if (AS:pt-in-poly (car seed) (cadr seed) pts)
                      (setq affectedP T)
                    )
                  )
                  (if affectedP
                    (setq skipped (1+ skipped))
                    (progn
                      (setq copyObj (vl-catch-all-apply 'vla-Copy
                                    (list (vlax-ename->vla-object en))))
                      (if (not (vl-catch-all-error-p copyObj))
                        (progn
                          (vl-catch-all-apply 'vlax-put-property (list copyObj 'Layer borderLay))
                          (vl-catch-all-apply 'vlax-put-property (list copyObj 'Color 3))
                          (vl-catch-all-apply 'vlax-put-property (list copyObj 'Lineweight 9))
                          (vl-catch-all-apply 'vl-cmdf
                            (list "_.DRAWORDER" (vlax-vla-object->ename copyObj) "" "_B"))
                          (setq copied (1+ copied))
                        )
                        (setq failed (1+ failed))
                      )
                    )
                  )
                )
              )
              (setq i (1+ i))
            )
          )
        )
      )
    )
  )
  (if (> copied 0)
    (princ (strcat "\n[COLINDANTES] " (itoa copied) " predio(s) completo(s) copiado(s), verde ACI 3, linea 0.09 mm."))
    (princ "\n[AVISO COLINDANTES] No se copiaron predios. Ejecuta DIAG_CAPAS_PLANOS y confirma la capa fuente de predios completos.")
  )
  (if (> skipped 0)
    (princ (strcat "\n[COLINDANTES] Se excluyeron " (itoa skipped) " poligono(s) que contienen area afectada."))
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (list copied skipped failed borderLay)
)

(defun c:DIAG_CAPAS_PLANOS (/ rec ss i n ed lay result)
  ;; Inventario rapido de capas que pueden alimentar colindantes y eje vial.
  (princ "\n--- DIAGNOSTICO DE CAPAS PARA COLINDANTES / VIAS ---")
  (foreach lay *CAPAS_PREDIOS_COMPLETOS*
    (if (tblsearch "LAYER" lay)
      (progn
        (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 lay) '(410 . "Model"))))
        (princ (strcat "\nCapa predial candidata " lay ": "
                       (itoa (if ss (sslength ss) 0)) " polilinea(s)."))
      )
    )
  )
  (if (tblsearch "LAYER" *CAPA_VIVIENDAS*)
    (progn
      (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 *CAPA_VIVIENDAS*) '(410 . "Model"))))
      (princ (strcat "\nViviendas: " (itoa (if ss (sslength ss) 0)) " polilinea(s)."))
    )
  )
  (if (tblsearch "LAYER" *CAPA_EJE_VIA*)
    (progn
      (setq ss (ssget "_X" (list '(0 . "LINE,LWPOLYLINE,POLYLINE,ARC") (cons 8 *CAPA_EJE_VIA*) '(410 . "Model"))))
      (princ (strcat "\nEje vial candidato " *CAPA_EJE_VIA* ": "
                     (itoa (if ss (sslength ss) 0)) " entidad(es)."))
    )
    (princ (strcat "\n[AVISO] No existe la capa de eje vial candidata " *CAPA_EJE_VIA* "."))
  )
  (princ "\n--- INVENTARIO DE CAPAS CON POLILINEAS EN MODELO ---")
  (setq rec (tblnext "LAYER" T))
  (while rec
    (setq lay (cdr (assoc 2 rec))
          ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 lay) '(410 . "Model"))))
    (if ss
      (princ (strcat "\n  " lay " : " (itoa (sslength ss)) " polilinea(s)"))
    )
    (setq rec (tblnext "LAYER"))
  )
  (princ "\n--- BLOQUES INSERTADOS EN CAPA 0 (MODELO/PAPEL) ---")
  (setq ss (ssget "_X" '((0 . "INSERT") (8 . "0"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq ed (entget (ssname ss i)))
        (princ (strcat "\n  Bloque=" (if (cdr (assoc 2 ed)) (cdr (assoc 2 ed)) "?")
                       " | Layout=" (if (cdr (assoc 410 ed)) (cdr (assoc 410 ed)) "Model")))
        (setq i (1+ i))
      )
    )
    (princ "\n  No se encontraron INSERT en capa 0.")
  )
  (princ "\nNota: confirma la capa predial de poligonos completos, el eje de carretera y el kilometraje oficial antes de activar colindantes/progresivas/leyenda de vivienda.")
  (princ)
)

(defun AS:component-max-dims (ents / en pts m maxW maxH)
  ;; Dimension maxima de una sola geometria afectada, no del conjunto disperso.
  (setq maxW 0.0 maxH 0.0)
  (foreach en ents
    (setq pts (AS:clean-poly-pts (AS:poly-pts en) *VERT_MIN_DIST*)
          m (AS:poly-metrics pts))
    (if m
      (progn
        (setq maxW (max maxW (- (nth 2 m) (nth 0 m)))
              maxH (max maxH (- (nth 3 m) (nth 1 m))))
      )
    )
  )
  (list maxW maxH)
)

(defun AS:rebuild-part-table (code sc pts rBox tableLay layoutName /
                              oldTab oldTarget oldX1 oldY2 oldScale oldLeft oldTop
                              cleanPts n j rows area perimeter prev next d angleSecs angleSec
                              angleSum angleTarget vps vpTabla ed p10 vpW vpH margin
                              x1 x2 y1 y2 paperBox result solidSS textSS lineSS vpOff orderOK)
  ;; Cada hoja dibuja su cuadro UTM directamente en Espacio Papel.
  ;; No depende de transformaciones Modelo->Papel ni de un viewport de tabla activo.
  (setq result nil cleanPts (AS:orient-cw (AS:clean-poly-pts pts *VERT_MIN_DIST*)))
  (if (and cleanPts (>= (length cleanPts) 3) tableLay layoutName)
    (progn
      (setq oldTab (getvar "CTAB")
            oldTarget *AS_PP_TARGET_LAYOUT*
            oldX1 *AS_PP_MODEL_X1* oldY2 *AS_PP_MODEL_Y2*
            oldScale *AS_PP_MAP_SCALE*
            oldLeft *AS_PP_PAPER_LEFT* oldTop *AS_PP_PAPER_TOP*
            n (length cleanPts) rows nil area (nth 4 (AS:poly-metrics cleanPts))
            perimeter 0.0 angleSecs nil angleSum 0
            angleTarget (* (- n 2) 648000)
            j 0)
      (while (< j n)
        (setq angleSecs (append angleSecs (list (AS:pp-angle-seconds cleanPts j)))
              j (1+ j)))
      (setq j 0)
      (while (< j n)
        (setq prev (nth j cleanPts)
              next (nth (if (= j (1- n)) 0 (1+ j)) cleanPts)
              d (AS:dist2d prev next)
              angleSec (if (= j (1- n)) (- angleTarget angleSum) (nth j angleSecs))
              angleSum (+ angleSum angleSec)
              rows (append rows (list (list (1+ j)
                                             (if (= j (1- n)) 1 (+ j 2))
                                             (AS:pp-seconds-dms angleSec)
                                             (car prev) (cadr prev) d)))
              perimeter (+ perimeter d)
              j (1+ j)))
      (setvar "CTAB" layoutName)
      (command "_.PSPACE")
      (setq vps (AS:find-vps layoutName)
            vpTabla (nth 2 vps)
            ed (if vpTabla (entget vpTabla) nil)
            p10 (if ed (cdr (assoc 10 ed)) nil)
            vpW (if ed (cdr (assoc 40 ed)) 0.0)
            vpH (if ed (cdr (assoc 41 ed)) 0.0)
            margin 1.5)
      (if (and vpTabla p10 (> vpW (* 2.0 margin)) (> vpH (* 2.0 margin)))
        (progn
          (setq orderOK (AS:pp-set-paper-over-viewports layoutName))
          (if orderOK
            (progn
              ;; Limpiar solo este layout: no borrar tablas de continuacion
              ;; ni cuadros ya generados en otras laminas del mismo sector.
              (AS:clear-layer-on-layout tableLay layoutName)
              (AS:ensure-layer-ex tableLay 7 nil 1)
              (setq x1 (+ (- (car p10) (* 0.5 vpW)) margin)
                    x2 (- (+ (car p10) (* 0.5 vpW)) margin)
                    y1 (+ (- (cadr p10) (* 0.5 vpH)) margin)
                    y2 (- (+ (cadr p10) (* 0.5 vpH)) margin)
                    paperBox (list x1 y1 x2 y2)
                    *AS_PP_TARGET_LAYOUT* layoutName
                    *AS_PP_MODEL_X1* 0.0 *AS_PP_MODEL_Y2* 0.0
                    *AS_PP_MAP_SCALE* 1.0
                    *AS_PP_PAPER_LEFT* 0.0 *AS_PP_PAPER_TOP* 0.0)
              (AS:pp-draw-table paperBox 1000.0 code rows area perimeter tableLay)
              (command "_.REGEN")
              (setq solidSS (ssget "_X" (list '(0 . "SOLID") (cons 8 tableLay) (cons 410 layoutName)))
                    textSS (ssget "_X" (list '(0 . "TEXT") (cons 8 tableLay) (cons 410 layoutName)))
                    lineSS (ssget "_X" (list '(0 . "LINE") (cons 8 tableLay) (cons 410 layoutName))))
              (setq vpOff (AS:pp-blank-table-viewport vpTabla))
              (if (and solidSS textSS lineSS
                       (>= (sslength textSS) (+ (* n 6) 12))
                       (>= (sslength lineSS) 10))
                (progn
                  (setq result T)
                  (princ (strcat "\n[TABLA PAPEL OK] " layoutName
                                 " | vertices=" (itoa n)
                                 " | textos=" (itoa (sslength textSS))
                                 " | escala=1/" (AS:fmt-scale sc)
                                 " | area afectacion=" (rtos (/ area 10000.0) 2 4)
                                 " Ha | area total del predio="
                                 (if *AS_PP_TOTAL_AREA_HA* (rtos *AS_PP_TOTAL_AREA_HA* 2 3) "--") " Ha.")))
                )
                (princ (strcat "\n[ERROR TABLA PAPEL] Tabla incompleta en " layoutName
                               " | SOLID=" (if solidSS (itoa (sslength solidSS)) "0")
                               " | TEXT=" (if textSS (itoa (sslength textSS)) "0")
                               " | LINE=" (if lineSS (itoa (sslength lineSS)) "0") "."))
            )
            (princ (strcat "\n[ERROR TABLA PAPEL] No se pudo confirmar PlotViewportsFirst=TRUE en " layoutName "."))
          )
        )
        (princ (strcat "\n[ERROR TABLA PAPEL] No se encontro viewport CUADROS utilizable en " layoutName "."))
      )
      (setq *AS_PP_TARGET_LAYOUT* oldTarget
            *AS_PP_MODEL_X1* oldX1 *AS_PP_MODEL_Y2* oldY2
            *AS_PP_MAP_SCALE* oldScale
            *AS_PP_PAPER_LEFT* oldLeft *AS_PP_PAPER_TOP* oldTop)
      (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    )
  )
  result
)

(defun AS:viewport-off-p (vpEnt / ed st)
  ;; DXF 68=0 confirma que el viewport esta apagado.
  (setq ed (if vpEnt (entget vpEnt) nil)
        st (if (and ed (assoc 68 ed)) (cdr (assoc 68 ed)) -1))
  (and ed (= st 0))
)

(defun AS:count-layout-entities-on-layer (layoutName layName typeFilter / ss)
  (setq ss
    (if (and layoutName layName typeFilter)
      (ssget "_X"
        (list (cons 0 typeFilter) (cons 8 layName) (cons 410 layoutName)))
      nil))
  (if ss (sslength ss) 0)
)

(defun AS:count-layout-table-entities (layoutName tableLay /)
  (AS:count-layout-entities-on-layer layoutName tableLay "TEXT,MTEXT,LINE,SOLID")
)

(defun AS:table-page-vertex-labels-ok (textSS pageNo pageSize rowCount /
                                       pageStart expected endNo i ed txt matches ok)
  ;; Cada hoja debe contener una sola etiqueta VERT. por cada numero del rango.
  ;; Los valores exactos en la primera columna no se confunden con coordenadas,
  ;; distancias o resumenes porque estos conservan formato decimal.
  (setq pageStart (* (1- pageNo) pageSize)
        expected (1+ pageStart)
        endNo (+ pageStart rowCount)
        ok (and textSS (> rowCount 0)))
  (while (and ok (<= expected endNo))
    (setq i 0 matches 0)
    (while (< i (sslength textSS))
      (setq ed (entget (ssname textSS i))
            txt (if (assoc 1 ed) (cdr (assoc 1 ed)) ""))
      (if (= txt (itoa expected))
        (setq matches (1+ matches)))
      (setq i (1+ i)))
    (if (/= matches 1) (setq ok nil))
    (setq expected (1+ expected)))
  ok
)

(defun AS:verify-giant-table-layouts (mapNames tableNames tableLay /
                                      nm vps vpTabla vpMain vpUbic
                                      textCount lineCount solidCount ok)
  ;; Contrato de salida:
  ;; - Ninguna lamina cartografica contiene una tabla ni un viewport CUADROS activo.
  ;; - Cada hoja T tiene un viewport principal apagado y localizador disponible,
  ;;   ademas de los objetos graficos de su tabla.
  (setq ok T)
  (if (or (null mapNames) (null tableNames))
    (progn
      (setq ok nil)
      (princ "\n[ERROR TABLAS GIGANTES] No se generaron laminas cartograficas o de coordenadas.")))
  (foreach nm mapNames
    (setq vps (AS:find-vps nm)
          vpTabla (nth 2 vps)
          textCount (AS:count-layout-table-entities nm tableLay))
    (if (or (> textCount 0) (null vpTabla) (not (AS:viewport-off-p vpTabla)))
      (progn
        (setq ok nil)
        (princ (strcat "\n[ERROR MAPA CON TABLA] " nm
                       " | entidades-tabla=" (itoa textCount)
                       " | viewport-CUADROS=" (if vpTabla
                         (if (AS:viewport-off-p vpTabla) "APAGADO" "ACTIVO")
                         "NO_ENCONTRADO") ".")))))
  (foreach nm tableNames
    (setq vps (AS:find-vps nm)
          vpMain (nth 0 vps)
          vpUbic (nth 1 vps)
          textCount (AS:count-layout-entities-on-layer nm tableLay "TEXT")
          lineCount (AS:count-layout-entities-on-layer nm tableLay "LINE")
          solidCount (AS:count-layout-entities-on-layer nm tableLay "SOLID"))
    (if (or (null vpMain) (null vpUbic)
            (not (AS:viewport-off-p vpMain))
            (< textCount 1) (< lineCount 1) (< solidCount 2))
      (progn
        (setq ok nil)
        (princ (strcat "\n[ERROR HOJA TABLA] " nm
                       " | textos=" (itoa textCount)
                       " | lineas=" (itoa lineCount)
                       " | fondos=" (itoa solidCount)
                       " | viewport-principal=" (if vpMain
                         (if (AS:viewport-off-p vpMain) "APAGADO" "ACTIVO")
                         "NO_ENCONTRADO")
                       " | localizador=" (if vpUbic "OK" "NO_ENCONTRADO") ".")))))
  (if ok
    (princ (strcat "\n[TABLAS GIGANTES VERIFICADAS] Mapas sin tabla="
                   (itoa (length mapNames)) " | hojas T independientes="
                   (itoa (length tableNames)) ".")))
  ok
)

(defun AS:rebuild-part-table-over-main (code sc pts tableLay layoutName vpMain pageNo pageSize /
                                        oldTab oldTarget oldX1 oldY2 oldScale oldLeft oldTop
                                        cleanPts n totalN j k rows pageRows rows1 rows2 half rowRec prev next d
                                        pageStart startVertex endVertex
                                        angleSecs angleSec angleSum angleTarget area perimeter
                                        ed p10 vpW vpH margin gap x1 x2 y1 y2 panelW
                                        box1 box2 orderOK solidSS textSS lineSS result
                                        oldFillHeight oldTextScale oldWidthFactor
                                        drawRes1 drawRes2 coverage1 coverage2
                                        widthCoverage1 widthCoverage2 widthCoverageTotal)
  ;; Lamina de tabla: usa el rectangulo fisico del viewport grande y distribuye
  ;; el rango de esta pagina en dos tablas consecutivas. En modo gigante tambien
  ;; se usa para intersecciones cortas, para mantener los mapas libres de tablas.
  (setq result nil cleanPts (AS:orient-cw (AS:clean-poly-pts pts *VERT_MIN_DIST*)))
  (if (and cleanPts (>= (length cleanPts) 3) tableLay layoutName vpMain)
    (progn
      (setq oldTab (getvar "CTAB")
            oldTarget *AS_PP_TARGET_LAYOUT*
            oldX1 *AS_PP_MODEL_X1* oldY2 *AS_PP_MODEL_Y2*
            oldScale *AS_PP_MAP_SCALE*
            oldLeft *AS_PP_PAPER_LEFT* oldTop *AS_PP_PAPER_TOP*
            n (length cleanPts) totalN (length cleanPts) rows nil pageRows nil rows1 nil rows2 nil
            pageNo (if (and (numberp pageNo) (> pageNo 0)) pageNo 1)
            pageSize (if (and (numberp pageSize) (> pageSize 1)) pageSize 48)
            pageStart (* (1- pageNo) pageSize)
            area (nth 4 (AS:poly-metrics cleanPts))
            perimeter 0.0 angleSecs nil angleSum 0
            angleTarget (* (- n 2) 648000)
            j 0)
      (while (< j n)
        (setq angleSecs (append angleSecs (list (AS:pp-angle-seconds cleanPts j)))
              j (1+ j)))
      (setq j 0)
      (while (< j n)
        (setq prev (nth j cleanPts)
              next (nth (if (= j (1- n)) 0 (1+ j)) cleanPts)
              d (AS:dist2d prev next)
              angleSec (if (= j (1- n)) (- angleTarget angleSum) (nth j angleSecs))
              angleSum (+ angleSum angleSec)
              rowRec (list (1+ j)
                           (if (= j (1- n)) 1 (+ j 2))
                           (AS:pp-seconds-dms angleSec)
                           (car prev) (cadr prev) d)
              rows (append rows (list rowRec))
              perimeter (+ perimeter d)
              j (1+ j)))
      ;; Recortar la lista a la pagina actual. Cada hoja contiene hasta 48
      ;; vertices: dos columnas de hasta 24 filas con altura de texto legible.
      (setq j 0 k 0)
      (foreach rowRec rows
        (if (and (>= k pageStart) (< k (+ pageStart pageSize)))
          (setq pageRows (append pageRows (list rowRec))))
        (setq k (1+ k)))
      (setq n (length pageRows)
            half (fix (/ n 2.0))
            j 0)
      (foreach rowRec pageRows
        (if (< j half)
          (setq rows1 (append rows1 (list rowRec)))
          (setq rows2 (append rows2 (list rowRec))))
        (setq j (1+ j)))
      ;; LAST devuelve directamente el ultimo registro; no aplicar CAR antes de NTH.
      ;; La forma anterior (nth 0 (car (last pageRows))) terminaba haciendo NTH sobre
      ;; el entero 48 en la primera pagina y producia: bad argument type: consp 48.
      (setq startVertex (if pageRows (nth 0 (car pageRows)) 0)
            endVertex (if pageRows (nth 0 (last pageRows)) 0))
      (princ (strcat "\n[TABLA REPARAR ETAPA] " layoutName
                     " | puntos=" (itoa totalN)
                     " | pagina=" (itoa pageNo)
                     " | registros=" (itoa (length pageRows))
                     " | rango=" (itoa startVertex) "-" (itoa endVertex)
                     " | bloques=" (itoa (length rows1)) "+" (itoa (length rows2)) "."))
      (setvar "CTAB" layoutName)
      (if (> (getvar "CVPORT") 1) (command "_.PSPACE"))
      (setq ed (entget vpMain)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed))
            margin 3.0
            gap 3.0)
      (if (and p10 (> vpW (+ (* 2.0 margin) gap 30.0))
               (> vpH (* 2.0 margin)) (> (length rows1) 0) (> (length rows2) 0))
        (progn
          (setq orderOK (AS:pp-set-paper-over-viewports layoutName))
          (if orderOK
            (progn
              (AS:clear-layer-on-layout tableLay layoutName)
              (AS:ensure-layer-ex tableLay 7 nil 1)
              ;; Las dos tablas de continuacion ocupan practicamente TODO el ancho
              ;; del viewport grande. El localizador y la leyenda estan en su zona
              ;; independiente del layout: no se reserva otro 26% dentro del VP.
              (setq x1 (+ (- (car p10) (* 0.5 vpW)) margin)
                    x2 (- (+ (car p10) (* 0.5 vpW)) margin)
                    y1 (+ (- (cadr p10) (* 0.5 vpH)) margin)
                    y2 (- (+ (cadr p10) (* 0.5 vpH)) margin)
                    panelW (/ (- (- x2 x1) gap) 2.0)
                    box1 (list x1 y1 (+ x1 panelW) y2)
                    box2 (list (+ x1 panelW gap) y1 x2 y2)
                    *AS_PP_TARGET_LAYOUT* layoutName
                    *AS_PP_MODEL_X1* 0.0 *AS_PP_MODEL_Y2* 0.0
                    *AS_PP_MAP_SCALE* 1.0
                    *AS_PP_PAPER_LEFT* 0.0 *AS_PP_PAPER_TOP* 0.0)
              ;; La continuacion utiliza el alto y casi todo el ancho del viewport.
              ;; La tipografia conserva el tamano aprobado; se amplian las celdas
              ;; de ANGULO, ESTE y NORTE. Tablas normales no cambian.
              (setq oldFillHeight *AS_PP_FILL_TABLE_HEIGHT*
                    oldTextScale *AS_PP_TABLE_TEXT_SCALE*
                    oldWidthFactor *AS_PP_TABLE_WIDTH_FACTOR*
                    *AS_PP_FILL_TABLE_HEIGHT* T
                    *AS_PP_TABLE_TEXT_SCALE* 1.25
                    *AS_PP_TABLE_WIDTH_FACTOR* 0.86)
              ;; Captura errores para restaurar siempre los controles temporales.
              (setq drawRes1
                      (vl-catch-all-apply 'AS:pp-draw-table
                        (list box1 1000.0 code rows1 area perimeter tableLay))
                    drawRes2
                      (vl-catch-all-apply 'AS:pp-draw-table
                        (list box2 1000.0 code rows2 area perimeter tableLay)))
              (setq *AS_PP_FILL_TABLE_HEIGHT* oldFillHeight
                    *AS_PP_TABLE_TEXT_SCALE* oldTextScale
                    *AS_PP_TABLE_WIDTH_FACTOR* oldWidthFactor)
              (if (or (vl-catch-all-error-p drawRes1)
                      (vl-catch-all-error-p drawRes2)
                      (not (and (listp drawRes1) (= (length drawRes1) 4)
                                (listp drawRes2) (= (length drawRes2) 4))))
                (princ (strcat "\n[ERROR TABLA CONTINUACION] Fallo al dibujar los dos cuadros en " layoutName "."))
                (progn
                  (command "_.REGEN")
                  (setq coverage1 (/ (- (nth 3 drawRes1) (nth 1 drawRes1)) (max 1e-9 vpH))
                        coverage2 (/ (- (nth 3 drawRes2) (nth 1 drawRes2)) (max 1e-9 vpH))
                        widthCoverage1 (/ (- (nth 2 drawRes1) (nth 0 drawRes1)) (max 1e-9 vpW))
                        widthCoverage2 (/ (- (nth 2 drawRes2) (nth 0 drawRes2)) (max 1e-9 vpW))
                        widthCoverageTotal (+ widthCoverage1 widthCoverage2 (/ gap (max 1e-9 vpW)))
                        solidSS (ssget "_X" (list '(0 . "SOLID") (cons 8 tableLay) (cons 410 layoutName)))
                        textSS  (ssget "_X" (list '(0 . "TEXT") (cons 8 tableLay) (cons 410 layoutName)))
                        lineSS  (ssget "_X" (list '(0 . "LINE") (cons 8 tableLay) (cons 410 layoutName))))
                  (if (and solidSS (= (sslength solidSS) 2)
                           textSS (= (sslength textSS) (+ 28 (* n 6)))
                           lineSS (= (sslength lineSS) (+ n 30))
                           (AS:table-page-vertex-labels-ok textSS pageNo pageSize n)
                           (>= coverage1 0.90) (>= coverage2 0.90)
                           (>= widthCoverage1 0.40) (>= widthCoverage2 0.40)
                           (>= widthCoverageTotal 0.90))
                    (progn
                      (setq result T)
                      (princ (strcat "\n[TABLA CONTINUACION OK] " layoutName
                                     " | vertices totales=" (itoa totalN)
                                     " | hoja=" (itoa pageNo) "/" (itoa (AS:ceil-positive (/ (float totalN) pageSize)) )
                                     " | rango=" (itoa startVertex) "-" (itoa endVertex)
                                     " | bloques=" (itoa (length rows1)) "+" (itoa (length rows2))
                                     " | alto VP=" (rtos (* 100.0 (min coverage1 coverage2)) 2 1) "%"
                                     " | ancho total VP=" (rtos (* 100.0 widthCoverageTotal) 2 1) "%"
                                     " | textos=" (itoa (sslength textSS))
                                   " | numeracion-unica=SI.")))
                    (princ (strcat "\n[ERROR TABLA CONTINUACION] Tabla incompleta/compacta en " layoutName
                                   " | alto1=" (rtos (* 100.0 coverage1) 2 1) "%"
                                   " | alto2=" (rtos (* 100.0 coverage2) 2 1) "%"
                                   " | ancho1=" (rtos (* 100.0 widthCoverage1) 2 1) "%"
                                   " | ancho2=" (rtos (* 100.0 widthCoverage2) 2 1) "%"
                                   " | ancho total=" (rtos (* 100.0 widthCoverageTotal) 2 1) "%"
                                   " | SOLID=" (if solidSS (itoa (sslength solidSS)) "0")
                                   " (esperados 2) | TEXT=" (if textSS (itoa (sslength textSS)) "0")
                                   " (esperados " (itoa (+ 28 (* n 6))) ") | LINE="
                                   (if lineSS (itoa (sslength lineSS)) "0")
                                   " (esperadas " (itoa (+ n 30)) ") | rango-unico="
                                   (if (and textSS (AS:table-page-vertex-labels-ok textSS pageNo pageSize n)) "SI" "NO") "."))
                ))
            ))
            (princ (strcat "\n[ERROR TABLA CONTINUACION] No se pudo verificar el orden de trazado en " layoutName "."))
          )
        )
        (princ (strcat "\n[ERROR TABLA CONTINUACION] Viewport grande no utilizable en " layoutName "."))
      )
      (setq *AS_PP_TARGET_LAYOUT* oldTarget
            *AS_PP_MODEL_X1* oldX1 *AS_PP_MODEL_Y2* oldY2
            *AS_PP_MAP_SCALE* oldScale
            *AS_PP_PAPER_LEFT* oldLeft *AS_PP_PAPER_TOP* oldTop)
      (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    )
  )
  result
)

(defun AS:apply-sector-to-layout-CORE(layName rec labelIdx polys
                                  polyLay hatchLay vertLay rectLay clearBefore /
                                  code geom minx miny maxx maxy status afectEnts
                                  cx cy pw ph vps vpMain vpUbic vpTabla
                                  edMain vpW vpH sc viewH mainViewW maxDims maxPartW maxPartH
                                  edTab tbW tbH rectW rectH gap rx1 ry1 rx2 ry2
                                  tbCx tbCy rectBox edUbic uH uViewH mlCount mlUbicCount)
  (setq code (cdr (assoc "CODIGO" rec)))
  (setq geom (AS:geom-for-code code labelIdx polys
                               (cdr (assoc "AREA_AFECT" rec))
                               (cdr (assoc "AREA_TOTAL" rec))))
  (if (null geom)
    nil
    (progn
      (setq minx (nth 0 geom) miny (nth 1 geom)
            maxx (nth 2 geom) maxy (nth 3 geom)
            status (nth 4 geom)
            afectEnts (nth 5 geom)
            cx (* 0.5 (+ minx maxx))
            cy (* 0.5 (+ miny maxy))
            pw (- maxx minx)
            ph (- maxy miny))

      ;; Pre-crear capas FULLPP si faltan para que VPLAYER las aisle correctamente
      (AS:ensure-fullpp-layers)

      (setvar "CTAB" layName)
      (command "_.PSPACE")
      (command "_.ZOOM" "_E")

      (setq vps (AS:find-vps layName)
            vpMain  (nth 0 vps)
            vpUbic  (nth 1 vps)
            vpTabla (nth 2 vps))

      (if vpMain
        (progn
          (setq edMain (entget vpMain)
                vpW (cdr (assoc 40 edMain))
                vpH (cdr (assoc 41 edMain))
                maxDims (AS:component-max-dims afectEnts)
                maxPartW (car maxDims)
                maxPartH (cadr maxDims)
                sc (AS:pick-scale (if (> maxPartW 0.0) maxPartW pw)
                                  (if (> maxPartH 0.0) maxPartH ph) vpW vpH)
                viewH (* vpH (/ sc 1000.0))
                mainViewW (* vpW (/ sc 1000.0)))

          ;; Tamano y posicion del rectangulo guia en Espacio Modelo (a la derecha de vpMain)
          (if vpTabla
            (setq edTab (entget vpTabla)
                  tbW (cdr (assoc 40 edTab))
                  tbH (cdr (assoc 41 edTab)))
            (setq tbW *TABLA_ANCHO_MM*
                  tbH *TABLA_ALTO_MM*)
          )
          (setq rectW (* tbW (/ sc 1000.0))
                rectH (* tbH (/ sc 1000.0))
                gap   (max 4.0 (* 0.12 mainViewW))
                rx1   (+ cx (* 0.5 mainViewW) gap)
                ry1   (- cy (* 0.5 rectH))
                rx2   (+ rx1 rectW)
                ry2   (+ ry1 rectH)
                tbCx  (* 0.5 (+ rx1 rx2))
                tbCy  cy
                rectBox (list rx1 ry1 rx2 ry2))

          ;; Guardar estado para IR_FULLPP y AJUSTAR_FULLPP
          (setq *AS_LAST_LAYOUT*  layName
                *AS_LAST_CODE*    code
                *AS_LAST_SCALE*   sc
                *AS_LAST_POLYBOX* (list minx miny maxx maxy)
                *AS_LAST_RECTBOX* rectBox)

          ;; Limpiar capas destino si corresponde y dibujar en Modelo
          (if clearBefore
            (progn
              (AS:clear-layer polyLay)
              (if (/= (strcase hatchLay) (strcase polyLay))
                (AS:clear-layer hatchLay)
              )
              (if (and (/= (strcase vertLay) (strcase polyLay))
                       (/= (strcase vertLay) (strcase hatchLay)))
                (AS:clear-layer vertLay)
              )
              (if (and rectLay (/= rectLay "")
                       (/= (strcase rectLay) (strcase polyLay)))
                (AS:clear-layer rectLay)
              )
            )
          )
          ;; FILLMODE=1 es imprescindible para que el HATCH SOLID gris se vea y plotee.
          (setvar "FILLMODE" 1)
          (AS:draw-sector-graphics afectEnts sc polyLay hatchLay vertLay rectLay rectBox)

          ;; 1. Encuadrar y aislar Viewport Principal (vpMain)
          (setvar "CTAB" layName)
          (AS:set-vp-view vpMain cx cy viewH 'KEEP)
          (AS:set-vp-only-layers vpMain (AS:build-keep-layers-map polyLay hatchLay vertLay))
          ;; El MLeader principal se actualiza despues de dibujar las etiquetas de
          ;; grilla en Papel, para que la deteccion de colisiones disponga de sus cajas.

          ;; 2. Encuadrar Viewport de Ubicacion (1/25,000)
          (if vpUbic
            (progn
              (setq edUbic (entget vpUbic)
                    uH (cdr (assoc 41 edUbic))
                    uViewH (* uH (/ *ESCALA_UBIC* 1000.0)))
              (AS:set-vp-view vpUbic cx cy uViewH 'KEEP)
              ;; Actualizar tambien la Multileader que esta SOBRE el viewport pequeno.
              ;; Sus puntas usan la transformacion especifica de vpUbic.
              (setq mlUbicCount
                (AS:update-sector-ubic-mleader layName vpUbic *AS_LAST_HATCH_POLYS*
                                               (cdr (assoc "SECTOR" rec)) code))
              (AS:vp-freeze-layers vpUbic
                (append *CAPAS_UBIC_OCULTAS*
                  (list *AS_LAST_VERT_LAYER* *AS_LAST_DIST_LAYER*
                        *AS_LAST_TABLE_LAYER* *AS_LAST_GRID_LAYER*)))
            )
          )

          ;; La capa CUADROS contiene marcos de viewports, no geometria imprimible.
          (AS:ensure-layer-ex *CAPA_VP_TABLA_ALT* *CUADRO_COLOR_ACI* nil 0)
          (AS:ensure-layer-ex *CAPA_VP_TABLA* *CUADRO_COLOR_ACI* nil 0)
          ;; 3. Encuadrar y aislar Viewport del Cuadro de Datos Tecnicos (vpTabla)
          (if (and vpTabla *MOSTRAR_CUADRO_GUIA*)
            (progn
              (AS:set-vp-view vpTabla tbCx tbCy rectH *BLOQUEAR_VP_TABLA*)
              (AS:set-vp-only-layers vpTabla (AS:build-keep-layers-table rectLay))
            )
          )

          ;; 3b. Grilla de coordenadas (Espacio Papel) sobre vpMain
          (if (and *GRILLA_ACTIVA* (not *AS_BATCH_ACTIVO*))
            (progn
              (setvar "CTAB" layName)
              (command "_.PSPACE")
              (AS:draw-grid layName vpMain cx cy)
            )
          )

          ;; Ahora las etiquetas GRILLA_COORD ya existen en Papel: el MLeader
          ;; puede evitar tanto sus cajas como las areas hatch, moviendose solo en Y.
          (setq mlCount (AS:update-sector-red-mleader layName vpMain *AS_LAST_HATCH_POLYS* code))

          ;; 4. Actualizar membrete y textos sueltos
          (AS:update-membrete layName rec)
          (AS:update-loose-texts layName rec sc)
          (command "_.PSPACE")
          (command "_.ZOOM" "_E")
          (if (not *AS_BATCH_ACTIVO*) (command "_.REGENALL"))
          (list sc status (if vpTabla T nil))
        )
        (list 0.0 "ERROR_SIN_VIEWPORT" nil)
      )
    )
  )
)

(defun AS:unique-pdf-path (dir baseName / p n)
  (setq p (strcat dir baseName ".pdf") n 2)
  (while (findfile p)
    (setq p (strcat dir baseName "_" (itoa n) ".pdf")
          n (1+ n))
  )
  p
)

(defun AS:pp-set-paper-over-viewports-core (layoutName / acad doc lays lo res check)
  ;; El mapa del viewport debe trazarse primero y la mascara/tabla de Papel al final.
  ;; PlotViewportsFirst=T significa viewports primero, entidades de Papel al final.
  (vl-load-com)
  (setq acad (vlax-get-acad-object)
        doc (vla-get-ActiveDocument acad)
        lays (vla-get-Layouts doc)
        lo (vla-Item lays layoutName)
        res (vl-catch-all-apply 'vlax-put-property
               (list lo 'PlotViewportsFirst :vlax-true)))
  (if (not (vl-catch-all-error-p res))
    (progn
      (setq check (vl-catch-all-apply 'vlax-get-property (list lo 'PlotViewportsFirst)))
      (and (not (vl-catch-all-error-p check)) (= check :vlax-true))
    )
    nil
  )
)
(defun AS:pp-set-paper-over-viewports (layoutName / res ok)
  ;; FBOUNDP no forma parte de AutoLISP y provocaba el error que interrumpia
  ;; PROBAR_SECTOR antes de ajustar/apagar CUADROS y dibujar la tabla en Papel.
  ;; vl-load-com carga las funciones ActiveX utilizadas por el modulo.
  (if (and layoutName (/= layoutName ""))
    (progn
      (vl-load-com)
      (setq res (vl-catch-all-apply 'AS:pp-set-paper-over-viewports-core
                   (list layoutName)))
      (if (vl-catch-all-error-p res)
        (progn
          (princ (strcat "\n[ERROR ORDEN PAPEL] "
                         (vl-catch-all-error-message res)))
          nil
        )
        (progn
          (setq ok (= res T))
          (if ok
            (princ "\n[OK ORDEN PAPEL] Viewports primero; mascara y tabla de Papel al final.")
            (princ "\n[ERROR ORDEN PAPEL] AutoCAD no confirmo PlotViewportsFirst=TRUE.")
          )
          ok
        )
      )
    )
    nil
  )
)

(defun AS:find-pc3-fullpath (pc3Name / acad prefs files pcDirs dirs dir lastCh candidate found)
  ;; Busca el PC3 en Printer Configuration Search Path de AutoCAD.
  (vl-load-com)
  (setq found nil acad (vlax-get-acad-object)
        prefs (vl-catch-all-apply 'vla-get-Preferences (list acad)))
  (if (not (vl-catch-all-error-p prefs))
    (progn
      (setq files (vl-catch-all-apply 'vla-get-Files (list prefs)))
      (if (not (vl-catch-all-error-p files))
        (progn
          (setq pcDirs (vl-catch-all-apply 'vla-get-PrinterConfigPath (list files)))
          (if (not (vl-catch-all-error-p pcDirs))
            (foreach dir (AS:split-char pcDirs ";")
              (if (and (null found) (/= (AS:trim dir) ""))
                (progn
                  (setq dir (AS:trim dir)
                        lastCh (substr dir (strlen dir) 1)
                        candidate (strcat dir
                          (if (member lastCh '("\\" "/")) "" "\\") pc3Name))
                  (if (findfile candidate) (setq found (findfile candidate)))
                )
              )
            )
          )
        )
      )
    )
  )
  (if (null found) (setq found (findfile pc3Name)))
  found
)

(defun AS:force-a3-layout (layName / acad doc lo current cfgRes res arr names best item rank bestRank setRes check cfgNow cfgOK)
  ;; Busca un medio A3 real dentro del PC3 del layout; no inventa nombres de papel.
  (if (not *A3_FORZAR*)
    T
    (progn
      (vl-load-com)
      (setvar "CTAB" layName)
      (setq acad (vlax-get-acad-object)
            doc (vla-get-ActiveDocument acad)
            lo (vla-get-ActiveLayout doc)
            cfgNow (vl-catch-all-apply 'vlax-get-property (list lo 'ConfigName))
            cfgOK T)
      (if (or (vl-catch-all-error-p cfgNow)
              (/= (strcase cfgNow) (strcase *PLOTTER_PDF*)))
        (progn
          (setq cfgRes (vl-catch-all-apply 'vlax-put-property (list lo 'ConfigName *PLOTTER_PDF*)))
          (if (not (vl-catch-all-error-p cfgRes))
            (vl-catch-all-apply 'vla-RefreshPlotDeviceInfo (list lo))
          )
        )
      )
      (setq cfgNow (vl-catch-all-apply 'vlax-get-property (list lo 'ConfigName)))
      (if (or (vl-catch-all-error-p cfgNow)
              (/= (strcase cfgNow) (strcase *PLOTTER_PDF*)))
        (progn
          (princ (strcat "\n[ERROR A3] No se pudo fijar el dispositivo " *PLOTTER_PDF* " en " layName "."))
          (setq cfgOK nil)
        )
      )
      (setq current (vl-catch-all-apply 'vlax-get-property (list lo 'CanonicalMediaName))
            current (if (vl-catch-all-error-p current) "" current)
            res (vl-catch-all-apply 'vlax-invoke-method (list lo 'GetCanonicalMediaNames))
            names nil best nil bestRank 999)
      (if (and cfgOK (not (vl-catch-all-error-p res)))
        (progn
          (setq arr (if (= (type res) 'VARIANT) (vlax-variant-value res) res))
          (if (= (type arr) 'SAFEARRAY)
            (setq names (vlax-safearray->list arr))
          )
        )
      )
      (if (and cfgOK (= (type current) 'STR) (vl-string-search "A3" (strcase current)))
        (setq best current bestRank 0)
      )
      (foreach item names
        (if (and (= (type item) 'STR) (vl-string-search "A3" (strcase item)))
          (progn
            (setq rank 10)
            (if (vl-string-search (strcase *A3_MEDIA_PREFERIDA*) (strcase item))
              (setq rank 1)
            )
            (if (vl-string-search "FULL_BLEED" (strcase item))
              (setq rank (+ rank 2))
            )
            (if (< rank bestRank) (setq best item bestRank rank))
          )
        )
      )
      (if (and cfgOK best)
        (progn
          (setq setRes (vl-catch-all-apply 'vlax-put-property (list lo 'CanonicalMediaName best)))
          (if (not (vl-catch-all-error-p setRes))
            (progn
              (vl-catch-all-apply 'vla-RefreshPlotDeviceInfo (list lo))
              (setq check (vl-catch-all-apply 'vlax-get-property (list lo 'CanonicalMediaName)))
              (if (and (not (vl-catch-all-error-p check))
                       (vl-string-search "A3" (strcase check)))
                (progn
                  (princ (strcat "\n[FORMATO A3] " layName " -> " check))
                  T
                )
                (progn (princ (strcat "\n[ERROR A3] AutoCAD no confirmo A3 en " layName ".")) nil)
              )
            )
            (progn
              (princ (strcat "\n[ERROR A3] No se pudo asignar el medio A3 a " layName "."))
              nil
            )
          )
        )
        (progn
          (princ (strcat "\n[ERROR A3] El PC3 del layout " layName
                         " no ofrece ningun medio A3. Revisa DWG To PDF.pc3."))
          nil
        )
      )
    )
  )
)

(defun AS:plot-layout-pdf-core (layName pdfPath / acad doc lo activeName cfgName
                                plotObj pc3Path res fileSize delRes configOK plotTrue vres)
  ;; Solo se permite imprimir cuando el layout activo coincide con el solicitado.
  (setvar "CTAB" layName)
  (setq acad (vlax-get-acad-object)
        doc (vla-get-ActiveDocument acad)
        lo (vla-get-ActiveLayout doc)
        activeName (vla-get-Name lo))
  (if (/= (strcase activeName) (strcase layName))
    (progn
      (princ (strcat "\n[ERROR PDF] Layout solicitado=" layName
                     "; layout activo=" activeName ". Se cancela para no imprimir la plantilla."))
      nil
    )
    (if (not (AS:force-a3-layout layName))
      nil
      (progn
      (setq pc3Path (AS:find-pc3-fullpath *PLOTTER_PDF*)
            cfgName (vla-get-ConfigName lo)
            configOK T)
      (if pc3Path
        (princ (strcat "\n[PDF ACTIVEX] PC3: " pc3Path))
        (progn
          ;; Si no se resolvio la ruta, el layout debe tener/asignar el PC3 PDF.
          (if (/= (strcase cfgName) (strcase *PLOTTER_PDF*))
            (progn
              (vl-catch-all-apply 'vla-RefreshPlotDeviceInfo (list lo))
              (setq res (vl-catch-all-apply 'vla-put-ConfigName (list lo *PLOTTER_PDF*)))
              (if (vl-catch-all-error-p res)
                (progn
                  (setq configOK nil)
                  (princ (strcat "\n[ERROR PDF] No se pudo asignar PC3: "
                                 (vl-catch-all-error-message res)))
                )
                (progn
                  (vl-catch-all-apply 'vla-RefreshPlotDeviceInfo (list lo))
                  (setq cfgName (vla-get-ConfigName lo))
                  (if (/= (strcase cfgName) (strcase *PLOTTER_PDF*))
                    (setq configOK nil)
                  )
                )
              )
            )
          )
        )
      )
      (if (findfile pdfPath)
        (progn
          (setq delRes (vl-catch-all-apply 'vl-file-delete (list pdfPath)))
          (if (findfile pdfPath)
            (setq delRes nil)
            (setq delRes T)
          )
        )
        (setq delRes T)
      )
      (if (not configOK)
        (progn
          (princ "\n[ERROR PDF] No se pudo confirmar DWG To PDF.pc3; no se imprimio con otro dispositivo.")
          nil
        )
        (if (not delRes)
          (progn (princ (strcat "\n[ERROR PDF] No se pudo reemplazar: " pdfPath)) nil)
          (progn
          ;; PlotToFile sin SetLayoutsToPlot imprime exclusivamente ActiveLayout.
          (vl-catch-all-apply 'vla-Regen (list doc 1))
          (setq plotObj (vla-get-Plot doc))
          (princ (strcat "\n[PDF ACTIVEX] Imprimiendo unicamente: " activeName))
          (if pc3Path
            (setq res (vl-catch-all-apply 'vla-PlotToFile
                         (list plotObj pdfPath pc3Path)))
            (setq res (vl-catch-all-apply 'vla-PlotToFile
                         (list plotObj pdfPath)))
          )
          (if (vl-catch-all-error-p res)
            (progn
              (princ (strcat "\n[ERROR PDF ACTIVEX] "
                             (vl-catch-all-error-message res)))
              (if (findfile pdfPath)
                (vl-catch-all-apply 'vl-file-delete (list pdfPath)))
              nil
            )
            (progn
              (setq fileSize (if (findfile pdfPath) (vl-file-size pdfPath) 0)
                    vres (if (= (type res) 'VARIANT)
                           (vl-catch-all-apply 'vlax-variant-value (list res))
                           res)
                    plotTrue (or (eq vres :vlax-true) (eq vres T) (equal vres 1) (equal vres -1)))
              (if (and plotTrue (> fileSize 500))
                (progn
                  (princ (strcat "\n[PDF OK] " activeName " -> " pdfPath
                                 " (" (itoa fileSize) " bytes)"))
                  T
                )
                (progn
                  (princ (strcat "\n[ERROR PDF] ActiveX no confirmo un PDF valido para " activeName
                               "; retorno=" (vl-princ-to-string vres)
                               "; bytes=" (itoa fileSize)))
                  (if (findfile pdfPath)
                    (vl-catch-all-apply 'vl-file-delete (list pdfPath)))
                  nil
                )
              )
            )
          )
          )
        )
      )
    )
  )
)
  )

(defun AS:plot-layout-pdf (layName pdfPath / orderOK oldBg result)
  ;; ActiveX evita el -PLOT interactivo, que puede cambiar de prompts y dejar
  ;; respuestas pendientes. Un error de impresion se captura sin abortar AUTO_TODO.
  (setq orderOK (AS:pp-set-paper-over-viewports layName))
  (if (not orderOK)
    (progn
      (princ (strcat "\n[PDF CANCELADO] No se pudo configurar el orden de papel en " layName "."))
      nil
    )
    (progn
      (setq oldBg (getvar "BACKGROUNDPLOT"))
      (vl-load-com)
      (setvar "BACKGROUNDPLOT" 0)
      (setq result (vl-catch-all-apply 'AS:plot-layout-pdf-core (list layName pdfPath)))
      (setvar "BACKGROUNDPLOT" oldBg)
      (if (vl-catch-all-error-p result)
        (progn
          (princ (strcat "\n[ERROR PDF ACTIVEX] "
                         (vl-catch-all-error-message result)))
          nil
        )
        result
      )
    )
  )
)
;; Determina (layName sc polyBox rectBox) desde la pestana activa o memoria
(defun AS:resolve-active-sector (/ curTab targetLay vps vpMain edM sc
                                   polyLay rectLay pBox rBox polyUsed)
  (setq curTab (getvar "CTAB")
        targetLay nil sc nil pBox nil rBox nil polyUsed nil)
  (if (/= (strcase curTab) "MODEL")
    (setq targetLay curTab)
    (if (and *AS_LAST_LAYOUT* (AS:layout-exists-p *AS_LAST_LAYOUT*))
      (setq targetLay *AS_LAST_LAYOUT*)
    )
  )
  (if targetLay
    (progn
      (setq vps (AS:find-vps targetLay)
            vpMain (nth 0 vps))
      (if vpMain
        (progn
          (setq edM (entget vpMain))
          (if (and (cdr (assoc 41 edM)) (> (cdr (assoc 41 edM)) 0.0) (cdr (assoc 45 edM)))
            (setq sc (/ (* (cdr (assoc 45 edM)) 1000.0) (cdr (assoc 41 edM))))
          )
        )
      )
      ;; Buscar primero capas especificas del layout (GENERAR_LAYOUTS), luego temporales (PROBAR_SECTOR)
      (setq polyLay (strcat "AUTO_SEC_" targetLay "_POLY")
            rectLay (strcat "AUTO_SEC_" targetLay "_CUADRO")
            pBox (AS:layer-poly-bbox polyLay)
            rBox (AS:layer-poly-bbox rectLay))
      (if pBox (setq polyUsed polyLay))
      (if (null pBox)
        (progn
          (setq pBox (AS:layer-poly-bbox *CAPA_POLY2D*))
          (if pBox (setq polyUsed *CAPA_POLY2D*))
        )
      )
      (if (null rBox) (setq rBox (AS:layer-poly-bbox *CAPA_CUADRO_GUIA*)))
    )
  )
  (if (null sc)   (setq sc *AS_LAST_SCALE*))
  (if (null pBox) (setq pBox *AS_LAST_POLYBOX*))
  (if (null rBox) (setq rBox *AS_LAST_RECTBOX*))
  (list targetLay sc pBox rBox polyUsed)
)


;; =====================================================================
;; COMANDO 0: MARCAR_CUADRO_TABLA (1 sola vez en la plantilla)
;; =====================================================================

(defun c:MARCAR_CUADRO_TABLA (/ *error* oldErr oldCmd oldOsm oldLay oldCtab
                                ssOld i n p1 p2 newVp ed w h)
  (setq oldErr  *error*
        oldCmd  (getvar "CMDECHO")
        oldOsm  (getvar "OSMODE")
        oldLay  (getvar "CLAYER")
        oldCtab (getvar "CTAB"))

  (defun *error* (msg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en MARCAR_CUADRO_TABLA: " msg))
    )
    (princ)
  )

  (if (not (AS:layout-exists-p *LAYOUT_BASE*))
    (princ (strcat "\nERROR: No existe el layout plantilla '" *LAYOUT_BASE* "'."))
    (progn
      (setvar "CMDECHO" 0)
      (setvar "CTAB" *LAYOUT_BASE*)
      (command "_.PSPACE")
      (command "_.ZOOM" "_E")
      (AS:ensure-layer-ex *CAPA_VP_TABLA* *CUADRO_COLOR_ACI* nil 0)
      (princ (strcat "\n[MARCAR_CUADRO_TABLA] Plantilla activa: " *LAYOUT_BASE*))
      (princ "\nHaz 2 clics marcando el espacio donde ira el Cuadro de Datos Tecnicos:")
      (setq p1 (getpoint "\nEsquina 1 del cuadro de tabla: "))
      (if p1
        (progn
          (setq p2 (getcorner p1 "\nEsquina opuesta del cuadro de tabla: "))
          (if p2
            (progn
              (setq ssOld (ssget "_X" (list '(0 . "VIEWPORT")
                                            (cons 8 *CAPA_VP_TABLA*)
                                            (cons 410 *LAYOUT_BASE*))))
              (if ssOld
                (progn
                  (setq i 0 n (sslength ssOld))
                  (while (< i n)
                    (entdel (ssname ssOld i))
                    (setq i (1+ i))
                  )
                )
              )
              (setvar "CLAYER" *CAPA_VP_TABLA*)
              (setvar "OSMODE" 0)
              (command "_.MVIEW" p1 p2)
              (setq newVp (entlast))
              (if (and newVp (= (cdr (assoc 0 (entget newVp))) "VIEWPORT"))
                (progn
                  (setq ed (entget newVp)
                        w  (cdr (assoc 40 ed))
                        h  (cdr (assoc 41 ed)))
                  (princ (strcat "\n[OK] Viewport de tabla creado en '" *LAYOUT_BASE*
                                 "' (capa " *CAPA_VP_TABLA* ", no imprimible)."
                                 "\nTamano: " (rtos w 2 1) " x " (rtos h 2 1) " mm."
                                 "\nAhora guarda el DWG o corre PROBAR_SECTOR."))
                )
                (princ "\n[ERROR] No se pudo crear el viewport de tabla.")
              )
            )
          )
        )
      )
    )
  )
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 1: PROBAR_SECTOR (PRUEBA RAPIDA DE 1 SOLO SECTOR)
;; =====================================================================

(defun c:PROBAR_SECTOR (/ *error* oldErr oldCmd oldOsm oldCtab
                          csvPath rows idxNum targetRec inp
                          labelIdx polys code newLay res ppOK)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE")
        oldCtab (getvar "CTAB"))

  (defun *error* (msg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en PROBAR_SECTOR: " msg))
    )
    (princ)
  )

  (if (not (AS:layout-exists-p *LAYOUT_BASE*))
    (princ (strcat "\nERROR: No existe el layout plantilla '" *LAYOUT_BASE* "' en este dibujo."))
    (progn
      (setq csvPath (AS:get-csv-path))
      (if (null csvPath)
        (princ "\nCancelado: no se selecciono el CSV.")
        (progn
          (setq rows (AS:read-csv csvPath))
          (princ (strcat "\nCSV cargado: " (itoa (length rows)) " sectores."))
          (setq inp (getstring T "\nIngresa numero de fila (1-101) o CODIGO exacto [Enter = fila 2]: "))
          (setq inp (AS:trim inp))
          (if (= inp "") (setq inp "2"))
          (setq targetRec nil)
          (if (and (AS:digits-only-p inp) (> (atoi inp) 0))
            (progn
              (setq idxNum (1- (atoi inp)))
              (if (and (>= idxNum 0) (< idxNum (length rows)))
                (setq targetRec (nth idxNum rows))
              )
            )
            (foreach r rows
              (if (= (strcase (cdr (assoc "CODIGO" r))) (strcase inp))
                (setq targetRec r)
              )
            )
          )
          (if (null targetRec)
            (princ "\nNo se encontro ese sector en el CSV.")
            (progn
              (setvar "CMDECHO" 0)
              (setvar "OSMODE" 0)
              (princ "\nIndexando etiquetas y poligonos del Modelo...")
              (setq labelIdx (AS:index-labels)
                    polys (AS:index-polys)
                    code (cdr (assoc "CODIGO" targetRec))
                    newLay code
                    *AS_LAST_VERT_LAYER* (strcat "AUTO_SEC_" code "_ANOT_VERT")
                    *AS_LAST_DIST_LAYER* (strcat "AUTO_SEC_" code "_ANOT_DIST")
                    *AS_LAST_TABLE_LAYER* (strcat "AUTO_SEC_" code "_ANOT_TABLA")
                    *AS_LAST_GRID_LAYER* (strcat "AUTO_SEC_" code "_GRILLA"))
              (AS:ensure-layer-ex *AS_LAST_VERT_LAYER* 7 nil 1)
              (AS:ensure-layer-ex *AS_LAST_DIST_LAYER* 7 nil 1)
              (AS:ensure-layer-ex *AS_LAST_TABLE_LAYER* 7 nil 1)
              (AS:ensure-layer-ex *AS_LAST_GRID_LAYER* 8 nil 1)
              (if (not (AS:layout-exists-p newLay))
                (command "_.LAYOUT" "_C" *LAYOUT_BASE* newLay)
              )
              (setq res (AS:apply-sector-to-layout
                          newLay targetRec labelIdx polys
                          *CAPA_POLY2D* *CAPA_HATCH* *CAPA_VERTICES* *CAPA_CUADRO_GUIA* T))
              (if res
                (progn
                  (princ (strcat "\nLISTO! Layout '" newLay "' generado a escala 1/"
                                 (AS:fmt-scale (nth 0 res)) " [" (nth 1 res) "]."
                                 "\nPolilinea 2D verde en " *CAPA_POLY2D*
                                 " | Hatch gris #939598 en " *CAPA_HATCH*
                                 " | Cuadro guia en " *CAPA_CUADRO_GUIA* "."))
                  (setq ppOK (AS:generate-custom-fullpp code (nth 0 res)
                                                       *CAPA_POLY2D* *CAPA_HATCH* *CAPA_VERTICES*
                                                       *AS_LAST_RECTBOX* *CAPA_CUADRO_GUIA*))
                  (if ppOK
                    (AS:print-fullpp-guide code (nth 0 res) (nth 2 res))
                    (princ "\n[PROBAR_SECTOR] FULLPP no quedo verificado. No exportes este PDF ni ejecutes AUTO_TODO aun.")
                  )
                )
                (princ (strcat "\nAVISO: El codigo '" code "' no existe en la capa " *CAPA_ETIQUETAS* "."))
              )
            )
          )
        )
      )
    )
  )
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 2: IR_FULLPP (Salta a Modelo centrado en lote + cuadro guia)
;; =====================================================================

(defun c:IR_FULLPP (/ *error* oldErr oldCmd info targetLay sc pBox rBox
                      x1 y1 x2 y2 pad)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO"))

  (defun *error* (msg)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en IR_FULLPP: " msg))
    )
    (princ)
  )

  (setvar "CMDECHO" 0)
  (setq info (AS:resolve-active-sector)
        targetLay (nth 0 info)
        sc        (nth 1 info)
        pBox      (nth 2 info)
        rBox      (nth 3 info))

  (cond
    ((and pBox rBox)
      (setq x1 (min (nth 0 pBox) (nth 0 rBox))
            y1 (min (nth 1 pBox) (nth 1 rBox))
            x2 (max (nth 2 pBox) (nth 2 rBox))
            y2 (max (nth 3 pBox) (nth 3 rBox)))
    )
    (pBox
      (setq x1 (nth 0 pBox) y1 (nth 1 pBox) x2 (nth 2 pBox) y2 (nth 3 pBox))
    )
    (T (setq x1 nil))
  )

  (if (null x1)
    (princ "\n[AVISO] Primero ejecuta PROBAR_SECTOR o parate en un layout generado.")
    (progn
      ;; Recordar el layout activo para que AJUSTAR_FULLPP sepa a donde volver
      (if targetLay (setq *AS_LAST_LAYOUT* targetLay))
      (if sc        (setq *AS_LAST_SCALE* sc))
      (if pBox      (setq *AS_LAST_POLYBOX* pBox))
      (if rBox      (setq *AS_LAST_RECTBOX* rBox))

      (setq pad (max 2.0 (* 0.12 (max (- x2 x1) (- y2 y1)))))
      (setvar "CTAB" "Model")
      (command "_.ZOOM" "_W" (list (- x1 pad) (- y1 pad) 0.0)
                             (list (+ x2 pad) (+ y2 pad) 0.0))
      (princ (strcat "\n[IR_FULLPP] Centrado en Modelo"
                     (if targetLay (strcat " (Sector " targetLay ")") "")
                     ": poligono verde + rectangulo guia cian."))
      (princ "\n  -> Ejecuta FULLPP ahora seleccionando el rectangulo cian y el poligono verde.")
      (if sc
        (princ (strcat "\n  -> Escala 1/" (AS:fmt-scale sc)
                       " | Alturas ref. Modelo: 1.8mm=" (rtos (* 1.8 (/ sc 1000.0)) 2 2)
                       " | 1.5mm=" (rtos (* 1.5 (/ sc 1000.0)) 2 2)))
      )
      (princ "\n  -> Al terminar FULLPP, corre AJUSTAR_FULLPP para corregir alturas y encajar la tabla.")
    )
  )
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; UTILIDADES v7: textos (escalado hacia vertice/lado), color negro, zoom anclado
;; =====================================================================

;; Elimina codigos internos de color \C...; y \c...; dentro de MTEXT
(defun AS:strip-mtext-color (s / i n out ch next j found)
  (if (not (and s (= (type s) 'STR)))
    ""
    (progn
      (setq i 1 n (strlen s) out "")
      (while (<= i n)
        (setq ch (substr s i 1))
        (if (and (= ch "\\") (< i n))
          (progn
            (setq next (substr s (1+ i) 1))
            (cond
              ((= next "\\")
                (setq out (strcat out "\\\\")
                      i (+ i 2))
              )
              ((or (= next "C") (= next "c"))
                (setq j (+ i 2) found nil)
                (while (and (<= j n) (null found))
                  (if (= (substr s j 1) ";")
                    (setq found j)
                    (setq j (1+ j))
                  )
                )
                (if found
                  (setq i (1+ found))
                  (setq out (strcat out ch) i (1+ i))
                )
              )
              (T
                (setq out (strcat out ch next)
                      i (+ i 2))
              )
            )
          )
          (setq out (strcat out ch)
                i (1+ i))
        )
      )
      out
    )
  )
)

;; Devuelve la lista DXF con color NEGRO (ACI 7 + color verdadero RGB 0,0,0)
(defun AS:black-ed (ed / out p done)
  (setq out nil done nil)
  (foreach p ed
    (if (not (member (car p) '(62 420 430)))
      (progn
        (setq out (cons p out))
        (if (and (= (car p) 8) (not done))
          (setq out (cons (cons 420 0) (cons (cons 62 7) out))
                done T)
        )
      )
    )
  )
  (if (not done)
    (setq out (cons (cons 420 0) (cons (cons 62 7) out)))
  )
  (reverse out)
)

;; Pone en negro un TEXT, MTEXT o INSERT con atributos. Devuelve nro de textos tocados.
(defun AS:blacken-ent (en lw / ed typ cnt sub subEd oldStr newStr)
  (setq ed (entget en)
        typ (cdr (assoc 0 ed))
        cnt 0)
  (cond
    ((= typ "TEXT")
      (entmod (AS:style-ed ed lw))
      (entupd en)
      (setq cnt 1)
    )
    ((= typ "MTEXT")
      (setq oldStr (AS:text-full ed)
            newStr (AS:strip-mtext-color oldStr))
      (if (/= oldStr newStr) (AS:set-mtext-str en newStr))
      (entmod (AS:style-ed (entget en) lw))
      (entupd en)
      (setq cnt 1)
    )
    ((and (= typ "INSERT") (= (cdr (assoc 66 ed)) 1))
      (setq sub (entnext en))
      (while (and sub (/= (cdr (assoc 0 (setq subEd (entget sub)))) "SEQEND"))
        (if (= (cdr (assoc 0 subEd)) "ATTRIB")
          (progn
            (entmod (AS:style-ed subEd lw))
            (setq cnt (1+ cnt))
          )
        )
        (setq sub (entnext sub))
      )
      (entupd en)
    )
  )
  cnt
)

;; ---------- Geometria sobre la poligonal verde ----------

;; Lista de listas de vertices (x y) de las LWPOLYLINE de una capa en Modelo
(defun AS:layer-ptlists (layName / ss i n out pts)
  (setq out nil
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 layName) '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq pts (AS:poly-pts (ssname ss i)))
        (if (and pts (>= (length pts) 3))
          (setq out (cons pts out))
        )
        (setq i (1+ i))
      )
    )
  )
  out
)

(defun AS:nearest-vertex (p ptLists / best bestD d q pts)
  (setq best nil bestD 1e99)
  (foreach pts ptLists
    (foreach q pts
      (setq d (AS:dist2d p q))
      (if (< d bestD) (setq bestD d best q))
    )
  )
  best
)

;; Distancia de p al segmento a-b y parametro tt (0..1 dentro del segmento)
(defun AS:seg-dist (p a b / dx dy l2 tt qx qy)
  (setq dx (- (car b) (car a))
        dy (- (cadr b) (cadr a))
        l2 (+ (* dx dx) (* dy dy)))
  (if (< l2 1e-12)
    (setq tt 0.0)
    (setq tt (/ (+ (* (- (car p) (car a)) dx) (* (- (cadr p) (cadr a)) dy)) l2))
  )
  (setq qx (+ (car a) (* (max 0.0 (min 1.0 tt)) dx))
        qy (+ (cadr a) (* (max 0.0 (min 1.0 tt)) dy)))
  (list (sqrt (+ (expt (- (car p) qx) 2) (expt (- (cadr p) qy) 2))) tt)
)

;; Segmento mas cercano a p: (a b tt)  (incluye el lado de cierre ultimo->primero)
(defun AS:nearest-seg (p ptLists / best bestD pts a b r)
  (setq best nil bestD 1e99)
  (foreach pts ptLists
    (setq a (last pts))
    (foreach b pts
      (if (> (AS:dist2d a b) 1e-9)
        (progn
          (setq r (AS:seg-dist p a b))
          (if (< (car r) bestD)
            (setq bestD (car r) best (list a b (cadr r)))
          )
        )
      )
      (setq a b)
    )
  )
  best
)

(defun AS:side-mid (p ptLists / s)
  (setq s (AS:nearest-seg p ptLists))
  (if s
    (list (* 0.5 (+ (car (car s)) (car (cadr s))))
          (* 0.5 (+ (cadr (car s)) (cadr (cadr s)))))
    nil
  )
)

;; Ancla de un texto de DISTANCIA: punto medio del lado (o pie de perpendicular si el
;; texto esta claramente desplazado a lo largo del lado)
(defun AS:side-anchor (p ptLists / s a b tt)
  (setq s (AS:nearest-seg p ptLists))
  (if s
    (progn
      (setq a (car s) b (cadr s) tt (caddr s))
      (if (<= (abs (- tt 0.5)) 0.25)
        (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
        (progn
          (setq tt (max 0.0 (min 1.0 tt)))
          (list (+ (car a) (* tt (- (car b) (car a))))
                (+ (cadr a) (* tt (- (cadr b) (cadr a)))))
        )
      )
    )
    nil
  )
)

;; Punto respecto al cual se reescala cada texto segun su capa
(defun AS:anchor-for-text (p lay ptLists / v m)
  (cond
    ((= lay "VERTICES") (AS:nearest-vertex p ptLists))
    ((= lay "DISTANCIA") (AS:side-anchor p ptLists))
    (T
      ;; ANGULOS: lo mas cercano entre el vertice y el punto medio del lado
      (setq v (AS:nearest-vertex p ptLists)
            m (AS:side-mid p ptLists))
      (cond
        ((and v m) (if (<= (AS:dist2d p v) (AS:dist2d p m)) v m))
        (v v)
        (T m)
      )
    )
  )
)

(defun AS:scale-pt (p anc k)
  (append (list (+ (car anc) (* k (- (car p) (car anc))))
                (+ (cadr anc) (* k (- (cadr p) (cadr anc)))))
          (if (cddr p) (list (caddr p)) nil))
)

;; T si el TEXT/ATTRIB tiene justificacion distinta de izquierda-linea base (usa grupo 11)
(defun AS:text-justified-p (ed / typ h v)
  (setq typ (cdr (assoc 0 ed))
        h (if (assoc 72 ed) (cdr (assoc 72 ed)) 0)
        v (cond
            ((= typ "ATTRIB") (if (assoc 74 ed) (cdr (assoc 74 ed)) 0))
            ((= typ "TEXT")   (if (assoc 73 ed) (cdr (assoc 73 ed)) 0))
            (T 0)))
  (and (member typ '("TEXT" "ATTRIB"))
       (or (/= h 0) (/= v 0))
       (assoc 11 ed)
       T)
)

;; Punto de posicion real del texto (alineacion si esta justificado, insercion si no)
(defun AS:text-anchor-pt (ed)
  (if (AS:text-justified-p ed)
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed))
  )
)

;; Reescala un TEXT / MTEXT / ATTRIB: altura nueva + posicion acercada a su ancla.
;; Devuelve: 0 = ignorado (lejos de la poligonal), 1 = solo altura, 2 = altura y posicion
(defun AS:fit-text-ent (en newH lay ptLists doBlack / ed typ oldH k pt anc newStr moved)
  (setq ed (entget en)
        typ (cdr (assoc 0 ed))
        oldH (cdr (assoc 40 ed))
        k (if (and oldH (> oldH 1e-9)) (/ newH oldH) 1.0)
        anc nil
        moved nil)
  (if (and ptLists *FULLPP_REESCALAR_POS*)
    (progn
      (setq pt (AS:text-anchor-pt ed)
            anc (if pt (AS:anchor-for-text pt lay ptLists) nil))
      (if (and anc
               (> (AS:dist2d pt anc)
                  (* *FULLPP_RADIO_MAX* (max (if oldH oldH 0.0) newH))))
        (setq anc 'SKIP)
      )
    )
  )
  (if (eq anc 'SKIP)
    0
    (progn
      (if (= typ "MTEXT")
        (progn
          (setq newStr (AS:strip-mtext-height (AS:text-full ed)))
          (if doBlack (setq newStr (AS:strip-mtext-color newStr)))
          (AS:set-mtext-str en newStr)
          (setq ed (entget en))
        )
      )
      (setq ed (AS:set-dxf ed 40 newH))
      (if (and anc (> (abs (- k 1.0)) 1e-6))
        (progn
          (if (assoc 10 ed)
            (setq ed (AS:set-dxf ed 10 (AS:scale-pt (cdr (assoc 10 ed)) anc k))))
          (if (AS:text-justified-p ed)
            (setq ed (AS:set-dxf ed 11 (AS:scale-pt (cdr (assoc 11 ed)) anc k))))
          (if (and (= typ "MTEXT") (assoc 41 ed) (> (cdr (assoc 41 ed)) 0.0))
            (setq ed (AS:set-dxf ed 41 (* k (cdr (assoc 41 ed))))))
          (setq moved T)
        )
      )
      (if doBlack (setq ed (AS:black-ed ed)))
      (if *TEXTO_LW* (setq ed (AS:lw-ed ed *TEXTO_LW*)))
      (entmod ed)
      (if (/= typ "ATTRIB") (entupd en))
      (if moved 2 1)
    )
  )
)

;; ---------- Textos de DISTANCIA: colocacion exacta sobre su lado ----------

;; Lista de segmentos (a b) de todas las poligonales (incluye el lado de cierre)
(defun AS:all-segs (ptLists / out pts a b)
  (setq out nil)
  (foreach pts ptLists
    (setq a (last pts))
    (foreach b pts
      (if (> (AS:dist2d a b) 1e-9) (setq out (cons (list a b) out)))
      (setq a b)
    )
  )
  (reverse out)
)

;; Ultimo numero que aparece en un texto: (valor decimales) o nil.  "1.40" -> (1.4 2)
(defun AS:parse-num (s / i n ch run dot dec last)
  (setq i 1 n (strlen s) run "" dot nil dec 0 last nil)
  (while (<= i n)
    (setq ch (substr s i 1))
    (cond
      ((and (>= (ascii ch) 48) (<= (ascii ch) 57))
        (setq run (strcat run ch))
        (if dot (setq dec (1+ dec)))
      )
      ((and (or (= ch ".") (= ch ",")) (> (strlen run) 0) (null dot))
        (setq dot T run (strcat run "."))
      )
      ((> (strlen run) 0)
        (setq last (list (atof run) dec) run "" dot nil dec 0)
      )
    )
    (setq i (1+ i))
  )
  (if (> (strlen run) 0) (setq last (list (atof run) dec)))
  last
)

;; Punto dentro de las poligonales (regla par-impar)
(defun AS:pt-in-polys (p ptLists / cnt pts a b px py)
  (setq cnt 0 px (car p) py (cadr p))
  (foreach pts ptLists
    (setq a (last pts))
    (foreach b pts
      (if (and (/= (> (cadr a) py) (> (cadr b) py))
               (< px (+ (car a)
                        (* (- py (cadr a))
                           (/ (- (car b) (car a)) (- (cadr b) (cadr a)))))))
        (setq cnt (1+ cnt))
      )
      (setq a b)
    )
  )
  (= (rem cnt 2) 1)
)

;; Busca el lado al que pertenece un texto de distancia.
;; Prioridad: 1) longitud del lado = valor del texto, 2) paralelo a la rotacion del texto,
;; 3) lado aun sin texto asignado, 4) el mas cercano.  Devuelve (segmento longitudOK) o nil
(defun AS:match-dist-seg (val dec rot p segs / tol best bestKey sg a b len ang diff cls key)
  (setq tol (+ (* 0.5 (expt 10.0 (- dec))) 1e-4)
        best nil
        bestKey 1e99)
  (foreach sg segs
    (setq a (car sg)
          b (cadr sg)
          len (AS:dist2d a b)
          ang (atan (- (cadr b) (cadr a)) (- (car b) (car a)))
          diff (rem (abs (- ang rot)) pi)
          diff (min diff (- pi diff))
          cls 0)
    (if (> (abs (- len val)) tol) (setq cls (+ cls 4)))
    (if (> diff 0.15) (setq cls (+ cls 2)))
    (if (member sg *AS_DISTUSED*) (setq cls (+ cls 1)))
    (setq key (+ (* cls 1e7) (car (AS:seg-dist p a b))))
    (if (< key bestKey) (setq bestKey key best sg))
  )
  (if best
    (list best (< bestKey 4e7))
    nil
  )
)

;; Coloca un TEXT/ATTRIB de DISTANCIA: centrado en el punto medio de su lado, alineado con
;; el lado (legible), a una distancia fija FUERA (o DENTRO) de la poligonal.
;; Devuelve 0 = ignorado, 1/2 = procesado
(defun AS:place-dist-text (en newH ptLists doBlack
                           / ed typ str num rot pt segs ns lim dist r sg a b
                             dx dy len ang rd ux uy nx ny mx my eps inside flip d z pos)
  (setq ed (entget en)
        typ (cdr (assoc 0 ed))
        str (cdr (assoc 1 ed))
        num (if str (AS:parse-num str) nil)
        segs (AS:all-segs ptLists))
  (cond
    ((or (null num) (null segs))
      (AS:fit-text-ent en newH "DISTANCIA" ptLists doBlack)
    )
    (T
      (setq rot  (if (assoc 50 ed) (cdr (assoc 50 ed)) 0.0)
            pt   (AS:text-anchor-pt ed)
            ns   (AS:nearest-seg pt ptLists)
            lim  (* *FULLPP_RADIO_MAX* (max newH (if (cdr (assoc 40 ed)) (cdr (assoc 40 ed)) 0.0)))
            dist (if ns (car (AS:seg-dist pt (car ns) (cadr ns))) 1e99))
      (if (> dist lim)
        0
        (progn
          (setq r (AS:match-dist-seg (car num) (cadr num) rot pt segs))
          (if (or (null r) (null (cadr r)))
            ;; Sin lado cuya longitud coincida: comportamiento anterior
            (AS:fit-text-ent en newH "DISTANCIA" ptLists doBlack)
            (progn
              (setq sg  (car r)
                    a   (car sg)
                    b   (cadr sg)
                    dx  (- (car b) (car a))
                    dy  (- (cadr b) (cadr a))
                    len (sqrt (+ (* dx dx) (* dy dy)))
                    ang (atan dy dx)
                    rd  ang
                    ux  (/ dx len)
                    uy  (/ dy len)
                    nx  (- uy)
                    ny  ux
                    mx  (* 0.5 (+ (car a) (car b)))
                    my  (* 0.5 (+ (cadr a) (cadr b)))
                    eps (* 0.05 newH))
              ;; texto legible (nunca de cabeza)
              (if (> rd (/ pi 2.0)) (setq rd (- rd pi)))
              (if (<= rd (- (/ pi 2.0))) (setq rd (+ rd pi)))
              ;; lado de la poligonal hacia donde va el texto
              (setq inside (AS:pt-in-polys (list (+ mx (* nx eps)) (+ my (* ny eps))) ptLists)
                    flip   (if (= (strcase *DIST_LADO*) "DENTRO") (not inside) inside))
              (if flip (setq nx (- nx) ny (- ny)))
              (setq d   (* *DIST_OFFSET_H* newH)
                    z   (if (and (assoc 10 ed) (caddr (cdr (assoc 10 ed)))) (caddr (cdr (assoc 10 ed))) 0.0)
                    pos (list (+ mx (* nx d)) (+ my (* ny d)) z))
              (setq ed (AS:set-dxf ed 40 newH)
                    ed (AS:set-dxf ed 50 rd)
                    ed (AS:set-dxf ed 72 1)
                    ed (AS:set-dxf ed (if (= typ "ATTRIB") 74 73) 2)
                    ed (AS:set-dxf ed 10 pos)
                    ed (AS:set-dxf ed 11 pos))
              (if doBlack (setq ed (AS:black-ed ed)))
              (if *TEXTO_LW* (setq ed (AS:lw-ed ed *TEXTO_LW*)))
              (entmod ed)
              (if (/= typ "ATTRIB") (entupd en))
              (setq *AS_DISTUSED* (cons sg *AS_DISTUSED*))
              2
            )
          )
        )
      )
    )
  )
)

;; Selecciona el metodo de ajuste segun la capa
(defun AS:fit-any (en newH lay ptLists doBlack / typ)
  (setq typ (cdr (assoc 0 (entget en))))
  (if (and (= lay "DISTANCIA") ptLists *FULLPP_REESCALAR_POS* (member typ '("TEXT" "ATTRIB")))
    (AS:place-dist-text en newH ptLists doBlack)
    (AS:fit-text-ent en newH lay ptLists doBlack)
  )
)

;; =====================================================================
;; UTILIDADES v7b: lineweight fino, tabla (escaneo/encaje), grilla, PDFs individuales
;; =====================================================================

;; Pone el lineweight (centesimas de mm) en la lista DXF de una entidad
(defun AS:lw-ed (ed lw / out p done)
  (setq out nil done nil)
  (foreach p ed
    (if (/= (car p) 370)
      (progn
        (setq out (cons p out))
        (if (and (= (car p) 8) (not done))
          (setq out (cons (cons 370 lw) out) done T)
        )
      )
    )
  )
  (if (not done) (setq out (cons (cons 370 lw) out)))
  (reverse out)
)

;; Negro + lineweight fino (si lw es nil solo negro)
(defun AS:style-ed (ed lw)
  (if lw
    (AS:lw-ed (AS:black-ed ed) lw)
    (AS:black-ed ed)
  )
)

;; Entidades de Modelo en las capas indicadas ("A,B,C"): todas, o solo las de ssNew si se da
(defun AS:fullpp-ss (ssNew layers / out i n en lay)
  (if (null ssNew)
    (ssget "_X" (list (cons 8 layers) '(410 . "Model")))
    (progn
      (setq out nil i 0 n (sslength ssNew))
      (while (< i n)
        (setq en (ssname ssNew i)
              lay (strcase (cdr (assoc 8 (entget en)))))
        (if (wcmatch lay (strcase layers))
          (if out (ssadd en out) (setq out (ssadd en)))
        )
        (setq i (1+ i))
      )
      out
    )
  )
)

;; Escanea DATOS_TECNICOS cerca del rectangulo guia rBox.
;; Devuelve (minX minY maxX maxY nEntidades nTablasAutoCAD nTextosEstilizados)
;; doStyle = T -> ademas pasa los textos a negro y con lineweight fino
(defun AS:scan-table (rBox doStyle ssOpt / rx1 ry1 rx2 ry2 rMargin tx1 ty1 tx2 ty2
                                     ss i n en b cx cy
                                     tMinX tMinY tMaxX tMaxY tCnt cntTbl cntSty)
  (setq tMinX nil tMinY nil tMaxX nil tMaxY nil tCnt 0 cntTbl 0 cntSty 0)
  (if rBox
    (progn
      (setq rx1 (nth 0 rBox) ry1 (nth 1 rBox) rx2 (nth 2 rBox) ry2 (nth 3 rBox)
            rMargin (max 25.0 (* 1.5 (max (- rx2 rx1) (- ry2 ry1))))
            tx1 (- rx1 rMargin) ty1 (- ry1 rMargin)
            tx2 (+ rx2 rMargin) ty2 (+ ry2 rMargin))
      (setq ss (AS:fullpp-ss ssOpt "DATOS_TECNICOS"))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i)
                  b  (AS:ent-bbox en))
            (if b
              (progn
                (setq cx (* 0.5 (+ (nth 0 b) (nth 2 b)))
                      cy (* 0.5 (+ (nth 1 b) (nth 3 b))))
                (if (and (>= cx tx1) (<= cx tx2) (>= cy ty1) (<= cy ty2))
                  (progn
                    (setq tCnt (1+ tCnt))
                    (if (= (cdr (assoc 0 (entget en))) "ACAD_TABLE")
                      (setq cntTbl (1+ cntTbl))
                    )
                    (if doStyle
                      (setq cntSty (+ cntSty (AS:blacken-ent en *TEXTO_LW*)))
                    )
                    (if (null tMinX)
                      (setq tMinX (nth 0 b) tMinY (nth 1 b) tMaxX (nth 2 b) tMaxY (nth 3 b))
                      (progn
                        (if (< (nth 0 b) tMinX) (setq tMinX (nth 0 b)))
                        (if (< (nth 1 b) tMinY) (setq tMinY (nth 1 b)))
                        (if (> (nth 2 b) tMaxX) (setq tMaxX (nth 2 b)))
                        (if (> (nth 3 b) tMaxY) (setq tMaxY (nth 3 b)))
                      )
                    )
                  )
                )
              )
            )
            (setq i (1+ i))
          )
        )
      )
    )
  )
  (list tMinX tMinY tMaxX tMaxY tCnt cntTbl cntSty)
)

;; Encaja vpTabla a la tabla escaneada (esquina superior pegada al cuadro).
;; Debe llamarse con el layout activo. Devuelve T si encajo.
(defun AS:fit-table-vp (vpTabla ti / padX padY)
  (if (and vpTabla ti (nth 0 ti)
           (> (- (nth 2 ti) (nth 0 ti)) 0.01)
           (> (- (nth 3 ti) (nth 1 ti)) 0.01))
    (progn
      (setq padX (* 0.02 (- (nth 2 ti) (nth 0 ti)))
            padY (* 0.02 (- (nth 3 ti) (nth 1 ti))))
      (AS:set-vp-window vpTabla
        (nth 0 ti) (- (nth 1 ti) padY) (+ (nth 2 ti) padX) (nth 3 ti)
        *BLOQUEAR_VP_TABLA*)
      (AS:set-vp-only-layers vpTabla (AS:build-keep-layers-table nil))
      T
    )
    nil
  )
)

;; ---------- GRILLA DE COORDENADAS (Espacio Papel, sobre vpMain) ----------

;; Intervalo "redondo" (m) mas cercano al deseado
(defun AS:nice-interval (raw / lst best bestD n d)
  (setq lst '(5.0 10.0 20.0 25.0 50.0 100.0 200.0 250.0 500.0 1000.0 2000.0 2500.0 5000.0 10000.0)
        best 100.0
        bestD 1e99)
  (if (> raw 1e-9)
    (foreach n lst
      (setq d (abs (log (/ n raw))))
      (if (< d bestD) (setq bestD d best n))
    )
  )
  best
)

;; Centro de la vista del viewport en coordenadas de Modelo (vista en planta)
(defun AS:vp-model-center (vpEnt / ed c12 t17)
  (setq ed (entget vpEnt)
        c12 (cdr (assoc 12 ed))
        t17 (cdr (assoc 17 ed)))
  (list (+ (car c12) (if t17 (car t17) 0.0))
        (+ (cadr c12) (if t17 (cadr t17) 0.0)))
)

(defun AS:clear-grid (layName / ss i)
  (setq ss (ssget "_X" (list (cons 8 *CAPA_GRILLA*) (cons 410 layName))))
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (entdel (ssname ss i))
        (setq i (1+ i))
      )
    )
  )
)

(defun AS:grid-line (p1 p2)
  (entmake (list '(0 . "LINE") (cons 8 *CAPA_GRILLA*) '(67 . 1) '(62 . 7) '(370 . 9)
                 (cons 10 p1) (cons 11 p2)))
)

;; hj: 0 = izquierda, 2 = derecha (alineada a baseline)
(defun AS:grid-text (str pt rot hj)
  (entmake (list '(0 . "TEXT") (cons 8 *CAPA_GRILLA*) '(67 . 1) '(62 . 7)
                 (cons 370 (if *TEXTO_LW* *TEXTO_LW* 13))
                 (cons 10 pt) (cons 40 *GRILLA_TXT_MM*) (cons 1 str)
                 (cons 50 rot) (cons 72 hj) (cons 11 pt) (cons 73 0)))
)

;; Dibuja la grilla de coordenadas en el layout activo (Espacio Papel) cubriendo vpEnt.
;; cxOpt / cyOpt = centro de vista en Modelo si se conoce (nil = leerlo del viewport)
(defun AS:draw-grid (layName vpEnt cxOpt cyOpt
                     / ed p10 vpW vpH vh s cen cx cy x1 x2 y1 y2
                       pxL pxR pyB pyT interval v px py mrg lbl nLin)
  (AS:clear-grid layName)
  (setq nLin 0)
  (if (and *GRILLA_ACTIVA* vpEnt)
    (progn
      (setq ed  (entget vpEnt)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed))
            vh  (cdr (assoc 45 ed)))
      (if (and p10 vpW vpH vh (> vh 0.0) (> vpW 1.0) (> vpH 1.0))
        (progn
          (AS:ensure-layer-ex *CAPA_GRILLA* 7 nil 1)
          (setq s   (/ vpH vh)                       ; mm de papel por unidad de Modelo
                cen (if (and cxOpt cyOpt) (list cxOpt cyOpt) (AS:vp-model-center vpEnt))
                cx  (car cen)
                cy  (cadr cen)
                x1  (- cx (/ (* 0.5 vpW) s))
                x2  (+ cx (/ (* 0.5 vpW) s))
                y1  (- cy (/ (* 0.5 vpH) s))
                y2  (+ cy (/ (* 0.5 vpH) s))
                pxL (- (car p10) (* 0.5 vpW))
                pxR (+ (car p10) (* 0.5 vpW))
                pyB (- (cadr p10) (* 0.5 vpH))
                pyT (+ (cadr p10) (* 0.5 vpH))
                interval (if *GRILLA_INTERVALO*
                           *GRILLA_INTERVALO*
                           (AS:nice-interval (/ *GRILLA_MM* s)))
                mrg 3.0)
          ;; Lineas verticales (Este)
          (setq v (* interval (1+ (fix (/ x1 interval)))))
          (while (< v x2)
            (setq px (+ (car p10) (* (- v cx) s)))
            (if (and (> px (+ pxL mrg)) (< px (- pxR mrg)))
              (progn
                (AS:grid-line (list px pyB 0.0) (list px pyT 0.0))
                (setq lbl (strcat "E-" (rtos v 2 0)))
                (AS:grid-text lbl (list (- px 0.8) (- pyT 1.5) 0.0) (/ pi 2.0) 2)
                (AS:grid-text lbl (list (- px 0.8) (+ pyB 1.5) 0.0) (/ pi 2.0) 0)
                (setq nLin (1+ nLin))
              )
            )
            (setq v (+ v interval))
          )
          ;; Lineas horizontales (Norte)
          (setq v (* interval (1+ (fix (/ y1 interval)))))
          (while (< v y2)
            (setq py (+ (cadr p10) (* (- v cy) s)))
            (if (and (> py (+ pyB mrg)) (< py (- pyT mrg)))
              (progn
                (AS:grid-line (list pxL py 0.0) (list pxR py 0.0))
                (setq lbl (strcat "N-" (rtos v 2 0)))
                (AS:grid-text lbl (list (+ pxL 1.5) (+ py 0.8) 0.0) 0.0 0)
                (AS:grid-text lbl (list (- pxR 1.5) (+ py 0.8) 0.0) 0.0 2)
                (setq nLin (1+ nLin))
              )
            )
            (setq v (+ v interval))
          )
        )
      )
    )
  )
  nLin
)

;; =====================================================================
;; FULLPP PROPIO: vertices numericos + distancias + cuadro UTM
;; No dibuja angulos, arcos ni rotulos angulares.
;; =====================================================================

(defun AS:pp-abs (x) (if (< x 0.0) (- x) x))

(defun AS:pp-group-int (s / n)
  (setq n (strlen s))
  (if (> n 3)
    (strcat (AS:pp-group-int (substr s 1 (- n 3))) "," (substr s (- n 2)))
    s
  )
)

(defun AS:pp-format-coord (v / raw pos ints dec sign)
  (setq raw (rtos v 2 4)
        pos (AS:str-pos "." raw))
  (if pos
    (progn
      (setq ints (substr raw 1 pos)
            dec  (substr raw (+ pos 2)))
    )
    (setq ints raw dec "0000")
  )
  (setq sign "")
  (if (and (> (strlen ints) 0) (= (substr ints 1 1) "-"))
    (setq sign "-" ints (substr ints 2))
  )
  (strcat sign (AS:pp-group-int ints) "." dec)
)

(defun AS:pp-angle-seconds (pts i / n prev curr next ax ay bx by cross dot turn ang)
  ;; Angulo interior en segundos de arco; pts esta orientado en sentido horario.
  (setq n (length pts)
        prev (nth (if (= i 0) (1- n) (1- i)) pts)
        curr (nth i pts)
        next (nth (if (= i (1- n)) 0 (1+ i)) pts)
        ax (- (car curr) (car prev))
        ay (- (cadr curr) (cadr prev))
        bx (- (car next) (car curr))
        by (- (cadr next) (cadr curr))
        cross (- (* ax by) (* ay bx))
        dot (+ (* ax bx) (* ay by))
        turn (atan cross dot)
        ang (+ pi turn))
  (if (< ang 0.0) (setq ang (+ ang (* 2.0 pi))))
  (if (> ang (* 2.0 pi)) (setq ang (- ang (* 2.0 pi))))
  (fix (+ (* ang (/ 180.0 pi) 3600.0) 0.5))
)

(defun AS:pp-pad2 (n)
  (if (< n 10) (strcat "0" (itoa n)) (itoa n))
)

(defun AS:pp-seconds-dms (totalSec / deg remSec mins secs)
  (setq deg (fix (/ totalSec 3600))
        remSec (- totalSec (* deg 3600))
        mins (fix (/ remSec 60))
        secs (- remSec (* mins 60)))
  (strcat (itoa deg) "%%d" (AS:pp-pad2 mins) "'" (AS:pp-pad2 secs) "\"")
)

(defun AS:pp-angle-dms (pts i)
  (AS:pp-seconds-dms (AS:pp-angle-seconds pts i))
)

(defun AS:pp-text-box (pt h str rot / w dx dy)
  (setq w (* h (max 1.0 (* 0.68 (strlen str))))
        dx (+ (* 0.5 w (abs (cos rot))) (* 0.5 h (abs (sin rot))))
        dy (+ (* 0.5 w (abs (sin rot))) (* 0.5 h (abs (cos rot)))))
  (list (- (car pt) dx) (- (cadr pt) dy) (+ (car pt) dx) (+ (cadr pt) dy))
)

(defun AS:pp-box-hit (a b pad)
  (and (< (- (nth 0 a) pad) (+ (nth 2 b) pad))
       (> (+ (nth 2 a) pad) (- (nth 0 b) pad))
       (< (- (nth 1 a) pad) (+ (nth 3 b) pad))
       (> (+ (nth 3 a) pad) (- (nth 1 b) pad)))
)

(defun AS:pp-collides (box boxes / hit b)
  (setq hit nil)
  (foreach b boxes
    (if (AS:pp-box-hit box b 0.0) (setq hit T))
  )
  hit
)

(defun AS:pp-existing-boxes (/ ss i n en ed lay pt h rot str out)
  (setq out nil
        ss (ssget "_X" (list '(0 . "TEXT,MTEXT") '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en)
              lay (strcase (if (assoc 8 ed) (cdr (assoc 8 ed)) "")))
        (if (wcmatch lay "AUTO_SEC_*_ANOT_VERT,AUTO_SEC_*_ANOT_DIST")
          (progn
            (setq pt (if (assoc 11 ed) (cdr (assoc 11 ed)) (cdr (assoc 10 ed)))
                  h (if (assoc 40 ed) (cdr (assoc 40 ed)) 1.0)
                  rot (if (assoc 50 ed) (cdr (assoc 50 ed)) 0.0)
                  str (if (assoc 1 ed) (cdr (assoc 1 ed)) ""))
            (if pt
              (setq out (cons (AS:pp-text-box pt h str rot) out))
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  out
)

(defun AS:pp-map-point (pt /)
  (if *AS_PP_TARGET_LAYOUT*
    (list (+ *AS_PP_PAPER_LEFT*
             (* (- (car pt) *AS_PP_MODEL_X1*) *AS_PP_MAP_SCALE*))
          (+ *AS_PP_PAPER_TOP*
             (* (- (cadr pt) *AS_PP_MODEL_Y2*) *AS_PP_MAP_SCALE*))
          0.0)
    (list (car pt) (cadr pt) 0.0)
  )
)

(defun AS:pp-create-owned-entity (elist / made en target curTab ed)
  ;; ENTMAKEX asigna handle/ename pero NO propietario; Autodesk advierte que
  ;; esos objetos no se guardan en el DWG/DXF. Las tablas de Papel deben ser
  ;; entidades graficas propiedad del espacio/layout activo: usar ENTMAKE.
  ;; Los llamadores preparan CTAB y PSPACE antes de dibujar cada cuadro.
  (setq target *AS_PP_TARGET_LAYOUT*
        curTab (getvar "CTAB"))
  (if (and target (/= (strcase target) "MODEL")
           (/= (strcase curTab) (strcase target)))
    (progn
      (setvar "CTAB" target)
      (if (> (getvar "CVPORT") 1) (command "_.PSPACE"))
    )
  )
  (if (and target (/= (strcase target) "MODEL")
           (> (getvar "CVPORT") 1))
    (command "_.PSPACE")
  )
  (setq made (entmake elist))
  (if made
    (progn
      (setq en (entlast)
            ed (if en (entget en) nil))
      ;; Exigir propietario DXF 330: evita aceptar entidades transitorias.
      (if (not (and ed (assoc 330 ed))) (setq en nil))
    )
  )
  en
)

(defun AS:pp-make-text-ex (str pt h rot lay color hj style width / el outPt outH tabCode paper)
  (setq paper (and *AS_PP_TARGET_LAYOUT*
                   (/= (strcase *AS_PP_TARGET_LAYOUT*) "MODEL"))
        outPt (AS:pp-map-point pt)
        outH (if paper (* h *AS_PP_MAP_SCALE*) h)
        tabCode (if paper *AS_PP_TARGET_LAYOUT* "Model")
        el (append
          (list '(0 . "TEXT") '(100 . "AcDbEntity")
                (cons 67 (if paper 1 0)) (cons 410 tabCode)
                (cons 8 lay) (cons 62 color) '(370 . 13)
                '(100 . "AcDbText"))
          (if (and style (/= style "")) (list (cons 7 style)) nil)
          (list (cons 10 outPt)
                (cons 40 outH) (cons 1 str) (cons 50 rot)
                (cons 41 (if (and width (> width 0.0)) width 1.0))
                (cons 72 hj) '(73 . 2) (cons 11 outPt))))
  (AS:pp-create-owned-entity el)
)

(defun AS:pp-make-text (str pt h rot lay color hj)
  (AS:pp-make-text-ex str pt h rot lay color hj nil 1.0)
)

(defun AS:pp-make-bold-text (str pt h rot lay color hj)
  (AS:pp-make-text-ex str pt h rot lay color hj (AS:ensure-vertex-bold-style) 1.0)
)

(defun AS:pp-make-table-text (str pt h rot lay color hj / wf)
  ;; El ancho de glifo puede ampliarse temporalmente solo en la continuacion.
  (setq wf (if (and (numberp *AS_PP_TABLE_WIDTH_FACTOR*)
                    (> *AS_PP_TABLE_WIDTH_FACTOR* 0.1))
             *AS_PP_TABLE_WIDTH_FACTOR* 0.74))
  (AS:pp-make-text-ex str pt h rot lay color hj nil wf)
)

(defun AS:pp-make-line (p1 p2 lay color lw / el a b paper tabCode)
  (setq paper (and *AS_PP_TARGET_LAYOUT*
                   (/= (strcase *AS_PP_TARGET_LAYOUT*) "MODEL"))
        a (AS:pp-map-point p1)
        b (AS:pp-map-point p2)
        tabCode (if paper *AS_PP_TARGET_LAYOUT* "Model"))
  (setq el
    (list '(0 . "LINE") '(100 . "AcDbEntity")
          (cons 67 (if paper 1 0)) (cons 410 tabCode)
          (cons 8 lay) (cons 62 color) (cons 370 lw)
          '(100 . "AcDbLine")
          (cons 10 a) (cons 11 b))
  )
  (AS:pp-create-owned-entity el)
)

(defun AS:pp-make-table-white-solid (bounds lay / margin pad p1 p2 p3 p4 solid)
  ;; Un unico SOLID truecolor blanco cubre todo el rectangulo de tabla en Papel.
  ;; Es geometria vectorial: no depende de WIPEOUT ni de un driver raster.
  (if (and *AS_PP_TARGET_LAYOUT* bounds
           (/= (strcase *AS_PP_TARGET_LAYOUT*) "MODEL"))
    (progn
      (setq margin (if *TABLA_MARGEN_MM* *TABLA_MARGEN_MM* 0.75)
            pad (/ margin (max 1e-9 *AS_PP_MAP_SCALE*))
            p1 (AS:pp-map-point (list (- (nth 0 bounds) pad) (- (nth 1 bounds) pad)))
            p2 (AS:pp-map-point (list (+ (nth 2 bounds) pad) (- (nth 1 bounds) pad)))
            p3 (AS:pp-map-point (list (+ (nth 2 bounds) pad) (+ (nth 3 bounds) pad)))
            p4 (AS:pp-map-point (list (- (nth 0 bounds) pad) (+ (nth 3 bounds) pad))))
      (AS:ensure-layer-ex lay 7 nil 1)
      ;; DXF SOLID: 10=inf izq, 11=inf der, 12=sup izq, 13=sup der.
      (setq solid
        (AS:pp-create-owned-entity
          (list '(0 . "SOLID") '(100 . "AcDbEntity") '(67 . 1)
                (cons 410 *AS_PP_TARGET_LAYOUT*) (cons 8 lay)
                '(62 . 7) '(420 . 16777215) '(370 . 0)
                '(100 . "AcDbTrace")
                (cons 10 p1) (cons 11 p2) (cons 12 p4) (cons 13 p3)))
      )
      (if solid
        (progn
          (entupd solid)
          (command "_.DRAWORDER" solid "" "_F")
          (princ "\n[TABLA] Fondo vectorial SOLID blanco creado y enviado al frente.")
        )
        (princ "\n[ERROR TABLA] No se pudo crear el fondo blanco SOLID.")
      )
      solid
    )
    nil
  )
)
(defun AS:clear-layer-on-layout (layName layoutName / ss i n)
  (if (and layName (/= layName "") layoutName (/= layoutName ""))
    (progn
      (setq ss (ssget "_X" (list (cons 8 layName) (cons 410 layoutName))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (entdel (ssname ss i))
            (setq i (1+ i))
          )
        )
      )
    )
  )
)

(defun AS:update-table-guide-rect (rectLay bounds /)
  ;; Reemplaza SOLO el rectangulo guia del sector por otro con el bbox exacto
  ;; de la tabla. La capa guia mantiene color cian y Plot=No.
  (if (and rectLay (/= rectLay "") bounds)
    (progn
      (AS:clear-layer rectLay)
      (AS:create-table-guide-rect
        (nth 0 bounds) (nth 1 bounds) (nth 2 bounds) (nth 3 bounds) rectLay)
      T
    )
    nil
  )
)

(defun AS:pp-paper-anchor-from-vp (vpEnt bounds layoutName /
                                    ed p10 vpW vpH modelW modelH margin
                                    left right bottom top mapScale paperLeft paperTop)
  ;; Recupera el ancla en Papel a partir del viewport y del ancho de la tabla.
  ;; El viewport se conserva y su altura se ajusta despues a la tabla compacta.
  (if (and vpEnt bounds layoutName)
    (progn
      (setq ed (entget vpEnt)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed))
            modelW (- (nth 2 bounds) (nth 0 bounds))
            modelH (- (nth 3 bounds) (nth 1 bounds))
            margin (if *TABLA_MARGEN_MM* *TABLA_MARGEN_MM* 1.0))
      (if (and p10 vpW vpH (> vpW (* 2.0 margin))
               (> modelW 1e-9) (> modelH 1e-9))
        (progn
          (setq left (- (car p10) (* 0.5 vpW))
                right (+ (car p10) (* 0.5 vpW))
                bottom (- (cadr p10) (* 0.5 vpH))
                top (+ (cadr p10) (* 0.5 vpH))
                mapScale (/ (- vpW (* 2.0 margin)) modelW)
                paperLeft (+ left margin)
                paperTop (- top margin))
          (setq *AS_PP_TARGET_LAYOUT* layoutName
                *AS_PP_MODEL_X1* (nth 0 bounds)
                *AS_PP_MODEL_Y2* (nth 3 bounds)
                *AS_PP_MAP_SCALE* mapScale
                *AS_PP_PAPER_LEFT* paperLeft
                *AS_PP_PAPER_TOP* paperTop)
          (list left bottom right top paperLeft paperTop mapScale)
        )
        nil
      )
    )
    nil
  )
)

(defun AS:pp-fit-viewport-height-to-table (vpEnt bounds / ed p10 vpW vpH modelW modelH margin mapScale
                                                  top newH newP10 status lay layObj layEd layFlags
                                                  layerLocked locked obj acad doc oldMS oldActive
                                                  resMS resActive resDisp resH resC checkH ok activeOK restoreOK)
  ;; Ajusta el marco fisico del PViewport y conserva su borde superior.
  ;; AutoCAD exige activar el PViewport (ActivePViewport) para reflejar cambios.
  (if (and vpEnt bounds)
    (progn
      (command "_.PSPACE")
      (setq ed (entget vpEnt)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed))
            modelW (- (nth 2 bounds) (nth 0 bounds))
            modelH (- (nth 3 bounds) (nth 1 bounds))
            margin (if *TABLA_MARGEN_MM* *TABLA_MARGEN_MM* 0.75)
            lay (cdr (assoc 8 ed))
            layObj (if lay (tblobjname "LAYER" lay) nil)
            layEd (if layObj (entget layObj) nil)
            layFlags (if layEd (cdr (assoc 70 layEd)) 0)
            layerLocked (/= 0 (logand layFlags 4))
            status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
            locked (/= 0 (logand status 16384)))
      (if (and p10 vpW vpH (> vpW (* 2.0 margin))
               (> modelW 1e-9) (> modelH 1e-9))
        (progn
          (if layerLocked
            (entmod (AS:set-dxf layEd 70 (logand layFlags (~ 4))))
          )
          (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
          (setq mapScale (/ (- vpW (* 2.0 margin)) modelW)
                newH (+ (* modelH mapScale) (* 2.0 margin))
                newH (max 6.0 newH)
                top (+ (cadr p10) (* 0.5 vpH))
                newP10 (list (car p10) (- top (* 0.5 newH))
                             (if (caddr p10) (caddr p10) 0.0))
                ok nil activeOK nil restoreOK T
                acad (vlax-get-acad-object)
                doc (vla-get-ActiveDocument acad)
                oldMS (vl-catch-all-apply 'vlax-get-property (list doc 'MSpace))
                oldActive (vl-catch-all-apply 'vlax-get-property (list doc 'ActivePViewport))
                obj (vl-catch-all-apply 'vlax-ename->vla-object (list vpEnt)))
          (if (not (vl-catch-all-error-p obj))
            (progn
              ;; Si una version anterior lo dejo apagado, enciendelo antes de activarlo.
              (setq resDisp (vl-catch-all-apply 'vla-Display (list obj :vlax-true)))
              ;; Activa el viewport objetivo; conserva y restaura el viewport activo.
              (if (or (vl-catch-all-error-p oldMS) (= oldMS :vlax-false))
                (vl-catch-all-apply 'vlax-put-property (list doc 'MSpace :vlax-true))
              )
              (setq resActive (vl-catch-all-apply 'vlax-put-property
                                  (list doc 'ActivePViewport obj)))
              (if (not (vl-catch-all-error-p resActive)) (setq activeOK T))
              ;; Mantiene MSpace activo durante la edicion del PViewport.
              (setq resH (vl-catch-all-apply 'vla-put-Height (list obj newH))
                    resC (vl-catch-all-apply 'vla-put-Center
                           (list obj (vlax-3d-point (car newP10) (cadr newP10) (caddr newP10)))))
              (if (and (not (vl-catch-all-error-p resH))
                       (not (vl-catch-all-error-p resC)))
                (progn (vla-Update obj) (entupd vpEnt))
              )
              ;; Regresa al viewport que estaba activo antes de esta rutina.
              (if (and (not (vl-catch-all-error-p oldActive)) oldActive)
                (progn
                  (setq resMS (vl-catch-all-apply 'vlax-put-property (list doc 'MSpace :vlax-true)))
                  (setq restoreOK
                    (not (vl-catch-all-error-p
                      (vl-catch-all-apply 'vlax-put-property
                        (list doc 'ActivePViewport oldActive)))))
                )
              )
              (vl-catch-all-apply 'vlax-put-property (list doc 'MSpace :vlax-false))
              (vlax-release-object obj)
            )
          )
          ;; Verificacion y respaldo DXF de grupos 10/41.
          (setq checkH (cdr (assoc 41 (entget vpEnt))))
          (if (and checkH (< (abs (- checkH newH)) 0.05))
            (setq ok T)
            (progn
              (setq ed (entget vpEnt)
                    ed (AS:set-dxf ed 10 newP10)
                    ed (AS:set-dxf ed 41 newH))
              (if (entmod ed) (entupd vpEnt))
              (setq checkH (cdr (assoc 41 (entget vpEnt))))
              (if (and checkH (< (abs (- checkH newH)) 0.05)) (setq ok T))
            )
          )
          (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
          (if layerLocked
            (entmod (AS:set-dxf (entget layObj) 70 layFlags))
          )
          (if ok
            (princ (strcat "\n[TABLA] Marco fisico " lay " ajustado y verificado: "
                           (rtos vpW 2 2) " x " (rtos checkH 2 2) " mm."
                           (if activeOK " ActivePViewport activado." " Ajuste DXF verificado.")))
            (princ (strcat "\n[ERROR TABLA] No se pudo verificar el nuevo alto del viewport " lay ". Esperado="
                           (rtos newH 2 3) " mm; actual=" (if checkH (rtos checkH 2 3) "n/d") "."))
          )
          ok
        )
        (progn
          (princ "\n[ERROR TABLA] Dimensiones invalidas del viewport o de la tabla.")
          nil
        )
      )
    )
    nil
  )
)
(defun AS:pp-paper-bounds-from-model (bounds / p1 p2)
  (if (and bounds *AS_PP_TARGET_LAYOUT* (/= (strcase *AS_PP_TARGET_LAYOUT*) "MODEL"))
    (progn
      (setq p1 (AS:pp-map-point (list (nth 0 bounds) (nth 1 bounds)))
            p2 (AS:pp-map-point (list (nth 2 bounds) (nth 3 bounds))))
      (list (car p1) (cadr p1) (car p2) (cadr p2))
    )
    nil
  )
)

(defun AS:pp-resize-vp-clip (vpEnt paperBounds / vpEd clipEn clipEd lay layoutName pts newClip newEd ok)
  ;; Algunos PViewport tienen un contorno de recorte independiente (DXF 340).
  ;; Cambiar Height no cambia ese poligono; se sustituye por el bbox de la tabla.
  (setq vpEd (entget vpEnt)
        clipEn (cdr (assoc 340 vpEd)))
  (if (and clipEn paperBounds (setq clipEd (entget clipEn))
           (member (cdr (assoc 0 clipEd)) '("LWPOLYLINE" "POLYLINE")))
    (progn
      (setq lay (cdr (assoc 8 clipEd))
            layoutName (cdr (assoc 410 vpEd))
            pts (list (list (nth 0 paperBounds) (nth 1 paperBounds))
                      (list (nth 2 paperBounds) (nth 1 paperBounds))
                      (list (nth 2 paperBounds) (nth 3 paperBounds))
                      (list (nth 0 paperBounds) (nth 3 paperBounds)))
            newEd (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") '(67 . 1)
                        (cons 410 layoutName) (cons 8 lay) '(62 . 4) '(370 . 0)
                        '(100 . "AcDbPolyline") '(90 . 4) '(70 . 1)))
      (foreach p pts (setq newEd (append newEd (list (cons 10 p)))))
      (setq newClip (entmakex newEd)
            ok nil)
      (if newClip
        (progn
          (setq vpEd (AS:set-dxf vpEd 340 newClip))
          (if (entmod vpEd)
            (progn
              (entupd vpEnt)
              (if (entget clipEn) (entdel clipEn))
              (setq ok T)
            )
            (entdel newClip)
          )
        )
      )
      ok
    )
    nil
  )
)

(defun AS:pp-blank-table-viewport (vpEnt / obj res state ed st ok emptyLayer layerOK)
  ;; Apaga el viewport dedicado despues de ajustarlo. VLA Display es el metodo
  ;; oficial; DXF 68=0 se aplica como respaldo y se verifica leyendo la entidad.
  (command "_.PSPACE")
  (setq emptyLayer *CAPA_VP_TABLA_VACIA*
        ok nil
        layerOK nil)
  (AS:ensure-layer-ex emptyLayer 7 nil 0)
  (setq layerOK (AS:set-vp-table-only-layers vpEnt (list emptyLayer)))
  (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list vpEnt)))
  (if (not (vl-catch-all-error-p obj))
    (progn
      (setq res (vl-catch-all-apply 'vla-Display (list obj :vlax-false)))
      (vl-catch-all-apply 'vla-Update (list obj))
      (vlax-release-object obj)
    )
  )
  ;; Verifica primero el estado real de DXF 68 y fuerza 0 si sigue encendido.
  (setq ed (entget vpEnt)
        st (if (assoc 68 ed) (cdr (assoc 68 ed)) 0))
  (if (/= st 0)
    (progn
      (setq ed (AS:set-dxf ed 68 0))
      (if (entmod ed) (entupd vpEnt))
    )
  )
  (setq ed (entget vpEnt)
        st (if (assoc 68 ed) (cdr (assoc 68 ed)) 0)
        obj (vl-catch-all-apply 'vlax-ename->vla-object (list vpEnt))
        state nil)
  (if (not (vl-catch-all-error-p obj))
    (progn
      (setq state (vl-catch-all-apply 'vlax-get-property (list obj 'ViewportOn)))
      (vlax-release-object obj)
    )
  )
  (if (and (= st 0)
           (or (null state) (vl-catch-all-error-p state) (= state :vlax-false)))
    (setq ok T)
  )
  (if ok
    (princ (strcat "\n[TABLA] Viewport " (cdr (assoc 5 (entget vpEnt))
                   ) " apagado y verificado (DXF 68=0)."))
    (princ (strcat "\n[ERROR TABLA] No se pudo apagar viewport "
                   (cdr (assoc 5 (entget vpEnt)))
                   " | DXF68=" (itoa st)
                   " | aislamiento-capas=" (if layerOK "OK" "no verificado") "."))
  )
  ok
)

(defun AS:pp-abort-model-table (tableLay /)
  ;; Si no se puede garantizar el orden de ploteo, elimina la tabla temporal
  ;; que se dibujo en Modelo para calcular su altura. Asi no queda sobre el mapa.
  (if (and tableLay (/= tableLay ""))
    (AS:clear-layer tableLay)
  )
  (princ "\n[TABLA ABORTADA] No se genero la tabla final: no se pudo verificar el orden de trazado.")
  nil
)

(defun AS:pp-adjust-all-table-viewports (layoutName modelBounds / ss i en ed lay paperBounds nFit nBlank okFit okBlank)
  ;; Procesa TODOS los viewports de las dos capas dedicadas. Asi no queda un
  ;; segundo CUADROS superpuesto mostrando el mapa o conservando el marco alto.
  (setq nFit 0 nBlank 0
        paperBounds (AS:pp-paper-bounds-from-model modelBounds)
        ss (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 layoutName))))
  ;; Estas capas son solo marcos de viewport: nunca deben imprimirse.
  (AS:ensure-layer-ex *CAPA_VP_TABLA_ALT* *CUADRO_COLOR_ACI* nil 0)
  (AS:ensure-layer-ex *CAPA_VP_TABLA* *CUADRO_COLOR_ACI* nil 0)
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq en (ssname ss i)
              ed (entget en)
              lay (strcase (cdr (assoc 8 ed))))
        (if (member lay (list (strcase *CAPA_VP_TABLA*) (strcase *CAPA_VP_TABLA_ALT*)))
          (progn
            (setq okFit (AS:pp-fit-viewport-height-to-table en modelBounds))
            (if okFit (setq nFit (1+ nFit)))
            ;; Corrige tambien el contorno clip si el PViewport esta recortado.
            (if paperBounds (AS:pp-resize-vp-clip en paperBounds))
            (setq okBlank (AS:pp-blank-table-viewport en))
            (if okBlank (setq nBlank (1+ nBlank)))
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (princ (strcat "\n[TABLA] Viewports dedicados encontrados="
                 (if ss (itoa (sslength ss)) "0")
                 " | marcos ajustados=" (itoa nFit)
                 " | contenidos apagados=" (itoa nBlank) "."))
  (list nFit nBlank)
)

(defun AS:pp-paper-layer-bounds (layName layoutName / ss i en ed p1 p2 pt minx miny maxx maxy)
  ;; Obtiene el marco de la tabla existente usando sus cuatro LINE exteriores.
  (setq ss (ssget "_X" (list '(0 . "LINE") (cons 8 layName) (cons 410 layoutName)))
        minx nil miny nil maxx nil maxy nil)
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq en (ssname ss i) ed (entget en)
              p1 (cdr (assoc 10 ed)) p2 (cdr (assoc 11 ed)))
        (foreach pt (list p1 p2)
          (if pt
            (progn
              (setq minx (if minx (min minx (car pt)) (car pt))
                    miny (if miny (min miny (cadr pt)) (cadr pt))
                    maxx (if maxx (max maxx (car pt)) (car pt))
                    maxy (if maxy (max maxy (cadr pt)) (cadr pt)))
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (if (and minx miny maxx maxy (> (- maxx minx) 1.0) (> (- maxy miny) 1.0))
    (list minx miny maxx maxy)
    nil
  )
)

(defun AS:pp-paper-anchor-from-existing-table (layName layoutName bounds / bb modelW modelH mapScale paperH)
  ;; Permite regenerar una tabla si el viewport ya fue eliminado en una ejecucion anterior.
  (setq bb (AS:pp-paper-layer-bounds layName layoutName)
        modelW (- (nth 2 bounds) (nth 0 bounds))
        modelH (- (nth 3 bounds) (nth 1 bounds)))
  (if (and bb (> modelW 1e-9) (> modelH 1e-9))
    (progn
      (setq mapScale (/ (- (nth 2 bb) (nth 0 bb)) modelW)
            paperH (* modelH mapScale))
      (setq *AS_PP_TARGET_LAYOUT* layoutName
            *AS_PP_MODEL_X1* (nth 0 bounds)
            *AS_PP_MODEL_Y2* (nth 3 bounds)
            *AS_PP_MAP_SCALE* mapScale
            *AS_PP_PAPER_LEFT* (nth 0 bb)
            *AS_PP_PAPER_TOP* (nth 3 bb))
      ;; Limpiar el bbox anterior y tambien el espacio que necesite la nueva altura.
      (list (- (nth 0 bb) 1.5) (- (nth 3 bb) paperH 1.5)
            (+ (nth 2 bb) 1.5) (+ (nth 3 bb) 1.5)
            (nth 0 bb) (nth 3 bb) mapScale)
    )
    nil
  )
)

(defun AS:pp-clear-paper-window (layoutName win /
                                p1 p2 ss i en ed typ lay layObj layEd flg
                                lockedLayers oldRec nDel vpSS vpI vpEd clipEn protectedClips)
  ;; La zona del cuadro de datos es exclusiva para la tabla. Borra restos de
  ;; ejecuciones anteriores, pero PROTEGE cada poligono de recorte enlazado a
  ;; un PViewport mediante el grupo DXF 340. La limpieza antigua lo borraba.
  (if (and layoutName win)
    (progn
      (setq protectedClips nil
            vpSS (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 layoutName))))
      (if vpSS
        (progn
          (setq vpI 0)
          (while (< vpI (sslength vpSS))
            (setq vpEd (entget (ssname vpSS vpI))
                  clipEn (cdr (assoc 340 vpEd)))
            (if (and clipEn (entget clipEn))
              (setq protectedClips (cons clipEn protectedClips))
            )
            (setq vpI (1+ vpI))
          )
        )
      )
      (setq p1 (trans (list (+ (nth 0 win) 0.35) (+ (nth 1 win) 0.35) 0.0) 0 1)
            p2 (trans (list (- (nth 2 win) 0.35) (- (nth 3 win) 0.35) 0.0) 0 1)
            ss (ssget "_C" p1 p2 (list (cons 410 layoutName)))
            lockedLayers nil nDel 0)
      (if ss
        (progn
          (setq i 0)
          (while (< i (sslength ss))
            (setq en (ssname ss i) ed (entget en)
                  typ (cdr (assoc 0 ed))
                  lay (cdr (assoc 8 ed)))
            ;; No borrar viewport ni su contorno de recorte asociado.
            (if (and typ (/= typ "VIEWPORT") (not (member en protectedClips)))
              (progn
                (if (and lay (setq layObj (tblobjname "LAYER" lay)))
                  (progn
                    (setq layEd (entget layObj)
                          flg (cdr (assoc 70 layEd)))
                    (if (/= 0 (logand flg 4))
                      (if (null (assoc lay lockedLayers))
                        (progn
                          (setq lockedLayers (cons (cons lay flg) lockedLayers))
                          (entmod (AS:set-dxf layEd 70 (logand flg (~ 4))))
                        )
                      )
                    )
                  )
                )
                (if (entdel en) (setq nDel (1+ nDel)))
              )
            )
            (setq i (1+ i))
          )
          (foreach oldRec lockedLayers
            (if (setq layObj (tblobjname "LAYER" (car oldRec)))
              (entmod (AS:set-dxf (entget layObj) 70 (cdr oldRec)))
            )
          )
        )
      )
      (princ (strcat "\n[TABLA] Objetos antiguos limpiados en Papel: " (itoa nDel)
                     " | recortes de viewport protegidos: " (itoa (length protectedClips)) "."))
    )
  )
)
(defun c:DIAG_TABLA_VP (/ tab ss i en ed lay p10 w h clip obj state layerEd plotFlag n)
  (setq tab (getvar "CTAB") n 0)
  (if (/= (strcase tab) "MODEL")
    (progn
      (setq ss (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 tab))))
      (if ss
        (progn
          (setq i 0)
          (while (< i (sslength ss))
            (setq en (ssname ss i)
                  ed (entget en)
                  lay (cdr (assoc 8 ed)))
            (if (member (strcase lay)
                        (list (strcase *CAPA_VP_TABLA*) (strcase *CAPA_VP_TABLA_ALT*)))
              (progn
                (setq p10 (cdr (assoc 10 ed))
                      w (cdr (assoc 40 ed))
                      h (cdr (assoc 41 ed))
                      clip (cdr (assoc 340 ed))
                      obj (vl-catch-all-apply 'vlax-ename->vla-object (list en))
                      state "n/d")
                (if (not (vl-catch-all-error-p obj))
                  (progn
                    (setq state (vl-catch-all-apply 'vlax-get-property (list obj 'ViewportOn)))
                    (if (vl-catch-all-error-p state) (setq state "error")
                      (setq state (if (= state :vlax-true) "ON" "OFF")))
                    (vlax-release-object obj)
                  )
                )
                (setq layerEd (tblsearch "LAYER" lay)
                      plotFlag (if (assoc 290 layerEd) (cdr (assoc 290 layerEd)) 1))
                (princ (strcat "\n[DIAG VP] handle=" (cdr (assoc 5 ed))
                               " | capa=" lay
                               " | ancho=" (rtos w 2 2)
                               " | alto=" (rtos h 2 2)
                               " | centro=" (rtos (car p10) 2 2) "," (rtos (cadr p10) 2 2)
                               " | display=" state
                               " | DXF68=" (itoa (if (assoc 68 ed) (cdr (assoc 68 ed)) -99))
                               " | clip340=" (if clip (cdr (assoc 5 (entget clip))) "NO")
                               " | plot-capa=" (itoa plotFlag)))
                (setq n (1+ n))
              )
            )
            (setq i (1+ i))
          )
        )
      )
      (if (= n 0)
        (princ "\n[DIAG TABLA] No hay viewports en CUADROS/AUTO_VP_TABLA para este layout.")
        (princ (strcat "\n[DIAG TABLA] Total de viewports de tabla: " (itoa n) "."))
      )
    )
    (princ "\n[DIAG TABLA] Cambia primero al layout del sector.")
  )
  (princ)
)
(defun AS:pp-delete-table-viewports (layoutName / ss i en layObj layEd flg nVp)
  ;; Elimina todos los viewports reservados para la tabla en ese layout.
  ;; La tabla ya es geometria nativa de Papel; no necesita un MVIEW debajo.
  (if (setq layObj (tblobjname "LAYER" *CAPA_VP_TABLA*))
    (progn
      (setq layEd (entget layObj)
            flg (cdr (assoc 70 layEd)))
      (if (/= 0 (logand flg 4))
        (entmod (AS:set-dxf layEd 70 (logand flg (~ 4))))
      )
    )
  )
  (setq ss (ssget "_X" (list '(0 . "VIEWPORT")
                              (cons 8 *CAPA_VP_TABLA*)
                              (cons 410 layoutName)))
        nVp 0)
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq en (ssname ss i))
        (if (entdel en) (setq nVp (1+ nVp)))
        (setq i (1+ i))
      )
    )
  )
  (princ (strcat "\n[TABLA] Viewports residuales eliminados: " (itoa nVp) "."))
)

(defun AS:ensure-vertex-bold-style (/ name rec obj)
  (setq name "AS_VERTICES_BOLD"
        rec (tblsearch "STYLE" name))
  (if (null rec)
    (entmake
      (list '(0 . "STYLE") '(100 . "AcDbSymbolTableRecord")
            '(100 . "AcDbTextStyleTableRecord") (cons 2 name)
            '(70 . 0) '(40 . 0.0) '(41 . 1.0) '(50 . 0.0)
            '(71 . 0) '(42 . 2.5) '(3 . "arialbd.ttf") '(4 . "")))
    (progn
      (setq obj (tblobjname "STYLE" name))
      (if obj
        (progn
          (setq rec (entget obj))
          (if (/= (strcase (cdr (assoc 3 rec))) "ARIALBD.TTF")
            (progn
              (setq rec (AS:set-dxf rec 3 "arialbd.ttf"))
              (entmod rec)))))))
  (if (tblsearch "STYLE" name) name "STANDARD")
)

(defun AS:median-number (values / sorted n)
  (if values
    (progn
      (setq sorted (vl-sort values '<)
            n (length sorted))
      (nth (fix (/ n 2)) sorted))
    0.0)
)

(defun AS:adaptive-vertex-mm (pts sc / n i a b lengths medPaper)
  ;; Escala global de los numeros segun el tamaño impreso tipico de los lados.
  (setq n (length pts) i 0 lengths nil)
  (while (< i n)
    (setq a (nth i pts) b (nth (if (= i (1- n)) 0 (1+ i)) pts))
    (setq lengths (cons (* (AS:dist2d a b) (/ 1000.0 (max 1.0 sc))) lengths))
    (setq i (1+ i)))
  (setq medPaper (AS:median-number lengths))
  ;; Rango aumentado respecto de v34: los numeros deben dominar visualmente
  ;; a las distancias y conservar lectura al imprimir A3.
  (cond ((< medPaper 5.0) 1.20)
        ((< medPaper 10.0) 1.35)
        ((< medPaper 20.0) 1.50)
        ((< medPaper 35.0) 1.65)
        ((< medPaper 55.0) 1.85)
        (T 2.00))
)

(defun AS:without-layer (layers target / out item)
  (setq out nil)
  (foreach item layers
    (if (or (null target) (/= (strcase item) (strcase target)))
      (setq out (append out (list item)))))
  out
)

(defun AS:vp-model-bounds (vpEnt / ed p10 vpW vpH viewH center sf halfW halfH)
  (if (and vpEnt (setq ed (entget vpEnt)))
    (progn
      (setq p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed))
            viewH (cdr (assoc 45 ed))
            center (AS:vp-model-center vpEnt))
      (if (and p10 vpW vpH viewH (> vpW 0.0) (> vpH 0.0) (> viewH 0.0))
        (progn
          (setq sf (/ vpH viewH)
                halfW (/ vpW (* 2.0 sf))
                halfH (/ viewH 2.0))
          (list (- (car center) halfW) (- (cadr center) halfH)
                (+ (car center) halfW) (+ (cadr center) halfH)))
        nil))
    nil)
)

(defun AS:digits-suffix-before (s endPos / i out started done ch code)
  (setq i endPos out "" started nil done nil)
  (while (and (>= i 1) (not done))
    (setq ch (substr s i 1) code (ascii ch))
    (if (and (>= code 48) (<= code 57))
      (setq out (strcat ch out) started T)
      (if started (setq done T)))
    (setq i (1- i)))
  out
)

(defun AS:digits-first-run-after (s startPos / i n out started code ch)
  (setq i startPos n (strlen s) out "" started nil)
  (while (and (<= i n) (or (not started)
                            (and (>= (ascii (substr s i 1)) 48)
                                 (<= (ascii (substr s i 1)) 57))))
    (setq ch (substr s i 1) code (ascii ch))
    (if (and (>= code 48) (<= code 57))
      (setq out (strcat out ch) started T)
      (if started (setq i (1+ n))))
    (setq i (1+ i)))
  out
)

(defun AS:parse-km20 (raw / s plus kmStr mStr km meters total)
  ;; La reticula solicitada toma como anclaje 68+750: 68+750, +770, +790...
  ;; En kilometraje absoluto equivale a total mod 20 = 10.
  (setq s (if raw raw "")
        s (vl-string-translate " 	" "" s)
        plus (AS:str-pos "+" s))
  (if plus
    (progn
      (setq kmStr (AS:digits-suffix-before s plus)
            mStr (AS:digits-first-run-after s (+ plus 2)))
      (if (and (/= kmStr "") (= (strlen mStr) 3))
        (progn
          (setq km (atoi kmStr) meters (atoi mStr)
                total (+ (* km 1000) meters))
          (if (= (rem total 20) 10)
            (strcat (itoa km) "+"
                    (cond ((< meters 10) (strcat "00" (itoa meters)))
                          ((< meters 100) (strcat "0" (itoa meters)))
                          (T (itoa meters))))
            nil))
        nil))
    nil)
)

(defun AS:draw-km-marker (pt h lay / x y z half radius)
  ;; Marca exacta del kilometraje: cruz y aro centrados en el punto original.
  ;; El tamaño se expresa en función de la altura de papel del rótulo.
  (if (and pt (numberp h) (> h 0.0) lay (/= lay ""))
    (progn
      (setq x (car pt) y (cadr pt) z (if (caddr pt) (caddr pt) 0.0)
            half (* 0.28 h)
            radius (* 0.14 h))
      ;; Cruz horizontal.
      (entmakex
        (list '(0 . "LINE") '(100 . "AcDbEntity") '(410 . "Model")
              (cons 8 lay) '(62 . 1) '(370 . 18) '(100 . "AcDbLine")
              (cons 10 (list (- x half) y z))
              (cons 11 (list (+ x half) y z))))
      ;; Cruz vertical.
      (entmakex
        (list '(0 . "LINE") '(100 . "AcDbEntity") '(410 . "Model")
              (cons 8 lay) '(62 . 1) '(370 . 18) '(100 . "AcDbLine")
              (cons 10 (list x (- y half) z))
              (cons 11 (list x (+ y half) z))))
      ;; Aro: el centro del círculo representa la progresiva exacta.
      (entmakex
        (list '(0 . "CIRCLE") '(100 . "AcDbEntity") '(410 . "Model")
              (cons 8 lay) '(62 . 1) '(370 . 18) '(100 . "AcDbCircle")
              (cons 10 (list x y z)) (cons 40 radius)))
      T
    )
  )
)

(defun AS:copy-km20-labels (code layoutName vpEnt sc vertMm / lay suffix bounds ss i n en ed pt raw label
                                obj cp newEn newEd h copied failed oldTab putLay)
  ;; Copias por layout: la altura de Modelo se adapta a la escala de esa hoja.
  (vl-load-com)
  (setq suffix (if (= (strcase layoutName) (strcase code)) "01"
                 (substr layoutName (max 1 (- (strlen layoutName) 1)) 2))
        lay (strcat "AUTO_SEC_" code "_KM20_" suffix)
        bounds (AS:vp-model-bounds vpEnt)
        oldTab (getvar "CTAB") copied 0 failed 0)
  (setq *AS_LAST_KM_LAYER* lay)
  (setvar "CTAB" "Model")
  (AS:ensure-layer-ex lay 7 0 1)
  (AS:clear-layer lay)
  (setq h (* vertMm (/ sc 1000.0))
        ss (ssget "_X" (list '(0 . "MTEXT") '(8 . "C-ROAD-STAN-MAJR") '(410 . "Model"))))
  (if (and ss bounds)
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              pt (cdr (assoc 10 ed))
              raw (AS:text-full ed)
              label (AS:parse-km20 raw))
        (if (and pt label
                 (>= (car pt) (nth 0 bounds)) (<= (car pt) (nth 2 bounds))
                 (>= (cadr pt) (nth 1 bounds)) (<= (cadr pt) (nth 3 bounds)))
          (progn
            (setq obj (vlax-ename->vla-object en)
                  cp (vl-catch-all-apply 'vla-Copy (list obj)))
            (if (vl-catch-all-error-p cp)
              (setq failed (1+ failed))
              (progn
                (setq putLay (vl-catch-all-apply 'vlax-put-property (list cp 'Layer lay))
                      newEn (vlax-vla-object->ename cp))
                (if (or (vl-catch-all-error-p putLay) (null newEn))
                  (setq failed (1+ failed))
                  (progn
                    (setq newEd (entget newEn)
                          newEd (AS:set-dxf newEd 8 lay)
                          newEd (AS:set-dxf newEd 40 h)
                          newEd (AS:set-dxf newEd 41
                                  (max (if (assoc 41 newEd) (cdr (assoc 41 newEd)) 0.0)
                                       (* h 8.5))))
                    (if (entmod newEd)
                      (progn
                        (AS:set-mtext-str newEn label)
                        (AS:blacken-ent newEn 13)
                        ;; La marca se centra en la coordenada de inserción original,
                        ;; no en el inicio visual del texto ni en su caja envolvente.
                        (AS:draw-km-marker pt h lay)
                        (setq copied (1+ copied)))
                      (setq failed (1+ failed)))))
                (vlax-release-object cp)))
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (if (> copied 0)
    (princ (strcat "\n[KM20] " layoutName ": " (itoa copied)
                   " progresivas filtradas de C-ROAD-STAN-MAJR en " lay "."))
    (princ (strcat "\n[KM20] " layoutName ": no se encontraron progresivas elegibles dentro del viewport.")))
  (if (> failed 0) (princ (strcat "\n[KM20] Copias fallidas: " (itoa failed) ".")))
  (list lay copied failed)
)


(defun AS:clear-giant-km20-layers (code panelCount / i sx lay)
  ;; Elimina copias parciales KM20 si la rutina COM se interrumpe.
  (setq i 1)
  (while (<= i (max 1 panelCount))
    (setq sx (if (< i 10) (strcat "0" (itoa i)) (itoa i))
          lay (strcat "AUTO_SEC_" code "_KM20_" sx))
    (AS:clear-layer lay)
    (setq i (1+ i)))
  T
)

(defun AS:copy-km20-labels-giant (code pageRecords vpMain sc vertMm /
                                  ed vpW vpH halfW halfH ss i n en entEd pt raw label
                                  pageNo rec center x1 y1 x2 y2 chosen lay h obj cp newEn newEd
                                  putLay copied failed oldTab result)
  (vl-load-com)
  (setq oldTab (getvar "CTAB")
        ed (if vpMain (entget vpMain) nil)
        vpW (if ed (cdr (assoc 40 ed)) nil)
        vpH (if ed (cdr (assoc 41 ed)) nil)
        halfW (if (and (numberp vpW) (numberp sc) (> sc 0.0)) (* 0.5 vpW (/ sc 1000.0)) nil)
        halfH (if (and (numberp vpH) (numberp sc) (> sc 0.0)) (* 0.5 vpH (/ sc 1000.0)) nil)
        h (* vertMm (/ sc 1000.0))
        copied 0 failed 0)
  (if (not (and pageRecords halfW halfH (> h 0.0)))
    (progn
      (princ "\n[ERROR KM20 UNICO] No se pudo calcular el area de los viewports.")
      nil)
    (progn
      (setq pageNo 1)
      (foreach rec pageRecords
        (setq lay (strcat "AUTO_SEC_" code "_KM20_"
                    (if (< pageNo 10) (strcat "0" (itoa pageNo)) (itoa pageNo))))
        (AS:ensure-layer-ex lay 7 0 1)
        (AS:clear-layer lay)
        (setq pageNo (1+ pageNo)))
      (setvar "CTAB" "Model")
      (setq ss (ssget "_X" (list '(0 . "MTEXT") '(8 . "C-ROAD-STAN-MAJR") '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i)
                  entEd (entget en)
                  pt (cdr (assoc 10 entEd))
                  raw (AS:text-full entEd)
                  label (AS:parse-km20 raw)
                  chosen nil pageNo 1)
            (if (and pt label)
              (foreach rec pageRecords
                (if (null chosen)
                  (progn
                    (setq center (nth 1 rec)
                          x1 (- (car center) halfW) x2 (+ (car center) halfW)
                          y1 (- (cadr center) halfH) y2 (+ (cadr center) halfH))
                    (if (and (>= (car pt) x1) (<= (car pt) x2)
                             (>= (cadr pt) y1) (<= (cadr pt) y2))
                      (setq chosen pageNo)))
                (setq pageNo (1+ pageNo))))
            (if chosen
              (progn
                (setq lay (strcat "AUTO_SEC_" code "_KM20_"
                            (if (< chosen 10) (strcat "0" (itoa chosen)) (itoa chosen)))
                      obj (vlax-ename->vla-object en)
                      cp (vl-catch-all-apply 'vla-Copy (list obj)))
                (if (vl-catch-all-error-p cp)
                  (setq failed (1+ failed))
                  (progn
                    (setq putLay (vl-catch-all-apply 'vlax-put-property (list cp 'Layer lay))
                          newEn (if (not (vl-catch-all-error-p putLay))
                                  (vl-catch-all-apply 'vlax-vla-object->ename (list cp)) nil))
                    (if (or (vl-catch-all-error-p putLay) (null newEn)
                            (vl-catch-all-error-p newEn))
                      (setq failed (1+ failed))
                      (progn
                        (setq newEd (entget newEn)
                              newEd (AS:set-dxf newEd 8 lay)
                              newEd (AS:set-dxf newEd 40 h)
                              newEd (AS:set-dxf newEd 41
                                      (max (if (assoc 41 newEd) (cdr (assoc 41 newEd)) 0.0)
                                           (* h 8.5))))
                        (if (entmod newEd)
                          (progn
                            (AS:set-mtext-str newEn label)
                            (AS:blacken-ent newEn 13)
                            (AS:draw-km-marker pt h lay)
                            (setq copied (1+ copied)))
                          (setq failed (1+ failed)))))
                    (vl-catch-all-apply 'vlax-release-object (list cp))))
              )
            (setq i (1+ i)))
        )
      )
      (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
      (princ (strcat "\n[KM20 MODELO UNICO] Copiadas=" (itoa copied)
                     " | errores=" (itoa failed) " | una sola exploracion del Modelo."))
      (list copied failed)
    )
  )
)
)
)

(defun AS:table-number-height-mm (layoutName vertexCount / vps vp ed vpH innerH totalRows rowH txtH)
  ;; Replica la formula de AS:pp-draw-table para que las anotaciones del mapa
  ;; tengan la misma altura fisica que los valores numericos de SU tabla.
  ;; La tabla se deja intacta.
  (setq vps (AS:find-vps layoutName)
        vp (nth 2 vps)
        ed (if vp (entget vp) nil)
        vpH (if ed (cdr (assoc 41 ed)) 0.0)
        innerH (max 0.1 (- vpH 3.0))
        totalRows (+ vertexCount 6)
        rowH (min (/ innerH (max 1 totalRows)) (* 2.25 *CUSTOM_TABLE_MM*))
        txtH (min *CUSTOM_TABLE_MM* (* 0.58 rowH)))
  ;; Desde 26 vertices la tabla ya no se comprime en el viewport CUADROS:
  ;; pasa a dos columnas en otra lamina y conserva el alto numerico base.
  (if (>= vertexCount 26)
    *CUSTOM_TABLE_MM*
    (if (> txtH 0.1) txtH *CUSTOM_TABLE_MM*))
)

(defun AS:point-in-owned-tile-p (pt rect full / x y x1 y1 x2 y2 eps)
  ;; Contencion inclusiva. La propiedad exclusiva de bordes compartidos se
  ;; resuelve con listas de indices ya dibujados, evitando omisiones en esquinas
  ;; donde la poligonal solo cruza una de las celdas adyacentes.
  (setq eps 1e-8 x (car pt) y (cadr pt)
        x1 (nth 0 rect) y1 (nth 1 rect)
        x2 (nth 2 rect) y2 (nth 3 rect))
  (and (>= x (- x1 eps)) (<= x (+ x2 eps))
       (>= y (- y1 eps)) (<= y (+ y2 eps)))
)


;; Asigna cada vertice y cada lado exactamente a una hoja.
;; Se conserva el primer panel coincidente para resolver bordes compartidos sin duplicar.
(defun AS:build-giant-panel-owners (pts polyIdx pageRecords /
                                      n idx pageNo rec rect prev next mid
                                      seenV seenD vOwners dOwners)
  (setq n (length pts) idx 0 pageNo 1
        seenV nil seenD nil vOwners nil dOwners nil)
  (foreach rec pageRecords
    (if (= (nth 7 rec) polyIdx)
      (progn
        (setq rect (nth 4 rec) idx 0)
        (while (< idx n)
          (if (and (AS:point-in-owned-tile-p (nth idx pts) rect nil)
                   (not (member idx seenV)))
            (setq seenV (cons idx seenV)
                  vOwners (cons (cons idx pageNo) vOwners)))
          (setq prev (nth idx pts)
                next (nth (if (= idx (1- n)) 0 (1+ idx)) pts)
                mid (list (* 0.5 (+ (car prev) (car next)))
                          (* 0.5 (+ (cadr prev) (cadr next)))))
          (if (and (AS:point-in-owned-tile-p mid rect nil)
                   (not (member idx seenD)))
            (setq seenD (cons idx seenD)
                  dOwners (cons (cons idx pageNo) dOwners)))
          (setq idx (1+ idx)))
      )
    )
    (setq pageNo (1+ pageNo)))
  (if (and (= (length seenV) n) (= (length seenD) n)
           (= (length vOwners) n) (= (length dOwners) n))
    (list (reverse vOwners) (reverse dOwners))
    nil)
)

;; Calcula de antemano la misma secuencia de paneles que usara CONFIGURAR_LAMINAS.
;; Devuelve T solo si hay subdivision real y todas las anotaciones tienen dueño.
(defun AS:prepare-giant-panel-plan (code polyLay /
                                     vps vpMain vpEd vpW vpH ss i n en rawPts cleanPts
                                     tiles tileRec tileIdx polyIdx polyList pageRecords
                                     owner owners ownerList pageCount anySplit failed)
  (setq *AS_GIANT_MODEL_ONCE* nil
        *AS_GIANT_PLAN_FAILED* nil
        *AS_GIANT_PAGE_RECORDS* nil
        *AS_GIANT_PANEL_OWNERS* nil
        *AS_GIANT_POLY_COUNT* 0
        vps (AS:find-vps code)
        vpMain (nth 0 vps)
        vpEd (if vpMain (entget vpMain) nil)
        vpW (if vpEd (cdr (assoc 40 vpEd)) nil)
        vpH (if vpEd (cdr (assoc 41 vpEd)) nil)
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model")))
        i 0 polyIdx 0 polyList nil pageRecords nil anySplit nil failed nil)
  (if (not (and ss (numberp vpW) (numberp vpH) (> vpW 0.0) (> vpH 0.0)))
    (progn
      ;; La prelectura no cambia la ruta normal si no hay datos suficientes
      ;; para clasificar un sector. El flujo original informara su propio error.
      (princ (strcat "\n[AVISO PLAN MULTIPANEL] Se omite la prelectura para " code
                     "; no se alterara el flujo normal."))
      nil)
    (progn
      (setq n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              rawPts (AS:poly-pts en))
        (if (and rawPts (>= (length rawPts) 3))
          (progn
            (setq polyIdx (1+ polyIdx)
                  cleanPts (AS:orient-cw (AS:clean-poly-pts rawPts *VERT_MIN_DIST*))
                  tiles (vl-catch-all-apply 'AS:build-view-pages (list cleanPts vpW vpH)))
            (if (or (null cleanPts) (< (length cleanPts) 3)
                    (vl-catch-all-error-p tiles)
                    (null tiles) (= (length tiles) 0))
              (setq failed T)
              (progn
                ;; FULLPP y el plan deben tener la misma secuencia de vertices.
                (setq polyList (append polyList (list cleanPts))
                      tileIdx 1)
                (if (> (length tiles) 1) (setq anySplit T))
                (foreach tileRec tiles
                  (setq pageRecords
                    (append pageRecords
                      (list (append tileRec (list polyIdx tileIdx (length tiles)))))
                        tileIdx (1+ tileIdx)))
              )
            )
          )
        )
        (setq i (1+ i)))
      (setq pageCount (length pageRecords)
            *AS_GIANT_POLY_COUNT* polyIdx
            *AS_GIANT_PAGE_RECORDS* pageRecords)
      (cond
        ;; Si una geometria no puede clasificarse, se detiene antes de FULLPP.
        ;; No se permite que un sector gigante caiga silenciosamente al flujo viejo.
        (failed
          (setq *AS_GIANT_PLAN_FAILED* T)
          (princ (strcat "\n[ERROR PLAN MULTIPANEL] Alguna polilinea no pudo prepararse con la misma secuencia de FULLPP en " code ".")))
        ;; Sin subdivision y sin errores, los sectores normales siguen por la ruta v74.1.
        ((not anySplit) nil)
        ((or (= polyIdx 0) (= pageCount 0))
          (setq *AS_GIANT_PLAN_FAILED* T)
          (princ (strcat "\n[ERROR PLAN MULTIPANEL] No hay paneles validos para " code ".")))
        ((> pageCount 99)
          (setq *AS_GIANT_PLAN_FAILED* T)
          (princ (strcat "\n[ERROR PLAN MULTIPANEL] " code " requiere " (itoa pageCount)
                         " laminas; el limite seguro es 99.")))
        (T
          (setq polyIdx 1 ownerList nil)
          (foreach cleanPts polyList
            (setq owner (AS:build-giant-panel-owners cleanPts polyIdx pageRecords))
            (if owner
              (setq ownerList (append ownerList (list owner)))
              (setq failed T))
            (setq polyIdx (1+ polyIdx)))
          (if (or failed (/= (length ownerList) *AS_GIANT_POLY_COUNT*))
            (progn
              (setq *AS_GIANT_PLAN_FAILED* T)
              (princ (strcat "\n[ERROR ASIGNACION MULTIPANEL] No se pudo asignar cada vertice y lado a una unica lamina de " code ".")))
            (progn
              (setq *AS_GIANT_PANEL_OWNERS* ownerList
                    *AS_GIANT_MODEL_ONCE* T)
              (princ (strcat "\n[PLAN MODELO UNICO OK] " code
                             " | intersecciones=" (itoa *AS_GIANT_POLY_COUNT*)
                             " | paneles=" (itoa pageCount)
                             " | cada vertice/lado tiene una unica lamina propietaria."))
              T)))
    )
  )
)
)

;; Compara el plan previo con la particion que CONFIGURAR_LAMINAS acaba de recalcular.
(defun AS:giant-page-plans-match-p (planned actual / i a b ra rb ok k)
  (setq i 0 ok (and planned actual (= (length planned) (length actual))))
  (while (and ok (< i (length planned)))
    (setq a (nth i planned) b (nth i actual)
          ra (nth 4 a) rb (nth 4 b) k 0)
    (if (or (/= (nth 7 a) (nth 7 b))
            (/= (nth 8 a) (nth 8 b))
            (/= (nth 9 a) (nth 9 b))
            (null ra) (null rb))
      (setq ok nil)
      (while (and ok (< k 4))
        (if (> (abs (- (nth k ra) (nth k rb))) 0.001) (setq ok nil))
        (setq k (1+ k))))
    (setq i (1+ i)))
  ok
)

;; Limpia solo anotaciones AUTO_SEC del sector; no toca geometria fuente GIS.
(defun AS:clear-giant-panel-annotation-output (code / i sx lay cleared)
  (setq cleared 0)
  (foreach lay
    (list (strcat "AUTO_SEC_" code "_VERT")
          (strcat "AUTO_SEC_" code "_VERT_HALO")
          (strcat "AUTO_SEC_" code "_ANOT_VERT")
          (strcat "AUTO_SEC_" code "_ANOT_VERT_HALO")
          (strcat "AUTO_SEC_" code "_ANOT_DIST")
          (strcat "AUTO_SEC_" code "_ANOT_DIST_HALO")
          (strcat "AUTO_SEC_" code "_KM20"))
    (if (tblsearch "LAYER" lay)
      (progn (AS:clear-layer lay) (setq cleared (1+ cleared))))
  )
  (setq i 1)
  (while (<= i 99)
    (setq sx (if (< i 10) (strcat "0" (itoa i)) (itoa i)))
    (foreach lay
      (list (strcat "AUTO_SEC_" code "_VTX_" sx)
            (strcat "AUTO_SEC_" code "_VTX_HALO_" sx)
            (strcat "AUTO_SEC_" code "_DST_" sx)
            (strcat "AUTO_SEC_" code "_KM20_" sx))
      (if (tblsearch "LAYER" lay)
        (progn (AS:clear-layer lay) (setq cleared (1+ cleared))))
    )
    (setq i (1+ i)))
  (princ (strcat "\n[LIMPIEZA MODELO UNICO] Capas de anotacion antiguas revisadas: "
                 (itoa cleared) "."))
  cleared
)

(defun AS:prepare-giant-panel-layers (code panelCount / i sx vLay hLay dLay)
  (setq i 1)
  (while (<= i panelCount)
    (setq sx (if (< i 10) (strcat "0" (itoa i)) (itoa i))
          vLay (strcat "AUTO_SEC_" code "_VTX_" sx)
          hLay (strcat "AUTO_SEC_" code "_VTX_HALO_" sx)
          dLay (strcat "AUTO_SEC_" code "_DST_" sx))
    (AS:ensure-layer-ex vLay 7 nil 1)
    (AS:ensure-layer-ex hLay 7 nil 1)
    (AS:ensure-layer-ex dLay 7 nil 1)
    (AS:clear-layer vLay)
    (AS:clear-layer hLay)
    (AS:clear-layer dLay)
    (setq i (1+ i)))
  T
)

(defun AS:draw-part-annotations (code sheetIndex pts sc layoutName tileRect /
                                  suffix vLay dLay haloLay n i prev next d vmm
                                  hVert hDist oldTab ss metrics fullRect
                                  vertexIdx edgeIdx mid annIdx)
  ;; Crea solo anotaciones cuya geometria pertenece a este panel.
  ;; La numeracion siempre usa el indice original de la polilinea completa.
  (setq suffix (if (< sheetIndex 10) (strcat "0" (itoa sheetIndex)) (itoa sheetIndex))
        vLay (strcat "AUTO_SEC_" code "_VTX_" suffix)
        haloLay (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
        dLay (strcat "AUTO_SEC_" code "_DST_" suffix)
        n (length pts) i 0 vmm (AS:table-number-height-mm layoutName (length pts))
        hVert (if (>= sc 400.0)
                (* (max 1.80 (* 1.10 vmm)) (/ sc 1000.0))
                (* (max 1.55 (* 1.05 vmm)) (/ sc 1000.0)))
        hDist (if (>= sc 400.0)
                (* (max 1.30 (min 1.45 (* 0.70 vmm))) (/ sc 1000.0))
                (* (max 1.15 (min 1.25 (* 0.72 vmm))) (/ sc 1000.0)))
        hVert (max hVert (* 1.35 hDist))
        oldTab (getvar "CTAB")
        metrics (AS:poly-metrics pts)
        fullRect (if metrics (list (nth 0 metrics) (nth 1 metrics)
                                  (nth 2 metrics) (nth 3 metrics)) tileRect)
        vertexIdx nil edgeIdx nil)
  (if (null tileRect) (setq tileRect fullRect))
  ;; Precalcular indices visibles: evita repetir la busqueda de colisiones
  ;; sobre cientos de entidades que pertenecen a otros paneles.
  (while (< i n)
    (if (and (AS:point-in-owned-tile-p (nth i pts) tileRect fullRect)
             (not (member i *AS_ANN_DONE_VERTICES*)))
      (setq vertexIdx (cons i vertexIdx)))
    (setq prev (nth i pts)
          next (nth (if (= i (1- n)) 0 (1+ i)) pts)
          mid (list (* 0.5 (+ (car prev) (car next)))
                    (* 0.5 (+ (cadr prev) (cadr next)))))
    (if (and (AS:point-in-owned-tile-p mid tileRect fullRect)
             (not (member i *AS_ANN_DONE_EDGES*)))
      (setq edgeIdx (cons i edgeIdx)))
    (setq i (1+ i))
  )
  (setq vertexIdx (reverse vertexIdx) edgeIdx (reverse edgeIdx)
        *AS_ANN_DONE_VERTICES* (append *AS_ANN_DONE_VERTICES* vertexIdx)
        *AS_ANN_DONE_EDGES* (append *AS_ANN_DONE_EDGES* edgeIdx))
  (setvar "CTAB" "Model")
  (AS:ensure-vertex-bold-style)
  (AS:ensure-layer-ex vLay 7 nil 1)
  (AS:ensure-layer-ex haloLay 7 nil 1)
  (AS:ensure-layer-ex dLay 7 nil 1)
  (AS:clear-layer vLay)
  (AS:clear-layer haloLay)
  (AS:clear-layer dLay)
  ;; Reserva unicamente progresivas cercanas a este panel.
  (setq *AS_ANN_BOXES* (AS:pp-road-label-boxes pts tileRect))
  ;; Los indices originales se conservan incluso cuando hay vertices omitidos.
  (foreach annIdx vertexIdx
    (AS:pp-vertex pts annIdx (1+ annIdx) sc vLay haloLay hVert)
  )
  ;; Cada lado se asigna al panel que contiene su punto medio.
  (foreach annIdx edgeIdx
    (setq prev (nth annIdx pts)
          next (nth (if (= annIdx (1- n)) 0 (1+ annIdx)) pts)
          d (AS:dist2d prev next))
    (AS:pp-distance prev next d sc dLay pts hDist)
  )
  ;; Orden de dibujo solo para las anotaciones creadas en este panel.
  (setq ss (ssget "_X" (list (cons 8 dLay) '(410 . "Model"))))
  (if ss (command "_.DRAWORDER" ss "" "_F"))
  (setq ss (ssget "_X" (list (cons 8 haloLay) '(410 . "Model"))))
  (if ss (command "_.DRAWORDER" ss "" "_F"))
  (setq ss (ssget "_X" (list (cons 8 vLay) '(410 . "Model"))))
  (if ss (command "_.DRAWORDER" ss "" "_F"))
  (princ (strcat "\n[ANOTACIONES PANEL] " layoutName
                 " | vertices=" (itoa (length vertexIdx))
                 " | lados=" (itoa (length edgeIdx))
                 " | numeracion original conservada."))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (list vLay dLay vmm haloLay)
)

(defun AS:pp-make-white-halo-text (str pt h rot lay / r d offsets off en ed p)
  ;; Ocho copias blancas en negrita crean un contorno/halo vectorial alrededor
  ;; del numero. Truecolor blanco evita que ACI 7 se imprima negro por CTB.
  (setq r (max (* 0.075 h) 0.012)
        d (* r 0.7071067812)
        offsets (list (list r 0.0) (list (- r) 0.0)
                      (list 0.0 r) (list 0.0 (- r))
                      (list d d) (list d (- d))
                      (list (- d) d) (list (- d) (- d))))
  (foreach off offsets
    (setq p (list (+ (car pt) (car off))
                  (+ (cadr pt) (cadr off))
                  (if (caddr pt) (caddr pt) 0.0))
          en (AS:pp-make-text-ex str p h rot lay 7 1
                 (AS:ensure-vertex-bold-style) 1.0))
    (if en
      (progn
        (setq ed (entget en)
              ed (AS:set-dxf ed 62 7)
              ed (AS:set-dxf ed 420 16777215)
              ed (AS:set-dxf ed 370 13))
        (if (entmod ed) (entupd en)))))
  T
)

(defun AS:pp-place-label (pt outAng str h lay haloLay pts / dirs radii ang rad q box chosen d)
  (setq dirs (list outAng (+ outAng 0.7853981634) (- outAng 0.7853981634)
                    (+ outAng 1.5707963268) (- outAng 1.5707963268)
                    (+ outAng 3.1415926536) (+ outAng 2.3561944902)
                    (- outAng 2.3561944902))
        radii (list (* 1.55 h) (* 2.1 h) (* 2.8 h) (* 3.6 h) (* 4.6 h))
        chosen nil)
  (foreach rad radii
    (foreach ang dirs
      (if (null chosen)
        (progn
          (setq q (list (+ (car pt) (* rad (cos ang)))
                        (+ (cadr pt) (* rad (sin ang))))
                box (AS:pp-text-box q h str 0.0))
          (if (and (not (AS:pp-collides box *AS_ANN_BOXES*))
                   (not (AS:pt-in-poly (car q) (cadr q) pts)))
            (setq chosen (list q box))
          )
        )
      )
    )
  )
  (if (null chosen)
    (progn
      (setq q (list (+ (car pt) (* 5.0 h (cos outAng)))
                    (+ (cadr pt) (* 5.0 h (sin outAng))))
            chosen (list q (AS:pp-text-box q h str 0.0)))
    )
  )
  ;; Primero el halo blanco; el numero negro en negrita se coloca encima.
  (AS:pp-make-white-halo-text str (car chosen) h 0.0 haloLay)
  (AS:pp-make-bold-text str (car chosen) h 0.0 lay 7 1)
  (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
)

(defun AS:pp-vertex (pts i num sc lay haloLay annH / n prev curr next dx1 dy1 l1 dx2 dy2 l2
                       nx1 ny1 nx2 ny2 ox oy ol ang h r)
  (setq n (length pts)
        prev (nth (if (= i 0) (1- n) (1- i)) pts)
        curr (nth i pts)
        next (nth (if (= i (1- n)) 0 (1+ i)) pts)
        dx1 (- (car curr) (car prev)) dy1 (- (cadr curr) (cadr prev))
        dx2 (- (car next) (car curr)) dy2 (- (cadr next) (cadr curr))
        l1 (max 1e-9 (sqrt (+ (* dx1 dx1) (* dy1 dy1))))
        l2 (max 1e-9 (sqrt (+ (* dx2 dx2) (* dy2 dy2))))
        nx1 (- (/ dy1 l1)) ny1 (/ dx1 l1)
        nx2 (- (/ dy2 l2)) ny2 (/ dx2 l2)
        ox (+ nx1 nx2) oy (+ ny1 ny2)
        ol (sqrt (+ (* ox ox) (* oy oy))))
  (if (< ol 1e-6) (setq ox nx2 oy ny2 ol 1.0))
  (setq ox (/ ox ol) oy (/ oy ol)
        ang (atan oy ox)
        h annH
        r (* *CUSTOM_CIRC_MM* (/ sc 1000.0)))
  ;; Altura exacta de la tabla numerica para esta lamina; no se reduce
  ;; en funcion de la longitud del lado, para mantener la misma lectura impresa.
  (setq h annH)
  (entmakex
    (list '(0 . "CIRCLE") '(100 . "AcDbEntity") '(410 . "Model")
          (cons 8 lay) '(62 . 6) '(370 . 13)
          '(100 . "AcDbCircle")
          (cons 10 (list (car curr) (cadr curr) 0.0))
          (cons 40 r)))
  (AS:pp-place-label curr ang (itoa num) h lay haloLay pts r)
)

(defun AS:pp-distance-v87 (a b dist sc lay pts annH / dx dy len ux uy nx ny ang h str mid
                         dirs offs tang q box chosen dir off shift width)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a))
        len (max 1e-9 (sqrt (+ (* dx dx) (* dy dy))))
        ux (/ dx len) uy (/ dy len)
        nx (- uy) ny ux
        ang (atan dy dx))
  ;; Mantener el texto de distancia siempre derecho: atan devuelve angulos
  ;; entre -PI y PI. Normalizar ambos sentidos evita textos boca abajo.
  (cond
    ((> ang 1.5707963268) (setq ang (- ang 3.1415926536)))
    ((< ang -1.5707963268) (setq ang (+ ang 3.1415926536)))
  )
  ;; Distancias con la misma altura impresa de los valores de la tabla.
  (setq h annH
        str (rtos dist 2 2)
        mid (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
        width (* h (max 1.0 (* 0.68 (strlen str))))
        dirs (list (list nx ny) (list (- nx) (- ny)))
        offs (list (* 1.35 h) (* 1.9 h) (* 2.6 h) (* 3.4 h))
        chosen nil)
  (foreach off offs
    (foreach dir dirs
      (foreach shift (list 0.0 (* 0.22 width) (* -0.22 width))
        (if (null chosen)
          (progn
            (setq q (list (+ (car mid) (* (car dir) off) (* ux shift))
                          (+ (cadr mid) (* (cadr dir) off) (* uy shift)))
                  box (AS:pp-text-box q h str ang))
            (if (not (AS:pp-collides box *AS_ANN_BOXES*))
              (setq chosen (list q box))
            )
          )
        )
      )
    )
  )
  (if (null chosen)
    (progn
      (setq q (list (+ (car mid) (* nx 4.0 h)) (+ (cadr mid) (* ny 4.0 h)))
            chosen (list q (AS:pp-text-box q h str ang)))
    )
  )
  (AS:pp-make-text str (car chosen) h ang lay 7 1)
  (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
)

(defun AS:pp-draw-table (rBox sc code rows area perimeter lay /
                           x1 y1 x2 y2 w h boxH innerBottom fillHeight textScale n totalRows rowH txtH headH titleH
                           ratios xs i x y rec rowTop sumTop bodyTop
                           baseTxt baseHead baseTitle tableH bounds bgPad maskEnt ssFront)
  ;; En tablas normales mantiene la altura compacta; en continuacion puede
  ;; repartir filas por toda la altura util del viewport grande.
  (setq fillHeight (and *AS_PP_FILL_TABLE_HEIGHT* T)
        textScale (if (and (numberp *AS_PP_TABLE_TEXT_SCALE*)
                           (> *AS_PP_TABLE_TEXT_SCALE* 0.1))
                    *AS_PP_TABLE_TEXT_SCALE* 1.0)
        x1 (+ (nth 0 rBox) (* 0.004 (- (nth 2 rBox) (nth 0 rBox))))
        x2 (- (nth 2 rBox) (* 0.004 (- (nth 2 rBox) (nth 0 rBox))))
        boxH (- (nth 3 rBox) (nth 1 rBox))
        y2 (- (nth 3 rBox) (* 0.004 boxH))
        innerBottom (+ (nth 1 rBox) (* 0.004 boxH))
        w (- x2 x1)
        h (if fillHeight (- y2 innerBottom) boxH)
        n (length rows)
        totalRows (+ n 6)
        baseTxt (* *CUSTOM_TABLE_MM* textScale (/ sc 1000.0))
        baseHead (* *CUSTOM_TABLE_HEAD_MM* textScale (/ sc 1000.0))
        baseTitle (* 1.90 textScale (/ sc 1000.0))
        ;; La continuacion estira sus filas para ocupar toda la altura util.
        rowH (if fillHeight (/ h (max 1 totalRows))
              (min (/ h totalRows) (* 2.25 baseTxt)))
        txtH (min baseTxt (* 0.58 rowH))
        headH (min baseHead (* 0.58 rowH))
        titleH (min baseTitle (* 0.58 rowH))
        tableH (* rowH totalRows)
        y1 (- y2 tableH)
        bounds (list x1 y1 x2 y2)
        ;; En continuacion, LADO necesita alojar identificadores de dos
        ;; vertices de tres cifras (p. ej. 404-405) sin tocar los separadores.
        ;; Se amplia de 10% a 15%; el ancho se recupera de forma moderada de
        ;; ANGULO, ESTE, NORTE y DIST. La altura de texto no se reduce.
        ;; La tabla normal mantiene exactamente sus proporciones anteriores.
        ratios (if fillHeight
                '(0.07 0.15 0.165 0.24 0.25 0.125)
                '(0.07 0.12 0.15 0.235 0.245 0.18))
        xs (list x1))
  ;; Fondo opaco blanco en Papel, por delante del viewport y debajo de la tabla.
  (setq maskEnt (AS:pp-make-table-white-solid bounds lay))
  ;; La primera pasada en Modelo solo calcula limites; no necesita mascara.
  (if (and *AS_PP_TARGET_LAYOUT* (/= (strcase *AS_PP_TARGET_LAYOUT*) "MODEL"))
    (if maskEnt
      (princ "\n[TABLA] Fondo blanco vectorial creado correctamente.")
      (princ "\n[ERROR] No se pudo crear el fondo blanco; no exportes este plano.")
    )
  )
  (setq x x1)
  (foreach ratio ratios
    (setq x (+ x (* w ratio))
          xs (append xs (list x)))
  )

  ;; Contorno y separadores horizontales compactos.
  (AS:pp-make-line (list x1 y2) (list x2 y2) lay 7 15)
  (AS:pp-make-line (list x1 y1) (list x2 y1) lay 7 15)
  (AS:pp-make-line (list x1 y1) (list x1 y2) lay 7 15)
  (AS:pp-make-line (list x2 y1) (list x2 y2) lay 7 15)
  (setq i 1)
  (while (< i totalRows)
    (setq y (- y2 (* i rowH)))
    (AS:pp-make-line (list x1 y) (list x2 y) lay 7 9)
    (setq i (1+ i))
  )

  ;; Columnas desde el encabezado hasta el final de los datos.
  ;; Las dos filas del resumen quedan fusionadas salvo la columna de valores.
  (setq bodyTop (- y2 (* 2 rowH))
        sumTop (- y2 (* (+ 3 n) rowH)))
  (setq i 1)
  (while (< i 6)
    (AS:pp-make-line (list (nth i xs) bodyTop) (list (nth i xs) sumTop) lay 7 9)
    (setq i (1+ i))
  )
  (AS:pp-make-line (list (nth 5 xs) sumTop) (list (nth 5 xs) y1) lay 7 9)

  ;; Dos encabezados superiores, como en la tabla del PDF.
  (AS:pp-make-table-text (strcat "CODIGO: " code)
    (list (* 0.5 (+ x1 x2)) (- y2 (* 0.5 rowH)) 0.0)
    titleH 0.0 lay 7 1)
  (AS:pp-make-table-text "CUADRO DE COORDENADAS UTM (WGS 84) - 17S"
    (list (* 0.5 (+ x1 x2)) (- y2 (* 1.5 rowH)) 0.0)
    titleH 0.0 lay 7 1)

  ;; Encabezados: los angulos aparecen SOLO en esta tabla, nunca en el plano.
  (setq rowTop (- y2 (* 2 rowH))
        i 0)
  (foreach rec '("VERT." "LADO" "ANGULO" "ESTE" "NORTE" "DIST.(m)")
    (AS:pp-make-table-text rec
      (list (* 0.5 (+ (nth i xs) (nth (1+ i) xs))) (- rowTop (* 0.5 rowH)) 0.0)
      headH 0.0 lay 7 1)
    (setq i (1+ i))
  )

  ;; Filas: (vertice, lado siguiente, angulo DMS, este, norte, distancia).
  (setq i 0)
  (foreach rec rows
    (setq y (- rowTop (* (+ i 1.5) rowH)))
    (AS:pp-make-table-text (itoa (nth 0 rec))
      (list (* 0.5 (+ (nth 0 xs) (nth 1 xs))) y 0.0) txtH 0.0 lay 7 1)
    (AS:pp-make-table-text (strcat (itoa (nth 0 rec)) "-" (itoa (nth 1 rec)))
      (list (* 0.5 (+ (nth 1 xs) (nth 2 xs))) y 0.0) txtH 0.0 lay 7 1)
    (AS:pp-make-table-text (nth 2 rec)
      (list (* 0.5 (+ (nth 2 xs) (nth 3 xs))) y 0.0) txtH 0.0 lay 7 1)
    (AS:pp-make-table-text (AS:pp-format-coord (nth 3 rec))
      (list (* 0.5 (+ (nth 3 xs) (nth 4 xs))) y 0.0) txtH 0.0 lay 7 1)
    (AS:pp-make-table-text (AS:pp-format-coord (nth 4 rec))
      (list (* 0.5 (+ (nth 4 xs) (nth 5 xs))) y 0.0) txtH 0.0 lay 7 1)
    (AS:pp-make-table-text (rtos (nth 5 rec) 2 2)
      (list (* 0.5 (+ (nth 5 xs) (nth 6 xs))) y 0.0) txtH 0.0 lay 7 1)
    (setq i (1+ i))
  )

  ;; Resumen, de arriba hacia abajo: area total, area afectada, perimetro.
  (AS:pp-make-table-text "AREA TOTAL DEL PREDIO (Ha)"
    (list (+ (nth 1 xs) (* 0.012 w)) (+ y1 (* 2.5 rowH)) 0.0)
    headH 0.0 lay 7 0)
  (AS:pp-make-table-text (if *AS_PP_TOTAL_AREA_HA* (rtos *AS_PP_TOTAL_AREA_HA* 2 3) "--")
    (list (* 0.5 (+ (nth 5 xs) (nth 6 xs))) (+ y1 (* 2.5 rowH)) 0.0)
    headH 0.0 lay 7 1)
  (AS:pp-make-table-text "AREA DE AFECTACION (Ha)"
    (list (+ (nth 1 xs) (* 0.012 w)) (+ y1 (* 1.5 rowH)) 0.0)
    headH 0.0 lay 7 0)
  (AS:pp-make-table-text (rtos (/ area 10000.0) 2 4)
    (list (* 0.5 (+ (nth 5 xs) (nth 6 xs))) (+ y1 (* 1.5 rowH)) 0.0)
    headH 0.0 lay 7 1)
  (AS:pp-make-table-text "PERIMETRO DE AFECTACION (m.)"
    (list (+ (nth 1 xs) (* 0.012 w)) (+ y1 (* 0.5 rowH)) 0.0)
    headH 0.0 lay 7 0)
  (AS:pp-make-table-text (rtos perimeter 2 2)
    (list (* 0.5 (+ (nth 5 xs) (nth 6 xs))) (+ y1 (* 0.5 rowH)) 0.0)
    headH 0.0 lay 7 1)
  ;; Las lineas y textos se suben despues de la mascara para que queden legibles.
  (if (and *AS_PP_TARGET_LAYOUT*
           (setq ssFront (ssget "_X"
             (list '(0 . "LINE,TEXT") (cons 8 lay)
                   (cons 410 *AS_PP_TARGET_LAYOUT*)))))
    (command "_.DRAWORDER" ssFront "" "_F")
  )
  bounds
)

(defun AS:create-table-continuation-page (code rec sc pts tableLay mapLayout tabNm pageNo pageSize firstTab /
                                          sourceLayout firstPage tabVps tabMain tabUbic
                                          tabMleaders tabUbicMleaders mlEn tabBlank tabOK)
  ;; T01 se deriva de la lamina cartografica y se limpia una sola vez.
  ;; Las paginas siguientes se clonan desde T01 ya limpio y solo sustituyen la tabla.
  (setq firstPage (= pageNo 1)
        sourceLayout (if firstPage mapLayout firstTab))
  (setvar "CTAB" sourceLayout)
  (command "_.PSPACE")
  (command "_.LAYOUT" "_C" sourceLayout tabNm)
  (if (AS:layout-exists-p tabNm)
    (progn
      (if (not (member (strcase tabNm) *AS_TABLE_LAYOUTS*))
        (setq *AS_TABLE_LAYOUTS* (append *AS_TABLE_LAYOUTS* (list (strcase tabNm)))))
      (setvar "CTAB" tabNm)
      (command "_.PSPACE")
      (setq tabVps (AS:find-vps tabNm)
            tabMain (nth 0 tabVps)
            tabUbic (nth 1 tabVps))
      (if firstPage
        (progn
          (setq tabMleaders (if tabMain (AS:ml-paper-candidates-in-vp tabNm tabMain) nil)
                tabUbicMleaders (if tabUbic (AS:ml-paper-candidates-in-vp tabNm tabUbic) nil))
          ;; Quitar leaders heredados del viewport grande; conservar ubicacion.
          (foreach mlEn tabMleaders
            (if (and (entget mlEn) (not (member mlEn tabUbicMleaders))
                     (entget mlEn))
              (entdel mlEn)))
          (if tabUbic
            (progn
              (AS:set-vp-only-layers tabUbic (AS:build-keep-layers-ubic))
              (AS:apply-ubic-color-overrides tabUbic)
              (AS:draw-ubic-scale-label tabNm tabUbic)))
          (setq tabBlank (if tabMain (AS:pp-blank-table-viewport tabMain) nil))
          (if tabBlank
            (AS:clear-table-sheet-map-furniture tabNm tabMain tabUbicMleaders tableLay))
          (if (and tabUbic tabBlank)
            (progn
              (AS:update-membrete tabNm rec)
              (AS:update-loose-texts tabNm rec sc)))
        )
        ;; Las paginas sucesivas heredan membrete, localizador y viewports ya limpios.
        (AS:clear-layer-on-layout tableLay tabNm)
      )
      (setq tabOK
        (and tabMain tabUbic
             (or (not firstPage) tabBlank)
             (AS:rebuild-part-table-over-main code sc pts tableLay tabNm
                                                tabMain pageNo pageSize)))
      (if (not tabUbic)
        (princ (strcat "\n[ERROR TABLA CONTINUACION] No se encontro el viewport pequeno de ubicacion en " tabNm ".")))
      (if (and firstPage (not tabBlank))
        (princ (strcat "\n[ERROR TABLA CONTINUACION] No se pudo apagar el viewport CUADROS en " tabNm ".")))
      (princ (strcat "\n[TABLA PAGINA RESULTADO] " tabNm
                     " | pagina=" (itoa pageNo)
                     " | viewport-grande=" (if tabMain "OK" "NO")
                     " | viewport-ubicacion=" (if tabUbic "OK" "NO")
                     " | viewport-mapa-apagado=" (if (or (not firstPage) tabBlank) "SI" "NO")
                     " | resultado=" (if tabOK "OK" "FALLO") "."))
      tabOK
    )
    (progn
      (princ (strcat "\n[ERROR TABLA CONTINUACION] No se pudo crear layout " tabNm "."))
      nil)
  )
)

(defun AS:pp-grid-line (p1 p2 lay)
  (entmakex
    (list '(0 . "LINE") '(100 . "AcDbEntity") '(410 . "Model")
          (cons 8 lay) '(62 . 8) '(370 . 9) '(100 . "AcDbLine")
          (cons 10 p1) (cons 11 p2)))
)

;; Grilla en Modelo para que el hatch y las anotaciones queden visualmente encima.
;; Las etiquetas E/N permanecen en Espacio Papel junto al borde del viewport.
(defun AS:pp-grid-back (layName vpEnt cxOpt cyOpt gridLay /
                        ed p10 vpW vpH vh cen cx cy x1 x2 y1 y2
                        pxL pxR pyB pyT interval v px py mrg lbl ss oldTab)
  (AS:clear-grid layName)
  (if (and *GRILLA_ACTIVA* vpEnt)
    (progn
      (setq ed (entget vpEnt)
            p10 (cdr (assoc 10 ed))
            vpW (cdr (assoc 40 ed))
            vpH (cdr (assoc 41 ed))
            vh (cdr (assoc 45 ed)))
      (if (and p10 vpW vpH vh (> vh 0.0) (> vpW 1.0) (> vpH 1.0))
        (progn
          (AS:ensure-layer-ex gridLay 8 nil 1)
          (AS:ensure-layer-ex *CAPA_GRILLA* 7 nil 1)
          (setq cen (if (and cxOpt cyOpt) (list cxOpt cyOpt) (AS:vp-model-center vpEnt))
                cx (car cen) cy (cadr cen)
                x1 (- cx (* 0.5 vh (/ vpW vpH)))
                x2 (+ cx (* 0.5 vh (/ vpW vpH)))
                y1 (- cy (* 0.5 vh)) y2 (+ cy (* 0.5 vh))
                pxL (- (car p10) (* 0.5 vpW))
                pxR (+ (car p10) (* 0.5 vpW))
                pyB (- (cadr p10) (* 0.5 vpH))
                pyT (+ (cadr p10) (* 0.5 vpH))
                interval (if *GRILLA_INTERVALO* *GRILLA_INTERVALO*
                           (AS:nice-interval (* *GRILLA_MM* (/ vh vpH))))
                mrg 3.0
                oldTab (getvar "CTAB"))
          ;; Primera pasada: lineas en Modelo. Asi pueden quedar debajo del hatch.
          (setvar "CTAB" "Model")
          (setq v (* interval (1+ (fix (/ x1 interval)))))
          (while (< v x2)
            (AS:pp-grid-line (list v y1 0.0) (list v y2 0.0) gridLay)
            (setq v (+ v interval))
          )
          (setq v (* interval (1+ (fix (/ y1 interval)))))
          (while (< v y2)
            (AS:pp-grid-line (list x1 v 0.0) (list x2 v 0.0) gridLay)
            (setq v (+ v interval))
          )
          ;; Segunda pasada: etiquetas E/N en Papel, pegadas al borde del viewport.
          (setvar "CTAB" oldTab)
          (command "_.PSPACE")
          (setq v (* interval (1+ (fix (/ x1 interval)))))
          (while (< v x2)
            (setq px (+ (car p10) (* (- v cx) (/ vpH vh)))
                  lbl (strcat "E-" (rtos v 2 0)))
            (if (and (> px (+ pxL mrg)) (< px (- pxR mrg)))
              (progn
                (AS:grid-text lbl (list (- px 0.8) (- pyT 1.5) 0.0) (/ pi 2.0) 2)
                (AS:grid-text lbl (list (- px 0.8) (+ pyB 1.5) 0.0) (/ pi 2.0) 0)
              )
            )
            (setq v (+ v interval))
          )
          (setq v (* interval (1+ (fix (/ y1 interval)))))
          (while (< v y2)
            (setq py (+ (cadr p10) (* (- v cy) (/ vpH vh)))
                  lbl (strcat "N-" (rtos v 2 0)))
            (if (and (> py (+ pyB mrg)) (< py (- pyT mrg)))
              (progn
                (AS:grid-text lbl (list (+ pxL 1.5) (+ py 0.8) 0.0) 0.0 0)
                (AS:grid-text lbl (list (- pxR 1.5) (+ py 0.8) 0.0) 0.0 2)
              )
            )
            (setq v (+ v interval))
          )
          ;; Orden visual: DRAWORDER se ejecuta con Modelo activo.
          (setq ss (ssget "_X" (list (cons 8 gridLay) '(410 . "Model"))))
          (if ss
            (progn
              (setvar "CTAB" "Model")
              (command "_.DRAWORDER" ss "" "_B")
              (setvar "CTAB" oldTab)
              (command "_.PSPACE")
            )
          )
        )
      )
    )
  )
)
(defun AS:generate-custom-fullpp-CORE(code sc polyLay hatchLay vertLay rBox rectLay / distLay haloLay tableLay gridLay ss i n en pts ptsList
                                      idx j cnt rows area perimeter prev next d ang tableBounds annH annBase annRowH
                                      annVertBase annDistBase annVertH annDistH
                                      totalVerts totalRows tableBoxH fallbackPts fallbackEnt createdFallback
                                      angleSecs angleSec angleSum angleTarget vpData vpMain vpUbic vpTabla oldTab
                                      paperOk paperWin vpTablaFit paperOrderOK tableSolidSS
                                      annScale polyIdx owners vOwners dOwners ownerPage
                                      vLayUse haloLayUse dLayUse pageCount suffix)
  (setq hatchLay (if (and hatchLay (/= hatchLay "")) hatchLay
                   (strcat "AUTO_SEC_" code "_HATCH"))
        vertLay (if (and vertLay (/= vertLay "")) vertLay
                  (strcat "AUTO_SEC_" code "_VERT"))
        distLay (strcat "AUTO_SEC_" code "_ANOT_DIST")
        haloLay (strcat vertLay "_HALO")
        tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA")
        gridLay (strcat "AUTO_SEC_" code "_GRILLA")
        *AS_LAST_VERT_LAYER* vertLay
        *AS_LAST_HALO_LAYER* haloLay
        *AS_LAST_DIST_LAYER* distLay
        *AS_LAST_TABLE_LAYER* tableLay
        *AS_LAST_KM_LAYER* nil
        *AS_LAST_GRID_LAYER* gridLay
        rectLay (if (and rectLay (/= rectLay ""))
                  rectLay
                  (strcat "AUTO_SEC_" code "_CUADRO"))
        *VERT_INICIO* *CUSTOM_START*
        *AS_ANN_BOXES* nil
        ;; Guardar el layout que invoco FULLPP antes de generar anotaciones.
        ;; AS:zoom-poly-rect deja Modelo como espacio activo, pero el flujo
        ;; de tabla debe volver al layout del sector, no usar oldTab=nil.
        oldTab (getvar "CTAB")
        ptsList nil rows nil area 0.0 perimeter 0.0 idx 1 cnt 0 paperOk nil)
  (foreach en (list vertLay haloLay distLay tableLay gridLay)
    (AS:ensure-layer-ex en 7 nil 1)
    (AS:clear-layer en)
  )
  (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 polyLay) '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq pts (AS:clean-poly-pts (AS:poly-pts (ssname ss i)) *VERT_MIN_DIST*))
        (if (and pts (>= (length pts) 3))
          (setq ptsList (append ptsList (list (AS:orient-cw pts))))
        )
        (setq i (1+ i))
      )
    )
  )
  (princ (strcat "\n[FULLPP DIAG] polilineas_auxiliares="
                 (itoa (if ss (sslength ss) 0))
                 " | contornos_HATCH_en_cache="
                 (itoa (if (listp *AS_LAST_HATCH_POLYS*) (length *AS_LAST_HATCH_POLYS*) 0))
                 " | capa=" polyLay))
  ;; Recuperacion: si la polilinea auxiliar no aparece en ssget, reconstruir
  ;; la lista de vertices desde los contornos que ya generaron HATCH valido.
  ;; *AS_LAST_HATCH_POLYS* se llena en draw-sector-graphics solo cuando el
  ;; HATCH del contorno fue creado; por tanto es una fuente geometrica real.
  (if (and (null ptsList) *AS_LAST_HATCH_POLYS*)
    (progn
      (setq createdFallback 0)
      (foreach fallbackPts *AS_LAST_HATCH_POLYS*
        (setq fallbackPts (AS:orient-cw
                            (AS:clean-poly-pts fallbackPts *VERT_MIN_DIST*)))
        (if (and fallbackPts (>= (length fallbackPts) 3))
          (progn
            (setq fallbackEnt (AS:create-2d-green-poly fallbackPts polyLay))
            (if fallbackEnt (setq createdFallback (1+ createdFallback)))
            (setq ptsList (append ptsList (list fallbackPts)))
          )
        )
      )
      (if ptsList
        (princ (strcat "\n[RECUPERACION FULLPP] Geometria recuperada desde "
                       (itoa (length ptsList)) " contorno(s) HATCH; polilineas auxiliares recreadas="
                       (itoa createdFallback) "."))
    )
  )
  )
  (if (null ptsList)
    (progn (princ "\n[ERROR] FULLPP propio: no se encontraron polilineas ni contornos HATCH validos del sector.") nil)
    (progn
      ;; Igualar numeros y distancias al texto de las filas de la tabla.
      ;; Se replica exactamente la formula de AS:pp-draw-table para este sector.
      (setq totalVerts 0)
      (foreach pts ptsList
        (setq totalVerts (+ totalVerts (length pts)))
      )
      ;; Las tablas conservan su escala original. Solo los rótulos de sectores
      ;; gigantes usan la escala cartografica fija para dimensionarse una vez.
      (setq annScale (if *AS_GIANT_MODEL_ONCE* *AS_SPLIT_SCALE_LIMIT* sc)
            totalRows (+ totalVerts 5)
            annBase (* *CUSTOM_TABLE_MM* (/ sc 1000.0))
            annVertBase (* (max 1.90 (min 1.95 (* 1.10 (AS:adaptive-vertex-mm (car ptsList) annScale)))) (/ annScale 1000.0))
            annDistBase (* (max 1.45 *CUSTOM_DIST_MM*) (/ annScale 1000.0))
            tableBoxH (if rBox (- (nth 3 rBox) (nth 1 rBox)) 0.0)
            ;; La altura de los rótulos del mapa no se comprime por el número
            ;; de filas de la tabla: se controla en mm de papel para ser legible.
            annH annBase
            annVertH annVertBase
            annDistH annDistBase)
      (if *AS_GIANT_MODEL_ONCE*
        (progn
          (setq pageCount (length *AS_GIANT_PAGE_RECORDS*))
          (if (or (= pageCount 0) (> pageCount 99)
                  (/= (length *AS_GIANT_PANEL_OWNERS*) (length ptsList)))
            (progn
              (setq *AS_GIANT_PLAN_FAILED* T)
              (princ "\n[ERROR MODELO UNICO] Plan de paneles invalido; FULLPP queda marcado como fallido y AUTO_TODO no exportara.")))
        )
      )
      (setq oldTab (getvar "CTAB"))
      (setvar "CTAB" "Model")
      (if (and *AS_GIANT_MODEL_ONCE* (not *AS_GIANT_PLAN_FAILED*))
        (AS:prepare-giant-panel-layers code pageCount))
      (setq *AS_ANN_BOXES* (AS:pp-existing-boxes)
            polyIdx 1)
      (foreach pts ptsList
        (setq owners (if *AS_GIANT_MODEL_ONCE* (nth (1- polyIdx) *AS_GIANT_PANEL_OWNERS*) nil)
              vOwners (if owners (car owners) nil)
              n (length pts)
              area (+ area (nth 4 (AS:poly-metrics pts)))
              j 0 angleSecs nil angleSum 0
              angleTarget (* (- n 2) 648000))
        ;; Calcula los angulos redondeados primero; el ultimo absorbe el
        ;; residuo de redondeo para que la suma cierre exactamente.
        (while (< j n)
          (setq angleSecs (append angleSecs (list (AS:pp-angle-seconds pts j)))
                j (1+ j))
        )
        (setq j 0)
        (while (< j n)
          (setq prev (nth j pts)
                next (nth (if (= j (1- n)) 0 (1+ j)) pts)
                d (AS:dist2d prev next)
                angleSec (if (= j (1- n))
                           (- angleTarget angleSum)
                           (nth j angleSecs))
                angleSum (+ angleSum angleSec)
                ang (AS:pp-seconds-dms angleSec)
                ownerPage (if *AS_GIANT_MODEL_ONCE* (cdr (assoc j vOwners)) nil)
                suffix (if ownerPage (if (< ownerPage 10) (strcat "0" (itoa ownerPage)) (itoa ownerPage)) nil)
                vLayUse (if *AS_GIANT_MODEL_ONCE*
                          (if suffix (strcat "AUTO_SEC_" code "_VTX_" suffix) nil)
                          vertLay)
                haloLayUse (if *AS_GIANT_MODEL_ONCE*
                             (if suffix (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix) nil)
                             haloLay))
          (if (or (not *AS_GIANT_MODEL_ONCE*) (and vLayUse haloLayUse))
            (AS:pp-vertex pts j idx annScale vLayUse haloLayUse annVertH))
          (setq rows (append rows (list (list idx
                                             (if (= j (1- n)) (- idx j) (1+ idx))
                                             ang (car prev) (cadr prev) d)))
                perimeter (+ perimeter d)
                idx (1+ idx)
                cnt (1+ cnt)
                j (1+ j))
        )
        (setq polyIdx (1+ polyIdx))
      )
      ;; Segunda pasada global: ahora que TODOS los vertices estan reservados,
      ;; ubicar las distancias evitando sus cajas. La jerarquia favorece vertices.
      (setq polyIdx 1)
      (foreach pts ptsList
        (setq owners (if *AS_GIANT_MODEL_ONCE* (nth (1- polyIdx) *AS_GIANT_PANEL_OWNERS*) nil)
              dOwners (if owners (cadr owners) nil)
              n (length pts) j 0)
        (while (< j n)
          (setq prev (nth j pts)
                next (nth (if (= j (1- n)) 0 (1+ j)) pts)
                d (AS:dist2d prev next)
                ownerPage (if *AS_GIANT_MODEL_ONCE* (cdr (assoc j dOwners)) nil)
                suffix (if ownerPage (if (< ownerPage 10) (strcat "0" (itoa ownerPage)) (itoa ownerPage)) nil)
                dLayUse (if *AS_GIANT_MODEL_ONCE*
                          (if suffix (strcat "AUTO_SEC_" code "_DST_" suffix) nil)
                          distLay))
          (if (or (not *AS_GIANT_MODEL_ONCE*) dLayUse)
            (AS:pp-distance prev next d annScale dLayUse pts annDistH))
          (setq j (1+ j)))
        (setq polyIdx (1+ polyIdx))
      )
      (if *AS_GIANT_MODEL_ONCE*
        (progn
          ;; MODO GIGANTE: no crear la tabla de 423 filas en Modelo ni en el
          ;; layout cartografico base. Esa tabla se paginara despues en T01...Txx.
          (setq *AS_PP_TARGET_LAYOUT* nil
                *AS_PP_MAP_SCALE* 1.0
                tableBounds nil)
          (AS:clear-layer tableLay)
          (if (/= (strcase oldTab) "MODEL")
            (progn
              (setvar "CTAB" oldTab)
              (command "_.PSPACE")
              (AS:clear-layer-on-layout tableLay oldTab)
              (setq vpData (AS:find-vps oldTab)
                    vpTabla (nth 2 vpData))
              ;; El viewport CUADROS se apaga antes de clonar layouts; las copias
              ;; heredan el estado apagado y no pueden mostrar una tabla completa.
              (setq paperOk
                (and vpTabla
                     (if (AS:viewport-off-p vpTabla)
                       T
                       (AS:pp-blank-table-viewport vpTabla))))
              (if paperOk
                (princ "\n[TABLA DIFERIDA] Layout cartografico sin tabla; las coordenadas se crearan en hojas T independientes.")
                (princ "\n[ERROR TABLA DIFERIDA] No se encontro o no se pudo apagar el viewport CUADROS; no se exportara."))
              (if (> (AS:count-layout-table-entities oldTab tableLay) 0)
                (progn
                  (AS:clear-layer-on-layout tableLay oldTab)
                  (if (> (AS:count-layout-table-entities oldTab tableLay) 0)
                    (setq paperOk nil)))
              (command "_.REGEN")
            )
            (setq paperOk T)
          )
        )
        (progn
      ;; 1) Calcula/dibuja temporalmente la tabla en Modelo solo para obtener
      ;;    sus limites exactos. Se conserva hasta confirmar que Papel esta listo.
      (setq *AS_PP_TARGET_LAYOUT* nil
            tableBounds (if rBox (AS:pp-draw-table rBox sc code rows area perimeter tableLay)))
      ;; 2) Ajusta el rectangulo cian guia a los limites de la tabla especifica.
      (if tableBounds (AS:update-table-guide-rect rectLay tableBounds))

      ;; 3) Crear la tabla final directamente en Espacio Papel. Asi ningun objeto
      ;;    del Modelo (grilla, hatch, poligonos, otras capas) puede colarse en ella.
      (setvar "CTAB" oldTab)
      (if (/= (strcase oldTab) "MODEL")
        (progn
          (command "_.PSPACE")
          (setq vpData (AS:find-vps oldTab)
                vpMain (nth 0 vpData) vpUbic (nth 1 vpData) vpTabla (nth 2 vpData))
          (if *GRILLA_ACTIVA* (AS:pp-grid-back oldTab vpMain nil nil gridLay))
          (if vpMain
            (AS:set-vp-only-layers vpMain
              (AS:build-keep-layers-map polyLay hatchLay vertLay))
          )
          (if vpUbic
            (AS:vp-freeze-layers vpUbic
              (list vertLay haloLay distLay tableLay gridLay "VERTICES" "DISTANCIA" "ANGULOS" "DATOS_TECNICOS"))
          )
          (AS:ensure-layer-ex *CAPA_VP_TABLA* *CUADRO_COLOR_ACI* nil 0)
          (AS:ensure-layer-ex tableLay 7 nil 1)
          (setq paperWin
            (if (and vpTabla tableBounds)
              (AS:pp-paper-anchor-from-vp vpTabla tableBounds oldTab)
              (if tableBounds
                (AS:pp-paper-anchor-from-existing-table tableLay oldTab tableBounds)
                nil
              )
            )
          )
          (if (and paperWin tableBounds)
            (progn
              (princ (strcat "\n[FULLPP ANCLA] layout=" oldTab
                             " | vpTabla=" (if vpTabla "SI" "NO")
                             " | tablaBounds=OK | paperWin=OK."))
              (setq paperOrderOK (AS:pp-set-paper-over-viewports oldTab))
              (if (not paperOrderOK)
                (AS:pp-abort-model-table tableLay)
                (progn
                  ;; Ajuste fisico de TODOS los viewports CUADROS/AUTO_VP_TABLA:
                  ;; redimensionar marco y recorte; ocultar totalmente su contenido.
                  (setq vpTablaFit (AS:pp-adjust-all-table-viewports oldTab tableBounds))
                  (if (or (null vpTabla) (= (car vpTablaFit) 0))
                    (princ "\n[AVISO] No se encontro un viewport CUADROS/AUTO_VP_TABLA ajustable; la tabla en Papel llevara mascara opaca.")
                  )
                  ;; Limpiar toda el area reservada en Papel antes de volver a enmascarar.
                  (AS:pp-clear-paper-window oldTab paperWin)
                  ;; Reemplazar la tabla antigua y crear una unica tabla opaca en Papel.
                  (AS:clear-layer tableLay)
                  (AS:clear-layer-on-layout tableLay oldTab)
                  (setq *AS_PP_TARGET_LAYOUT* oldTab)
                  (AS:pp-draw-table rBox sc code rows area perimeter tableLay)
                  (command "_.REGENALL")
                  (setq tableSolidSS
                    (ssget "_X" (list '(0 . "SOLID") (cons 8 tableLay) (cons 410 oldTab))))
                  (if (and tableSolidSS
                           vpTablaFit
                           (> (car vpTablaFit) 0)
                           (> (cadr vpTablaFit) 0))
                    (progn
                      (setq paperOk T)
                      (princ "\n[FULLPP OK] Fondo blanco confirmado; viewport CUADROS ajustado y apagado; tabla creada en Papel.")
                    )
                    (progn
                      (setq paperOk nil)
                      (princ "\n[ERROR FULLPP] No se verifico el fondo SOLID o el ajuste/apagado de CUADROS.")
                      (princ "\nNo exportes este sector. Ejecuta DIAG_TABLA_VP y revisa los mensajes anteriores.")
                    )
                  )
                )
              )
            )
            (princ (strcat "\n[ERROR FULLPP ANCLA] No hay ancla de Papel para la tabla; layout="
                           (if oldTab oldTab "<nil>")
                           " | vpTabla=" (if vpTabla "SI" "NO")
                           " | tableBounds=" (if tableBounds "OK" "NIL")
                           " | paperWin=" (if paperWin "OK" "NIL")
                           ". Revisa MARCAR_CUADRO_TABLA y DIAG_TABLA_VP."))
          )
          (setq *AS_PP_TARGET_LAYOUT* nil
                *AS_PP_MAP_SCALE* 1.0)
          (command "_.PSPACE")
          (command "_.ZOOM" "_E")
        )
      )
      (if (not paperOk)
        (princ (strcat "\n[FULLPP DIAG ERROR] Geometria procesada pero la tabla/viewport no quedo validada; layout=" oldTab
                       " | viewport_CUADROS=" (if vpTabla "SI" "NO")
                       " | paperOk=NO. Ejecuta DIAG_TABLA_VP antes de reintentar."))
        (princ (strcat "\n[FULLPP DIAG OK] vertices=" (itoa cnt)
                       " | viewport_CUADROS=" (if vpTabla "SI" "NO")
                       " | paperOk=SI.")))
      (princ (strcat "\n[FULLPP PROPIO] " code ": " (itoa cnt)
                     " vertices numerados desde el sur y distancias en texto."
                     (if *AS_GIANT_MODEL_ONCE*
                       " Tabla UTM diferida a hojas independientes T01...Txx."
                       " Tabla UTM con angulos interiores creada en el layout normal.")
                     " Alturas adaptativas: vertices hasta " (rtos *CUSTOM_VERT_MM* 2 2) " mm; cotas hasta "
                     (rtos *CUSTOM_DIST_MM* 2 2) " mm."))
      (if *GRILLA_ACTIVA* (princ " Grilla al fondo."))
      (if (= (strcase oldTab) "MODEL") T paperOk)
        )
      )
    )
  )
)
)
(defun AS:clear-custom-output-for-code (code / lay tableLay)
  (setq tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA"))
  (foreach lay (list (strcat "AUTO_SEC_" code "_ANOT_VERT")
                     (strcat "AUTO_SEC_" code "_ANOT_VERT_HALO")
                     (strcat "AUTO_SEC_" code "_VERT_HALO")
                     (strcat "AUTO_SEC_" code "_ANOT_DIST")
                     tableLay
                     (strcat "AUTO_SEC_" code "_GRILLA"))
    (AS:clear-layer lay)
  )
  (AS:clear-layer-on-layout tableLay code)
)
(defun c:FULLPP_AUTO (/ info code sc pBox rBox polyLay hatchLay vertLay rectLay)
  (setq info (AS:resolve-active-sector)
        code (nth 0 info) sc (nth 1 info)
        pBox (nth 2 info) rBox (nth 3 info) polyLay (nth 4 info)
        rectLay (if (nth 0 info)
                  (strcat "AUTO_SEC_" (nth 0 info) "_CUADRO")
                  *CAPA_CUADRO_GUIA*))
  (if (and code (null polyLay))
    (setq polyLay (strcat "AUTO_SEC_" code "_POLY"))
  )
  (if (and code sc polyLay rBox)
    (progn
      (if (null (AS:layer-poly-bbox rectLay)) (setq rectLay *CAPA_CUADRO_GUIA*))
      (if (/= (strcase (getvar "CTAB")) (strcase code)) (setvar "CTAB" code))
      (command "_.PSPACE")
      (setq hatchLay (strcat "AUTO_SEC_" code "_HATCH")
            vertLay (strcat "AUTO_SEC_" code "_VERT"))
      (if (null (tblsearch "LAYER" hatchLay)) (setq hatchLay *CAPA_HATCH*))
      (if (null (tblsearch "LAYER" vertLay)) (setq vertLay *CAPA_VERTICES*))
      (AS:generate-custom-fullpp code sc polyLay hatchLay vertLay rBox rectLay)
    )
    (princ "\n[AVISO] No se pudo identificar el sector activo. Abre su layout generado y ejecuta FULLPP_AUTO.")
  )
  (princ)
)

;; ---------- PDFs individuales con el nombre del layout ----------

(defun AS:get-sino (prompt default / ans key)
  ;; Normaliza tanto la palabra completa como su abreviatura S/N.
  ;; Algunas sesiones de getkword devuelven la abreviatura tal como se tecleo.
  (initget "Si No")
  (setq ans (getkword prompt)
        key (if ans (strcase (AS:trim ans)) ""))
  (cond
    ((member key '("S" "SI" "Y" "YES")) "Si")
    ((member key '("N" "NO")) "No")
    (T default)
  )
)

(defun AS:safe-filename (s / i n ch out)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq ch (substr s i 1))
    (setq out (strcat out (if (wcmatch ch "[\\/:*?\"<>|]") "_" ch)))
    (setq i (1+ i))
  )
  out
)

;; Ruta <dir><nombre>.pdf ; si ya existe intenta borrarla (re-exportar) y si no puede, agrega _2
(defun AS:export-path (dir name / p)
  (setq p (strcat dir (AS:safe-filename name) ".pdf"))
  (if (findfile p)
    (progn
      (if (boundp 'vl-file-delete) (vl-file-delete p))
      (if (findfile p)
        (setq p (AS:unique-pdf-path dir (AS:safe-filename name)))
      )
    )
  )
  p
)

;; Con el MSPACE activo en el viewport vpEnt: encuadra la ventana (x1 y1)-(x2 y2) con
;; la escala que hace caber toda la ventana, pegando su ESQUINA SUPERIOR (izquierda,
;; derecha o centro segun *TABLA_ANCLA*) a la esquina superior del viewport.
(defun AS:vp-zoom-anchored (vpEnt x1 y1 x2 y2 / ed vpW vpH m wx wy s vw vh cx cy tmp mode)
  (if (> x1 x2) (setq tmp x1 x1 x2 x2 tmp))
  (if (> y1 y2) (setq tmp y1 y1 y2 y2 tmp))
  (setq ed (entget vpEnt)
        vpW (cdr (assoc 40 ed))
        vpH (cdr (assoc 41 ed))
        m (if *TABLA_MARGEN_MM* *TABLA_MARGEN_MM* 0.0)
        wx (- x2 x1)
        wy (- y2 y1)
        mode (strcase (if *TABLA_ANCLA* *TABLA_ANCLA* "IZQ")))
  (if (and vpW vpH (> vpW (* 2.0 m)) (> vpH (* 2.0 m)) (> wx 1e-9) (> wy 1e-9))
    (progn
      (setq s  (min (/ (- vpW (* 2.0 m)) wx) (/ (- vpH (* 2.0 m)) wy))
            vw (/ vpW s)
            vh (/ vpH s)
            cx (cond
                 ((= mode "DER") (- (+ x2 (/ m s)) (* 0.5 vw)))
                 ((= mode "CEN") (* 0.5 (+ x1 x2)))
                 (T              (+ (- x1 (/ m s)) (* 0.5 vw)))
               )
            cy (- (+ y2 (/ m s)) (* 0.5 vh)))
      (command "_.ZOOM" "_C" (list cx cy 0.0) (rtos vh 2 8))
    )
    ;; Respaldo: ventana normal si algo no es valido
    (command "_.ZOOM" "_W" (list x1 y1 0.0) (list x2 y2 0.0))
  )
)

;; Separa los textos de BG_84 en una capa propia para poder ocultarlos
;; unicamente en el viewport pequeno, manteniendo visibles sus polilineas.
(defun AS:split-bg84-text-layer (/ srcRec dstEnt dstRec ss i en ed moved code srcVal)
  (setq moved 0
        srcRec (tblsearch "LAYER" "BG_84"))
  (if srcRec
    (progn
      (AS:ensure-layer-ex "BG_84_TEXTO" 7 nil 1)
      (setq dstEnt (tblobjname "LAYER" "BG_84_TEXTO")
            dstRec (if dstEnt (entget dstEnt) nil))
      ;; Heredar apariencia/impresion de BG_84 sin heredar su estado de
      ;; congelacion por viewport. La nueva capa queda disponible en los
      ;; viewports generales y se congela solo en el localizador.
      (if dstRec
        (progn
          (foreach code '(62 6 370 420 440 290 390)
            (setq srcVal (assoc code srcRec))
            (if srcVal (setq dstRec (AS:set-dxf dstRec code (cdr srcVal))))
          )
          (entmod dstRec)
        )
      )
      (setq ss (ssget "_X" (list (cons 8 "BG_84")
                                  (cons 0 "TEXT,MTEXT,ATTRIB")
                                  '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0)
          (while (< i (sslength ss))
            (setq en (ssname ss i) ed (entget en))
            (if (and ed (entmod (AS:set-dxf ed 8 "BG_84_TEXTO")))
              (progn (entupd en) (setq moved (1+ moved)))
            )
            (setq i (1+ i))
          )
        )
      )
      (if (> moved 0)
        (princ (strcat "\n[BG_84] Textos separados a BG_84_TEXTO: " (itoa moved)
                       ". Polilineas permanecen en BG_84."))
      )
    )
  )
  moved
)

;; Congela (solo congela, no toca otras capas) capas en el viewport vpEnt
(defun AS:vp-freeze-layers (vpEnt layers / ed vpId status locked frzStr lay)
  (AS:split-bg84-text-layer)
  (command "_.PSPACE")
  (setq vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384))
        frzStr "")
  (if (and vpId (> vpId 1))
    (progn
      (foreach lay layers
        (if (and lay (/= lay "") (tblsearch "LAYER" lay))
          (setq frzStr (if (= frzStr "") lay (strcat frzStr "," lay)))
        )
      )
      (if (/= frzStr "")
        (progn
          (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
          (command "_.MSPACE")
          (setvar "CVPORT" vpId)
          (command "_.VPLAYER" "_F" frzStr "_C" "")
          (while (> (getvar "CMDACTIVE") 0) (command ""))
          (command "_.PSPACE")
          (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
        )
      )
    )
  )
)

;; Descongela (solo descongela, no congela nada) capas en el viewport vpEnt
(defun AS:vp-thaw-layers (vpEnt layers / ed vpId status locked keepStr lay)
  (command "_.PSPACE")
  (setq vpId (AS:ensure-vp-on vpEnt)
        ed (entget vpEnt)
        status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand status 16384))
        keepStr "")
  (if (and vpId (> vpId 1))
    (progn
      (foreach lay layers
        (AS:ensure-existing-layer-on lay)
        (if (and lay (/= lay "") (tblsearch "LAYER" lay))
          (setq keepStr (if (= keepStr "") lay (strcat keepStr "," lay)))
        )
      )
      (if (/= keepStr "")
        (progn
          (if locked (command "_.-VPORTS" "_L" "_OFF" vpEnt ""))
          (command "_.MSPACE")
          (setvar "CVPORT" vpId)
          (command "_.VPLAYER" "_T" keepStr "_C" "")
          (while (> (getvar "CMDACTIVE") 0) (command ""))
          (command "_.PSPACE")
          (if locked (command "_.-VPORTS" "_L" "_ON" vpEnt ""))
        )
      )
    )
  )
)


;; =====================================================================
;; COMANDO 3: AJUSTAR_FULLPP (Corrige textos gigantes + encaja tabla)
;; =====================================================================

(defun AS:ajustar-core (targetLay sc pBox rBox polyLay mmVert mmAng mmDist ssNew
                        / oldCmd oldOsm ptLists
                          hVert hAng hDist hNew rs r
                          px1 py1 px2 py2 pMargin sx1 sy1 sx2 sy2
                          ss i n en ed typ lay b cx cy sub subEd
                          cntVert cntAng cntDist cntCirc cntMov cntSkip cntBlack cntTbl
                          tMinX tMinY tMaxX tMaxY tCnt ti
                          vps vpMain vpUbic vpTabla)
  (setq oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE"))

  (if (or (null sc) (null pBox))
    (princ "\n[AVISO] No se detecto sector activo. Ejecuta PROBAR_SECTOR o parate en un layout generado.")
    (progn
      (setq hVert (* mmVert (/ sc 1000.0))
            hAng  (* mmAng  (/ sc 1000.0))
            hDist (* mmDist (/ sc 1000.0)))

      (setvar "CMDECHO" 0)
      (setvar "OSMODE" 0)

      ;; Asegurar que VERTICES, ANGULOS, DISTANCIA y DATOS_TECNICOS esten encendidas/descongeladas
      (AS:ensure-fullpp-layers)

      ;; Vertices de la poligonal verde (para acercar los textos a su vertice / lado)
      (if (null polyLay) (setq polyLay *CAPA_POLY2D*))
      (setq ptLists (AS:layer-ptlists polyLay))
      (setq *AS_DISTUSED* nil)
      (if (null ptLists)
        (princ "\n  [AVISO] No se hallaron los vertices de la poligonal verde: se achica el texto pero no se reposiciona.")
      )

      ;; 1. Ajustar textos y circulos en capas VERTICES, ANGULOS y DISTANCIA
      (setq px1 (nth 0 pBox) py1 (nth 1 pBox) px2 (nth 2 pBox) py2 (nth 3 pBox)
            pMargin (max 15.0 (* 0.50 (max (- px2 px1) (- py2 py1))) (* 20.0 (/ sc 1000.0)))
            sx1 (- px1 pMargin) sy1 (- py1 pMargin)
            sx2 (+ px2 pMargin) sy2 (+ py2 pMargin)
            cntVert 0 cntAng 0 cntDist 0 cntCirc 0 cntMov 0 cntSkip 0 cntBlack 0 cntTbl 0)

      (setq ss (AS:fullpp-ss ssNew "VERTICES,ANGULOS,DISTANCIA"))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en  (ssname ss i)
                  ed  (entget en)
                  typ (cdr (assoc 0 ed))
                  lay (strcase (cdr (assoc 8 ed)))
                  b   (AS:ent-bbox en)
                  rs  nil)
            (if b
              (progn
                (setq cx (* 0.5 (+ (nth 0 b) (nth 2 b)))
                      cy (* 0.5 (+ (nth 1 b) (nth 3 b))))
                (if (and (>= cx sx1) (<= cx sx2) (>= cy sy1) (<= cy sy2))
                  (progn
                    (setq hNew (cond ((= lay "VERTICES") hVert)
                                     ((= lay "ANGULOS")  hAng)
                                     (T                  hDist)))
                    (cond
                      ((or (= typ "TEXT") (= typ "MTEXT"))
                        (setq rs (list (AS:fit-any en hNew lay ptLists *TEXTOS_A_NEGRO*)))
                      )
                      ((and (= typ "CIRCLE") (= lay "VERTICES"))
                        (if (> (cdr (assoc 40 ed)) (* 0.60 hVert))
                          (progn
                            (entmod (AS:set-dxf ed 40 (* 0.35 hVert)))
                            (entupd en)
                            (setq cntCirc (1+ cntCirc))
                          )
                        )
                      )
                      ((and (= typ "INSERT") (= (cdr (assoc 66 ed)) 1))
                        (setq sub (entnext en))
                        (while (and sub (/= (cdr (assoc 0 (setq subEd (entget sub)))) "SEQEND"))
                          (if (= (cdr (assoc 0 subEd)) "ATTRIB")
                            (setq rs (cons (AS:fit-any sub hNew lay ptLists *TEXTOS_A_NEGRO*) rs))
                          )
                          (setq sub (entnext sub))
                        )
                        (entupd en)
                      )
                    )
                    (foreach r rs
                      (if (> r 0)
                        (progn
                          (cond
                            ((= lay "VERTICES") (setq cntVert (1+ cntVert)))
                            ((= lay "ANGULOS")  (setq cntAng  (1+ cntAng)))
                            (T                  (setq cntDist (1+ cntDist)))
                          )
                          (if (= r 2) (setq cntMov (1+ cntMov)))
                          (if *TEXTOS_A_NEGRO* (setq cntBlack (1+ cntBlack)))
                        )
                        (setq cntSkip (1+ cntSkip))
                      )
                    )
                  )
                )
              )
            )
            (setq i (1+ i))
          )
        )
      )

      ;; 2. Detectar tabla generada en capa DATOS_TECNICOS cerca del rectangulo guia
      ;;    (y pasar sus textos a negro con lineweight fino)
      (setq ti (AS:scan-table rBox *TEXTOS_A_NEGRO* ssNew)
            tMinX (nth 0 ti) tMinY (nth 1 ti) tMaxX (nth 2 ti) tMaxY (nth 3 ti)
            tCnt (nth 4 ti) cntTbl (nth 5 ti)
            cntBlack (+ cntBlack (nth 6 ti)))

      ;; 3. Volver al Layout: descongelar capas FULLPP en vpMain y encajar vpTabla
      (if (and targetLay (AS:layout-exists-p targetLay))
        (progn
          (setvar "CTAB" targetLay)
          (command "_.PSPACE")
          (setq vps (AS:find-vps targetLay)
                vpMain  (nth 0 vps)
                vpUbic  (nth 1 vps)
                vpTabla (nth 2 vps))

          ;; VERTICES y DISTANCIA deben verse en el viewport principal
          (if vpMain
            (AS:vp-thaw-layers vpMain *CAPAS_FULLPP_MAPA*)
          )
          ;; ANGULOS: invisible en todo el layout (viewport principal y de ubicacion)
          (if vpMain (AS:vp-freeze-layers vpMain *CAPAS_FULLPP_OCULTAS*))
          (if vpUbic (AS:vp-freeze-layers vpUbic *CAPAS_UBIC_OCULTAS*))

          ;; Tabla: esquina superior pegada a la esquina superior del cuadro (viewport)
          (AS:fit-table-vp vpTabla ti)
          ;; Grilla de coordenadas sobre el viewport principal
          (if (and vpMain *GRILLA_ACTIVA*)
            (progn
              (command "_.PSPACE")
              (AS:draw-grid targetLay vpMain nil nil)
            )
          )
          (command "_.ZOOM" "_E")
          (if (not *AS_BATCH_ACTIVO*) (command "_.REGENALL"))
        )
        (if (not *AS_BATCH_ACTIVO*) (command "_.REGENALL"))
      )

      (princ (strcat "\n[OK] AJUSTAR_FULLPP finalizado (1/" (AS:fmt-scale sc) "):"
                     "\n  - Textos VERTICES ajustados:  " (itoa cntVert)
                     " (altura Modelo = " (rtos hVert 2 3) " m -> " (rtos mmVert 2 2) " mm papel)"
                     "\n  - Textos ANGULOS ajustados:   " (itoa cntAng)
                     " (altura Modelo = " (rtos hAng 2 3) " m -> " (rtos mmAng 2 2) " mm papel)"
                     "\n  - Textos DISTANCIA ajustados: " (itoa cntDist)
                     " (altura Modelo = " (rtos hDist 2 3) " m -> " (rtos mmDist 2 2) " mm papel)"))
      (if (> cntMov 0)
        (princ (strcat "\n  - Textos acercados a su vertice/lado: " (itoa cntMov)))
      )
      (if (> cntSkip 0)
        (princ (strcat "\n  - Textos ignorados por estar lejos de la poligonal (otro sector?): " (itoa cntSkip)))
      )
      (if (> cntCirc 0)
        (princ (strcat "\n  - Circulos de vertice ajustados: " (itoa cntCirc)))
      )
      (if *TEXTOS_A_NEGRO*
        (princ (strcat "\n  - Textos pasados a color NEGRO (lineweight " (if *TEXTO_LW* (rtos (/ *TEXTO_LW* 100.0) 2 2) "sin cambio") " mm): " (itoa cntBlack)))
      )
      (if (> cntTbl 0)
        (princ "\n  - [AVISO] La tabla es un objeto TABLA de AutoCAD: su color de celda no se cambia por LISP.")
      )
      (cond
        ((and vpTabla (> tCnt 0))
          (princ (strcat "\n  - Tabla DATOS_TECNICOS (" (itoa tCnt) " entidades) encajada con su esquina superior en el cuadro!"))
        )
        ((null vpTabla)
          (princ "\n  - [AVISO] No hay vpTabla en este layout. Ejecuta MARCAR_CUADRO_TABLA en la plantilla.")
        )
        (T
          (princ "\n  - [AVISO] No se hallaron entidades en DATOS_TECNICOS cerca del cuadro guia. Si la tabla quedo lejos, usa ENCAJAR_TABLA.")
        )
      )
    )
  )

  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (princ)
)


;; Comando interactivo: ajusta el sector del layout activo
(defun c:AJUSTAR_FULLPP (/ *error* oldErr oldCmd oldOsm info targetLay sc pBox rBox polyLay
                           inV inA inD mmVert mmAng mmDist)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE"))

  (defun *error* (msg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en AJUSTAR_FULLPP: " msg))
    )
    (princ)
  )

  (setq info (AS:resolve-active-sector)
        targetLay (nth 0 info)
        sc        (nth 1 info)
        pBox      (nth 2 info)
        rBox      (nth 3 info)
        polyLay   (nth 4 info))

  (if (or (null sc) (null pBox))
    (princ "\n[AVISO] No se detecto sector activo. Ejecuta PROBAR_SECTOR o parate en un layout generado.")
    (progn
      (princ (strcat "\n[AJUSTAR_FULLPP] Sector: "
                     (if targetLay targetLay (if *AS_LAST_CODE* *AS_LAST_CODE* "ACTUAL"))
                     " | Escala: 1/" (AS:fmt-scale sc)))
      (setq inV (getreal (strcat "\nAltura texto VERTICES en papel mm <" (rtos *FULLPP_VERT_MM* 2 2) ">: ")))
      (setq mmVert (if (and inV (> inV 0.1)) inV *FULLPP_VERT_MM*))
      (setq inA (getreal (strcat "\nAltura texto ANGULOS en papel mm <" (rtos *FULLPP_ANG_MM* 2 2) ">: ")))
      (setq mmAng (if (and inA (> inA 0.1)) inA *FULLPP_ANG_MM*))
      (setq inD (getreal (strcat "\nAltura texto DISTANCIA en papel mm <" (rtos *FULLPP_DIST_MM* 2 2) ">: ")))
      (setq mmDist (if (and inD (> inD 0.1)) inD *FULLPP_DIST_MM*))
      (AS:ajustar-core targetLay sc pBox rBox polyLay mmVert mmAng mmDist nil)
    )
  )

  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 4: ENCAJAR_TABLA (Encuadre manual 2 clics de vpTabla)
;; =====================================================================

(defun c:ENCAJAR_TABLA (/ *error* oldErr oldCmd curTab vps vpTabla vpId ed status locked p1 p2)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO"))

  (defun *error* (msg)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en ENCAJAR_TABLA: " msg))
    )
    (princ)
  )

  (setq curTab (getvar "CTAB"))
  (if (= (strcase curTab) "MODEL")
    (princ "\n[AVISO] Ejecuta ENCAJAR_TABLA desde una pestana de Layout.")
    (progn
      (setvar "CMDECHO" 0)
      (command "_.PSPACE")
      (setq vps (AS:find-vps curTab)
            vpTabla (nth 2 vps))
      (if (null vpTabla)
        (princ (strcat "\n[AVISO] No hay viewport en capa " *CAPA_VP_TABLA*
                       " en este layout. Ejecuta MARCAR_CUADRO_TABLA primero."))
        (progn
          (setq vpId (AS:ensure-vp-on vpTabla)
                ed (entget vpTabla)
                status (if (assoc 90 ed) (cdr (assoc 90 ed)) 0)
                locked (/= 0 (logand status 16384)))
          (if locked (command "_.-VPORTS" "_L" "_OFF" vpTabla ""))
          (command "_.MSPACE")
          (if vpId (setvar "CVPORT" vpId))
          (princ "\nMarca las 2 esquinas de tu tabla DATOS_TECNICOS (su esquina superior se pegara al cuadro):")
          (setq p1 (getpoint "\nPrimera esquina de la tabla: "))
          (if p1
            (progn
              (setq p2 (getcorner p1 "\nEsquina opuesta de la tabla: "))
              (if p2 (AS:vp-zoom-anchored vpTabla (car p1) (cadr p1) (car p2) (cadr p2)))
            )
          )
          (command "_.PSPACE")
          (if *BLOQUEAR_VP_TABLA*
            (command "_.-VPORTS" "_L" "_ON" vpTabla "")
          )
          (princ "\n[OK] Tabla encuadrada en vpTabla con su esquina superior pegada al cuadro.")
        )
      )
    )
  )
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 5: GENERAR_LAYOUTS (AISLAMIENTO ESTRICTO POR SECTOR + 2DA PASADA)
;; =====================================================================

(defun c:GENERAR_LAYOUTS (/ *error* oldErr oldCmd oldOsm oldCtab
                            csvPath rows total iIni iFin i rec code newLay
                            polyLay hatchLay vertLay rectLay
                            labelIdx polys res fRep repPath okCnt missCnt
                            createdList item vps vpMain vpTabla)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE")
        oldCtab (getvar "CTAB")
        fRep nil)

  (defun *error* (msg)
    (if fRep (close fRep))
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en GENERAR_LAYOUTS: " msg))
    )
    (princ)
  )

  (if (not (AS:layout-exists-p *LAYOUT_BASE*))
    (princ (strcat "\nERROR: No existe el layout plantilla '" *LAYOUT_BASE* "' en este dibujo."))
    (progn
      (setq csvPath (AS:get-csv-path))
      (if (null csvPath)
        (princ "\nCancelado: no se selecciono el CSV.")
        (progn
          (setq rows (AS:read-csv csvPath)
                total (length rows))
          (princ (strcat "\nCSV cargado: " (itoa total) " sectores."))
          (setq iIni (getint (strcat "\nFila inicial [1-" (itoa total) "] <1>: ")))
          (if (null iIni) (setq iIni 1))
          (setq iFin (getint (strcat "\nFila final [" (itoa iIni) "-" (itoa total) "] <" (itoa total) ">: ")))
          (if (null iFin) (setq iFin total))
          (setq iIni (max 1 (min iIni total))
                iFin (max iIni (min iFin total)))

          (setvar "CMDECHO" 0)
          (setvar "OSMODE" 0)
          (princ "\nIndexando etiquetas y poligonos del Modelo...")
          (setq labelIdx (AS:index-labels)
                polys (AS:index-polys)
                createdList nil)
          (princ (strcat "\nIndexados: " (itoa (length labelIdx)) " codigos y "
                         (itoa (length polys)) " poligonos."))

          (setq repPath (strcat (getvar "DWGPREFIX") "REPORTE_LAYOUTS_"
                                (itoa iIni) "_" (itoa iFin) ".txt")
                fRep (open repPath "w")
                okCnt 0 missCnt 0 i iIni)
          (if fRep
            (write-line "FILA | CODIGO | ESCALA | ESTADO" fRep)
          )

          (while (<= i iFin)
            (setq rec (nth (1- i) rows)
                  code (cdr (assoc "CODIGO" rec))
                  newLay code
                  polyLay  (strcat "AUTO_SEC_" code "_POLY")
                  hatchLay (strcat "AUTO_SEC_" code "_HATCH")
                  vertLay  (strcat "AUTO_SEC_" code "_VERT")
                  rectLay  (strcat "AUTO_SEC_" code "_CUADRO"))
            (princ (strcat "\n[" (itoa i) "/" (itoa iFin) "] Procesando " code "..."))
            (if (null (cdr (assoc code labelIdx)))
              (progn
                (setq missCnt (1+ missCnt))
                (princ " NO ENCONTRADO EN MAPA")
                (if fRep (write-line (strcat (itoa i) " | " code " | - | NO_ENCONTRADO_EN_DWG") fRep))
              )
              (progn
                (if (not (AS:layout-exists-p newLay))
                  (command "_.LAYOUT" "_C" *LAYOUT_BASE* newLay)
                )
                (setq res (AS:apply-sector-to-layout
                            newLay rec labelIdx polys
                            polyLay hatchLay vertLay rectLay T))
                (if res
                  (progn
                    (setq okCnt (1+ okCnt)
                          createdList (cons (list newLay polyLay hatchLay vertLay rectLay) createdList))
                    (princ (strcat " 1/" (AS:fmt-scale (nth 0 res)) " (" (nth 1 res) ")"))
                    (if fRep
                      (write-line (strcat (itoa i) " | " code " | 1/"
                                          (AS:fmt-scale (nth 0 res)) " | " (nth 1 res)) fRep)
                    )
                  )
                  (progn
                    (setq missCnt (1+ missCnt))
                    (if fRep (write-line (strcat (itoa i) " | " code " | - | ERROR") fRep))
                  )
                )
              )
            )
            (setq i (1+ i))
          )

          ;; Segunda pasada: reafirmar aislamiento VPLAYER en vpMain y vpTabla
          (princ "\nReafirmando aislamiento estricto de capas por layout (VPLAYER)...")
          (foreach item createdList
            (setq newLay   (nth 0 item)
                  polyLay  (nth 1 item)
                  hatchLay (nth 2 item)
                  vertLay  (nth 3 item)
                  rectLay  (nth 4 item))
            (setvar "CTAB" newLay)
            (setq vps (AS:find-vps newLay)
                  vpMain  (nth 0 vps)
                  vpTabla (nth 2 vps))
            (if (nth 1 vps)
              (AS:vp-freeze-layers (nth 1 vps) *CAPAS_UBIC_OCULTAS*)
            )
            (if vpMain
              (AS:set-vp-only-layers vpMain (AS:build-keep-layers-map polyLay hatchLay vertLay))
            )
            (if (and vpTabla *MOSTRAR_CUADRO_GUIA*)
              (AS:set-vp-only-layers vpTabla (AS:build-keep-layers-table rectLay))
            )
          )

          (if fRep (progn (close fRep) (setq fRep nil)))
          (princ (strcat "\n\nTERMINADO! Layouts creados/actualizados: " (itoa okCnt)
                         " | Omitidos: " (itoa missCnt)))
          (princ (strcat "\nReporte guardado en: " repPath))
        )
      )
    )
  )
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 6: EXPORTAR_PDFS (EXPORTA LOS LAYOUTS EXISTENTES SIN RECONSTRUIR)
;; =====================================================================

(defun c:EXPORTAR_PDFS (/ *error* oldErr oldCmd oldOsm oldBg oldCtab
                          csvPath outPick outDir rows total iIni iFin i
                          rec code pdfPath fRep repPath okCnt missCnt errCnt plotOk)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE")
        oldBg  (getvar "BACKGROUNDPLOT")
        oldCtab (getvar "CTAB")
        fRep nil)

  (defun *error* (msg)
    (if fRep (close fRep))
    (setvar "CTAB" oldCtab)
    (setvar "BACKGROUNDPLOT" oldBg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en EXPORTAR_PDFS: " msg))
    )
    (princ)
  )

  (princ "\nEXPORTAR_PDFS v21: se exportan los LAYOUTS YA GENERADOS mediante ActiveX PlotToFile.")
  (princ "\nNo se reconstruyen sectores, no se usa TEMP_EXPORT_PDF y no se toca la geometria.")
  (setq csvPath (AS:get-csv-path))
  (if (null csvPath)
    (princ "\nCancelado: no se selecciono el CSV.")
    (progn
      (setq rows (AS:read-csv csvPath)
            total (length rows))
      (if (or (null rows) (= total 0))
        (princ "\n[ERROR] El CSV no contiene sectores.")
        (progn
          (princ (strcat "\nCSV cargado: " (itoa total) " sectores."))
          (setq iIni (getint (strcat "\nFila inicial [1-" (itoa total) "] <1>: ")))
          (if (null iIni) (setq iIni 1))
          (setq iFin (getint (strcat "\nFila final [" (itoa iIni) "-" (itoa total) "] <" (itoa total) ">: ")))
          (if (null iFin) (setq iFin total))
          (setq iIni (max 1 (min iIni total))
                iFin (max iIni (min iFin total)))
          (setq outPick
            (getfiled "Elige la CARPETA donde guardar los PDFs (pulsa Guardar)"
                      (strcat (getvar "DWGPREFIX") "GUARDAR_AQUI.pdf") "pdf" 1))
          (if (null outPick)
            (princ "\nCancelado: no se eligio carpeta de salida.")
            (progn
              (setq outDir (AS:path-dir outPick)
                    repPath (strcat outDir "REPORTE_PDFS_" (itoa iIni) "_" (itoa iFin) ".txt")
                    fRep (open repPath "w")
                    okCnt 0 missCnt 0 errCnt 0 i iIni)
              (if fRep
                (write-line "FILA | CODIGO | ESTADO | ARCHIVO_PDF" fRep))
              (setvar "CMDECHO" 0)
              (setvar "OSMODE" 0)
              (setvar "BACKGROUNDPLOT" 0)
              (while (<= i iFin)
                (setq rec (nth (1- i) rows)
                      code (cdr (assoc "CODIGO" rec)))
                (princ (strcat "\n[" (itoa i) "/" (itoa iFin) "] " (if code code "(sin codigo)") ": "))
                (cond
                  ((or (null code) (= code ""))
                    (setq missCnt (1+ missCnt))
                    (princ "CODIGO_VACIO")
                    (if fRep (write-line (strcat (itoa i) " | - | CODIGO_VACIO | -") fRep))
                  )
                  ((not (AS:layout-exists-p code))
                    (setq missCnt (1+ missCnt))
                    (princ "LAYOUT_NO_EXISTE (no se reconstruyo para evitar alterar el plano)")
                    (if fRep
                      (write-line (strcat (itoa i) " | " code " | LAYOUT_NO_EXISTE | -") fRep))
                  )
                  (T
                    ;; Se imprime exactamente el layout existente con sus escalas,
                    ;; viewports, tabla en Papel, mascara y orden ya aprobados.
                    (setq pdfPath (AS:export-path outDir code)
                          plotOk (AS:plot-layout-pdf code pdfPath))
                    (if plotOk
                      (progn
                        (setq okCnt (1+ okCnt))
                        (princ "PDF_OK")
                        (if fRep
                          (write-line (strcat (itoa i) " | " code " | OK | " pdfPath) fRep))
                      )
                      (progn
                        (setq errCnt (1+ errCnt))
                        (princ "ERROR_PLOT")
                        (if fRep
                          (write-line (strcat (itoa i) " | " code " | ERROR_PLOT | " pdfPath) fRep))
                      )
                    )
                  )
                )
                (setq i (1+ i))
              )
              (if fRep (progn (close fRep) (setq fRep nil)))
              (setvar "CTAB" oldCtab)
              (princ (strcat "\n\nEXPORTACION FINALIZADA | PDFs correctos: " (itoa okCnt)
                             " | Layouts inexistentes: " (itoa missCnt)
                             " | Errores de ploteo: " (itoa errCnt)))
              (princ (strcat "\nCarpeta: " outDir "\nReporte: " repPath))
            )
          )
        )
      )
    )
  )
  (setvar "CTAB" oldCtab)
  (setvar "BACKGROUNDPLOT" oldBg)
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)

;; =====================================================================
;; COMANDO 6B: TEXTOS_NEGRO (pone los textos en color negro en Modelo)
;; =====================================================================

(defun c:TEXTOS_NEGRO (/ *error* oldErr oldCmd opt ss i n cnt layStr lay)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO"))

  (defun *error* (msg)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en TEXTOS_NEGRO: " msg))
    )
    (princ)
  )

  (setvar "CMDECHO" 0)
  (initget "Fullpp Todos")
  (setq opt (getkword "\nTextos a poner en NEGRO [Fullpp/Todos] <Fullpp>: "))
  (if (null opt) (setq opt "Fullpp"))

  (if (= opt "Todos")
    (setq ss (ssget "_X" '((0 . "TEXT,MTEXT,INSERT") (410 . "Model"))))
    (progn
      (setq layStr "")
      (foreach lay *CAPAS_TEXTO_NEGRO*
        (setq layStr (if (= layStr "") lay (strcat layStr "," lay)))
      )
      (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT,INSERT") (cons 8 layStr) '(410 . "Model"))))
    )
  )

  (setq cnt 0)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq cnt (+ cnt (AS:blacken-ent (ssname ss i) nil)))
        (setq i (1+ i))
      )
    )
  )
  (command "_.REGENALL")
  (princ (strcat "\n[OK] TEXTOS_NEGRO (" opt "): " (itoa cnt) " textos pasados a color negro en Modelo."))
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 6C: GRILLA_COORD (grilla de coordenadas en el layout activo)
;; =====================================================================

(defun c:GRILLA_COORD (/ *error* oldErr oldCmd curTab vps vpMain iv oldInt n)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        curTab (getvar "CTAB")
        oldInt *GRILLA_INTERVALO*)

  (defun *error* (msg)
    (setq *GRILLA_INTERVALO* oldInt)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en GRILLA_COORD: " msg))
    )
    (princ)
  )

  (if (= (strcase curTab) "MODEL")
    (princ "\n[AVISO] Ve a un layout de sector y ejecuta GRILLA_COORD.")
    (progn
      (setvar "CMDECHO" 0)
      (setq iv (getreal "\nIntervalo de grilla en metros <automatico>: "))
      (if (and iv (> iv 0.0)) (setq *GRILLA_INTERVALO* iv))
      (command "_.PSPACE")
      (setq vps (AS:find-vps curTab)
            vpMain (nth 0 vps))
      (if vpMain
        (progn
          (setq *GRILLA_ACTIVA* T)
          (setq n (AS:draw-grid curTab vpMain nil nil))
          (command "_.REGEN")
          (princ (strcat "\n[OK] Grilla de coordenadas dibujada (" (itoa n) " lineas) en capa " *CAPA_GRILLA* "."))
        )
        (princ "\n[AVISO] No se encontro el viewport principal en este layout.")
      )
      (setq *GRILLA_INTERVALO* oldInt)
      (setvar "CMDECHO" oldCmd)
    )
  )
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 6D: EXPORTAR_LAYOUTS (un PDF por layout, con el nombre del layout)
;; Exporta los layouts TAL COMO LOS TIENES (respeta tus ajustes con AJUSTAR_FULLPP)
;; =====================================================================

(defun c:EXPORTAR_LAYOUTS (/ *error* oldErr oldCmd oldOsm oldBg oldCtab
                             opt outPick outDir names lay up pdfPath okCnt i n
                             fRep repPath)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE")
        oldBg  (getvar "BACKGROUNDPLOT")
        oldCtab (getvar "CTAB")
        fRep nil)

  (defun *error* (msg)
    (if fRep (close fRep))
    (setvar "BACKGROUNDPLOT" oldBg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en EXPORTAR_LAYOUTS: " msg))
    )
    (princ)
  )

  (initget "Actual Todos")
  (setq opt (getkword "\nLayouts a exportar [Actual/Todos] <Todos>: "))
  (if (null opt) (setq opt "Todos"))

  ;; Lista de layouts
  (setq names nil)
  (if (= opt "Actual")
    (if (/= (strcase oldCtab) "MODEL") (setq names (list oldCtab)))
    (foreach lay (layoutlist)
      (setq up (strcase lay))
      (if (and (/= up "MODEL")
               (/= up (strcase *LAYOUT_BASE*))
               (/= up "TEMP_EXPORT_PDF"))
        (setq names (append names (list lay)))
      )
    )
  )

  (if (null names)
    (princ "\n[AVISO] No hay layouts para exportar.")
    (progn
      (setq outPick (getfiled "Elige la CARPETA donde guardar los PDFs (pulsa Guardar)"
                              (strcat (getvar "DWGPREFIX") "GUARDAR_AQUI.pdf") "pdf" 1))
      (if (null outPick)
        (princ "\nCancelado: no se eligio carpeta de salida.")
        (progn
          (setq outDir (AS:path-dir outPick)
                n (length names)
                okCnt 0 i 0)
          (princ (strcat "\nSe exportaran " (itoa n) " layout(s) a: " outDir))
          (setvar "CMDECHO" 0)
          (setvar "OSMODE" 0)
          (setvar "BACKGROUNDPLOT" 0)
          (setq repPath (strcat outDir "REPORTE_LAYOUTS_PDF.txt")
                fRep (open repPath "w"))
          (if fRep (write-line "LAYOUT | ARCHIVO_PDF" fRep))
          (foreach lay names
            (setq i (1+ i)
                  pdfPath (AS:export-path outDir lay))
            (princ (strcat "\n[" (itoa i) "/" (itoa n) "] " lay " -> " pdfPath))
            (if (AS:plot-layout-pdf lay pdfPath)
              (progn
                (setq okCnt (1+ okCnt))
                (if fRep (write-line (strcat lay " | OK | " pdfPath) fRep))
              )
              (if fRep (write-line (strcat lay " | ERROR_PLOT | " pdfPath) fRep))
            )
          )
          (if fRep (progn (close fRep) (setq fRep nil)))
          (setvar "CTAB" oldCtab)
          (princ (strcat "\n\nEXPORTACION FINALIZADA! PDFs generados: " (itoa okCnt)
                         " (un archivo por layout, con el nombre del layout)"))
          (princ (strcat "\nCarpeta: " outDir))
        )
      )
    )
  )
  (setvar "BACKGROUNDPLOT" oldBg)
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)


;; =====================================================================
;; COMANDO 8: AUTO_TODO  (todo el flujo para N sectores sin intervenir)
;;   por sector:  layout -> poligono + cuadro guia -> FULLPP -> ajuste de textos/tabla
;;                -> negro + lineweight -> grilla -> PDF con el nombre del layout
;; =====================================================================

;; Encuadra Modelo sobre el poligono verde + el cuadro guia
(defun AS:zoom-poly-rect (pBox rBox / x1 y1 x2 y2 pad)
  (setq x1 (min (nth 0 pBox) (nth 0 rBox))
        y1 (min (nth 1 pBox) (nth 1 rBox))
        x2 (max (nth 2 pBox) (nth 2 rBox))
        y2 (max (nth 3 pBox) (nth 3 rBox))
        pad (max 2.0 (* 0.12 (max (- x2 x1) (- y2 y1)))))
  (setvar "CTAB" "Model")
  (command "_.ZOOM" "_W" (list (- x1 pad) (- y1 pad) 0.0) (list (+ x2 pad) (+ y2 pad) 0.0))
)

;; Primera entidad (nombre) de una capa en Modelo, o nil
(defun AS:first-ent-on-layer (layName / ss)
  (setq ss (ssget "_X" (list (cons 8 layName) '(410 . "Model"))))
  (if ss (ssname ss 0) nil)
)

;; Conjunto con las entidades creadas DESPUES de lastEnt (solo entidades principales)
(defun AS:new-ents-since (lastEnt / e out typ)
  (setq e (if lastEnt (entnext lastEnt) (entnext))
        out nil)
  (while e
    (setq typ (cdr (assoc 0 (entget e))))
    (if (not (member typ '("ATTRIB" "VERTEX" "SEQEND")))
      (if out (ssadd e out) (setq out (ssadd e)))
    )
    (setq e (entnext e))
  )
  out
)

(defun AS:pdf-name (outDir code)
  (strcat outDir (AS:safe-filename code) ".pdf")
)

;; ---------- Validacion de lo que genero FULLPP en un sector ----------

(defun AS:erase-ss (ss / i en)
  (setq i 0)
  (while (< i (sslength ss))
    (setq en (ssname ss i))
    (if (entget en) (entdel en))
    (setq i (1+ i))
  )
)

;; Deja visibles solo las capas del sector actual (evita elegir un poligono vecino)
(defun AS:isolate-sector (layList / lst lay)
  (setvar "CLAYER" "0")
  (command "_.-LAYER" "_OFF" "AUTO_SEC_*" "")
  (setq lst "")
  (foreach lay layList
    (if (tblsearch "LAYER" lay)
      (setq lst (if (= lst "") lay (strcat lst "," lay)))
    )
  )
  (if (/= lst "") (command "_.-LAYER" "_ON" lst ""))
  (setq *AS_ISOLADO* T)
)

(defun AS:restore-sectors ()
  (command "_.-LAYER" "_ON" "AUTO_SEC_*" "")
  (setq *AS_ISOLADO* nil)
)

;; Revisa que FULLPP se ejecuto con las opciones correctas y sobre el sector correcto.
;; Devuelve lista de problemas (strings) o nil si todo esta bien
(defun AS:validate-fullpp (ssNew polyLay rBox
                           / ptLists verts pts q i n en ed typ lay str c best d b
                             nCirc nMatch nTxtV nTxtNum nTxtD nDimD nTbl
                             tx1 ty1 tx2 ty2 rcx rcy rw rh probs)
  (setq probs nil nCirc 0 nMatch 0 nTxtV 0 nTxtNum 0 nTxtD 0 nDimD 0 nTbl 0 tx1 nil
        verts nil)
  (setq ptLists (AS:layer-ptlists polyLay))
  (foreach pts ptLists (foreach q pts (setq verts (cons q verts))))
  (setq i 0 n (sslength ssNew))
  (while (< i n)
    (setq en (ssname ssNew i)
          ed (entget en)
          typ (cdr (assoc 0 ed))
          lay (strcase (cdr (assoc 8 ed))))
    (cond
      ((= lay "VERTICES")
        (cond
          ((= typ "CIRCLE")
            (setq nCirc (1+ nCirc)
                  c (cdr (assoc 10 ed))
                  best 1e99)
            (foreach q verts
              (setq d (AS:dist2d c q))
              (if (< d best) (setq best d))
            )
            (if (<= best 0.05) (setq nMatch (1+ nMatch)))
          )
          ((member typ '("TEXT" "MTEXT"))
            (setq nTxtV (1+ nTxtV)
                  str (cdr (assoc 1 ed)))
            (if (and str (not (wcmatch (strcase str) "*[A-Z]*")))
              (setq nTxtNum (1+ nTxtNum))
            )
          )
        )
      )
      ((= lay "DISTANCIA")
        (cond
          ((member typ '("TEXT" "MTEXT")) (setq nTxtD (1+ nTxtD)))
          ((wcmatch typ "*DIMENSION*")    (setq nDimD (1+ nDimD)))
        )
      )
      ((= lay "DATOS_TECNICOS")
        (setq nTbl (1+ nTbl)
              b (AS:ent-bbox en))
        (if b
          (if (null tx1)
            (setq tx1 (nth 0 b) ty1 (nth 1 b) tx2 (nth 2 b) ty2 (nth 3 b))
            (progn
              (if (< (nth 0 b) tx1) (setq tx1 (nth 0 b)))
              (if (< (nth 1 b) ty1) (setq ty1 (nth 1 b)))
              (if (> (nth 2 b) tx2) (setq tx2 (nth 2 b)))
              (if (> (nth 3 b) ty2) (setq ty2 (nth 3 b)))
            )
          )
        )
      )
    )
    (setq i (1+ i))
  )
  (if (= nCirc 0)
    (setq probs (cons "No hay circulos en los vertices (marca 'Dibujar circulos en los vertices')." probs))
    (if (< (/ (float nMatch) nCirc) 0.8)
      (setq probs (cons "El poligono seleccionado NO coincide con el poligono verde de este sector." probs))
    )
  )
  (if (and (> nTxtV 0) (< nTxtNum (* 0.6 nTxtV)))
    (setq probs (cons "Los vertices salieron en LETRAS (elige 'Numeros')." probs))
  )
  (if (> nDimD 0)
    (setq probs (cons "Las distancias salieron como DIMENSION (elige 'Texto')." probs))
    (if (= nTxtD 0)
      (setq probs (cons "No se generaron textos de distancia." probs))
    )
  )
  (if (= nTbl 0)
    (setq probs (cons "No se genero el cuadro de datos tecnicos (CDT)." probs))
    (if (and rBox tx1)
      (progn
        (setq rw (- (nth 2 rBox) (nth 0 rBox))
              rh (- (nth 3 rBox) (nth 1 rBox))
              rcx (* 0.5 (+ (nth 0 rBox) (nth 2 rBox)))
              rcy (* 0.5 (+ (nth 1 rBox) (nth 3 rBox))))
        (if (> (AS:dist2d (list (* 0.5 (+ tx1 tx2)) (* 0.5 (+ ty1 ty2))) (list rcx rcy))
               (max rw rh))
          (setq probs (cons "El CDT quedo lejos del cuadro cian (Pick < en otro rectangulo)." probs))
        )
      )
    )
  )
  (reverse probs)
)

;; Ejecuta FULLPP para un sector.
;;  - *FULLPP_ARGS* = nil  -> modo MANUAL: FULLPP te pide lo que necesite y tu respondes
;;  - *FULLPP_ARGS* = lista -> modo AUTOMATICO: se le envian esos datos como respuestas
(defun AS:run-fullpp (polyEnt rectEnt pBox rBox / args a ss k)
  ;; Preseleccionar poligono + cuadro (por si FULLPP usa la seleccion previa)
  (if (and *FULLPP_PRESELECT* polyEnt rectEnt (boundp 'sssetfirst))
    (progn
      (setq ss (ssadd polyEnt))
      (ssadd rectEnt ss)
      (sssetfirst nil ss)
    )
  )
  (setvar "CMDECHO" 1)
  (if *FULLPP_ARGS*
    (progn
      (setq args nil)
      (foreach a *FULLPP_ARGS*
        (setq args
          (append args
            (list
              (cond
                ((eq a 'POLY)     polyEnt)
                ((eq a 'RECT)     rectEnt)
                ((eq a 'RECT_TL)  (list (nth 0 rBox) (nth 3 rBox) 0.0))
                ((eq a 'RECT_BL)  (list (nth 0 rBox) (nth 1 rBox) 0.0))
                ((eq a 'RECT_CEN) (list (* 0.5 (+ (nth 0 rBox) (nth 2 rBox)))
                                        (* 0.5 (+ (nth 1 rBox) (nth 3 rBox))) 0.0))
                ((eq a 'POLY_CEN) (list (* 0.5 (+ (nth 0 pBox) (nth 2 pBox)))
                                        (* 0.5 (+ (nth 1 pBox) (nth 3 pBox))) 0.0))
                ((eq a 'ENTER)    "")
                (T a)
              )
            )
          )
        )
      )
      (apply 'command (cons *FULLPP_CMD* args))
    )
    (command *FULLPP_CMD*)
  )
  ;; Si FULLPP sigue esperando datos, ceder el control al usuario hasta que termine
  (setq k 0)
  (while (and (> (getvar "CMDACTIVE") 0) (< k 500))
    (command pause)
    (setq k (1+ k))
  )
  (setq *AS_FULLPP_LASTMSG* (getvar "LASTPROMPT"))
  (if (boundp 'sssetfirst) (sssetfirst nil))
  (setvar "CMDECHO" 0)
)

;; Borra todas las entidades de una capa en cualquier espacio (Modelo/Papel).
(defun AS:erase-layer-any-space (layName / ss i n en cnt ed layEd flags)
  (setq cnt 0)
  (if (and layName (/= layName ""))
    (progn
      ;; Desbloquear temporalmente la capa generada, si estuviera bloqueada.
      (if (setq layEd (tblsearch "LAYER" layName))
        (progn
          (setq flags (if (assoc 70 layEd) (cdr (assoc 70 layEd)) 0))
          (if (/= 0 (logand flags 4))
            (progn
              (setq layEd (subst (cons 70 (- flags 4)) (assoc 70 layEd) layEd))
              (entmod layEd)
            )
          )
        )
      )
      (if (setq ss (ssget "_X" (list (cons 8 layName))))
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i))
            (if (and en (entdel en)) (setq cnt (1+ cnt)))
            (setq i (1+ i))
          )
        )
      )
    )
  )
  cnt
)

;; Elimina definicion de capa solo si ya no contiene entidades y no es una capa base.
(defun AS:delete-empty-generated-layer (layName / acad doc lays obj res oldLay)
  (setq oldLay (getvar "CLAYER"))
  (if (and layName
           (/= layName "")
           (/= (strcase layName) "0")
           (/= (strcase layName) "DEFPOINTS")
           (tblsearch "LAYER" layName)
           (null (ssget "_X" (list (cons 8 layName)))))
    (progn
      (if (= (strcase oldLay) (strcase layName)) (setvar "CLAYER" "0"))
      (vl-load-com)
      (setq acad (vlax-get-acad-object)
            doc (vla-get-ActiveDocument acad)
            lays (vla-get-Layers doc)
            obj (vl-catch-all-apply 'vla-Item (list lays layName)))
      (if (vl-catch-all-error-p obj)
        (setq res nil)
        (progn
          (setq res (vl-catch-all-apply 'vla-Delete (list obj)))
          (if (vl-catch-all-error-p res) (setq res nil) (setq res T))
        )
      )
      (if (and oldLay (tblsearch "LAYER" oldLay)) (setvar "CLAYER" oldLay))
      (if res 1 0)
    )
    0
  )
)

;; Limpia entidades y capas auxiliares del fondo/escala de cada layout de un sector.
(defun AS:erase-generated-scale-overlays (code / pattern ss i n en lay rec first layerNames nLay nEnt)
  (setq pattern (strcat "AUTO_SEC_" (strcase code) "*_ESC_UBIC,AUTO_SEC_"
                        (strcase code) "*_ESC_MASK")
        nEnt 0 nLay 0 layerNames nil)
  (if (setq ss (ssget "_X" (list (cons 8 pattern))))
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i))
        (if (and en (entdel en)) (setq nEnt (1+ nEnt)))
        (setq i (1+ i)))))
  (setq first T)
  (while (setq rec (tblnext "LAYER" first))
    (setq first nil
          lay (cdr (assoc 2 rec)))
    (if (and lay
             (or (wcmatch (strcase lay) (strcat "AUTO_SEC_" (strcase code) "*_ESC_UBIC"))
                 (wcmatch (strcase lay) (strcat "AUTO_SEC_" (strcase code) "*_ESC_MASK"))))
      (setq layerNames (cons lay layerNames))))
  (foreach lay layerNames
    (setq nLay (+ nLay (AS:delete-empty-generated-layer lay))))
  (list nEnt nLay)
)

;; Limpieza de geometria creada por AUTO_TODO para UN sector.
;; No toca capas ni entidades fuente (AFECTACIONES2, DV_GIS, L53, etiquetas, etc.).
(defun AS:cleanup-generated-sector-code (code / names lay nEnt nLay nRemain ss escClean)
  (setq names
    (list
      (strcat "AUTO_SEC_" code "_POLY")
      (strcat "AUTO_SEC_" code "_HATCH")
      (strcat "AUTO_SEC_" code "_VERT")
      (strcat "AUTO_SEC_" code "_CUADRO")
      (strcat "AUTO_SEC_" code "_ANOT_VERT")
      (strcat "AUTO_SEC_" code "_ANOT_DIST")
      (strcat "AUTO_SEC_" code "_ANOT_TABLA")
      (strcat "AUTO_SEC_" code "_GRILLA")
      (strcat "AUTO_SEC_" code "_VIV_BORDE")
      (strcat "AUTO_SEC_" code "_VIV_HATCH")
      (strcat "AUTO_SEC_" code "_COLIND")
      (strcat "AUTO_SEC_" code "_AFECT2_3D")
      (strcat "AUTO_SEC_" code "_AFECT2_FALLBACK")
      (strcat "AUTO_SEC_" code "_CONTORNO_NEGRO")
    )
    nEnt 0 nLay 0)
  ;; Primero quitar objetos; después borrar solo definiciones vacías de esas capas.
  (foreach lay names
    (setq nEnt (+ nEnt (AS:erase-layer-any-space lay)))
  )
  (setq escClean (AS:erase-generated-scale-overlays code)
        nEnt (+ nEnt (car escClean)))
  (command "_.REGENALL")
  (foreach lay names
    (setq nLay (+ nLay (AS:delete-empty-generated-layer lay)))
  )
  (setq nLay (+ nLay (cadr escClean)))
  (setq nRemain 0)
  (foreach lay names
    (if (setq ss (ssget "_X" (list (cons 8 lay))))
      (setq nRemain (+ nRemain (sslength ss)))
    )
  )
  (list nEnt nLay nRemain)
)

;; =====================================================================
;; v39: EXPORTACION DWG EDITABLE POR SECTOR
;; El DWG se construye sobre una copia temporal del dibujo guardado. El maestro
;; permanece abierto y no se recortan ni eliminan entidades en el documento fuente.
;; =====================================================================

(defun AS:dwg-doc-valid-p-CORE(doc sheetLayouts / marker versionCount lays item res ok names expected lo nm)
  ;; Valida que sea un editable exportado por esta rutina, no solo un DWG grande.
  ;; USERI1/USERI2 se guardan dentro del dibujo; se escriben en la copia temporal.
  (setq ok nil names nil expected (mapcar 'strcase sheetLayouts))
  (if (and doc sheetLayouts)
    (progn
      (setq marker (vl-catch-all-apply 'vla-GetVariable (list doc "USERI1"))
            versionCount (vl-catch-all-apply 'vla-GetVariable (list doc "USERI2")))
      (if (not (vl-catch-all-error-p marker))
        (if (= (type marker) 'VARIANT) (setq marker (vlax-variant-value marker))))
      (if (not (vl-catch-all-error-p versionCount))
        (if (= (type versionCount) 'VARIANT) (setq versionCount (vlax-variant-value versionCount))))
      (setq lays (vl-catch-all-apply 'vla-get-Layouts (list doc)))
      (if (and (not (vl-catch-all-error-p lays))
               (numberp marker) (= (fix marker) 3906)
               (numberp versionCount) (= (fix versionCount) (length sheetLayouts)))
        (progn
          (vlax-for lo lays
            (setq nm (strcase (vla-get-Name lo)))
            (if (/= nm "MODEL") (setq names (cons nm names)))
          )
          (setq ok (= (length names) (length expected)))
          (foreach item expected
            (if (not (member item names)) (setq ok nil))
          )
        )
      )
    )
  )
  ok
)

(defun AS:dwg-valid-file-p-CORE(path sheetLayouts / sz acad docs srcDoc checkDoc openRes closeRes validRes ok)
  ;; Para conservar un DWG existente, comprueba su marca y sus layouts abriendolo
  ;; temporalmente en solo lectura. Los archivos anteriores a v39 no pasan.
  (setq ok nil checkDoc nil)
  (if (and path (findfile path)
           (setq sz (vl-file-size path))
           (numberp sz) (> sz 1000))
    (progn
      (vl-load-com)
      (setq acad (vlax-get-acad-object)
            srcDoc (vla-get-ActiveDocument acad)
            docs (vla-get-Documents acad)
            openRes (vl-catch-all-apply 'vla-Open (list docs path :vlax-true)))
      (if (not (vl-catch-all-error-p openRes))
        (progn
          (setq checkDoc openRes
                validRes (vl-catch-all-apply 'AS:dwg-doc-valid-p (list checkDoc sheetLayouts)))
          (setq ok (and (not (vl-catch-all-error-p validRes)) validRes))
          (setq closeRes (vl-catch-all-apply 'vla-Close (list checkDoc :vlax-false)))
          (if (not (vl-catch-all-error-p closeRes)) (setq checkDoc nil))
        )
      )
      (if checkDoc
        (vl-catch-all-apply 'vla-Close (list checkDoc :vlax-false)))
      (if srcDoc (vl-catch-all-apply 'vla-Activate (list srcDoc)))
    )
  )
  ok
)

(defun AS:pdf-valid-file-p (path / sz)
  (and path (findfile path)
       (setq sz (vl-file-size path))
       (numberp sz) (> sz 500))
)

(defun AS:viewport-frozen-layer-handles (vpEd / out pair ptr rec h)
  ;; VIEWPORT DXF 331 contiene los handles de las capas congeladas en ese viewport.
  (setq out nil)
  (foreach pair vpEd
    (if (= (car pair) 331)
      (progn
        (setq ptr (cdr pair) rec nil h nil)
        (cond
          ((= (type ptr) 'ENAME)
            (setq rec (entget ptr)
                  h (if rec (cdr (assoc 5 rec)) nil)))
          ((= (type ptr) 'STR)
            (setq h ptr
                  ptr (handent ptr)
                  rec (if ptr (entget ptr) nil))
            (if (and rec (assoc 5 rec)) (setq h (cdr (assoc 5 rec))))
          )
        )
        (if (and h (/= h ""))
          (setq out (cons (strcase h) out))
        )
      )
    )
  )
  out
)

(defun AS:layer-global-visible-p (layName / rec flags aci)
  (setq rec (if layName (tblsearch "LAYER" layName) nil))
  (if (null rec)
    T
    (progn
      (setq flags (if (assoc 70 rec) (cdr (assoc 70 rec)) 0)
            aci (if (assoc 62 rec) (cdr (assoc 62 rec)) 7))
      (and (= 0 (logand flags 1)) (> aci 0))
    )
  )
)

(defun AS:layer-visible-in-sector-vp-p (layName frozenHandles / obj rec h)
  (if (not (AS:layer-global-visible-p layName))
    nil
    (progn
      (setq obj (tblobjname "LAYER" layName)
            rec (if obj (entget obj) nil)
            h (if rec (cdr (assoc 5 rec)) nil))
      (or (null h) (not (member (strcase h) frozenHandles)))
    )
  )
)

(defun AS:viewport-model-box-dwg (vpEnt / ed vpW vpH viewH c12 target twist halfW halfH
                                      dirRaw dir radius topView)
  (if (and vpEnt (setq ed (entget vpEnt)))
    (progn
      (setq vpW (if (and (assoc 40 ed) (numberp (cdr (assoc 40 ed)))) (cdr (assoc 40 ed)) 0.0)
            vpH (if (and (assoc 41 ed) (numberp (cdr (assoc 41 ed)))) (cdr (assoc 41 ed)) 0.0)
            viewH (if (and (assoc 45 ed) (numberp (cdr (assoc 45 ed)))) (cdr (assoc 45 ed)) 0.0)
            c12 (if (and (assoc 12 ed) (listp (cdr (assoc 12 ed)))
                         (numberp (car (cdr (assoc 12 ed))))
                         (numberp (cadr (cdr (assoc 12 ed)))))
                  (cdr (assoc 12 ed)) '(0.0 0.0))
            target (if (and (assoc 17 ed) (listp (cdr (assoc 17 ed)))
                            (numberp (car (cdr (assoc 17 ed))))
                            (numberp (cadr (cdr (assoc 17 ed)))))
                     (cdr (assoc 17 ed)) '(0.0 0.0 0.0))
            twist (if (and (assoc 51 ed) (numberp (cdr (assoc 51 ed)))) (cdr (assoc 51 ed)) 0.0)
            ;; DXF 16 YA ES EL VECTOR 3D COMPLETO (por ejemplo 0,0,1).
            ;; No existen componentes separados en los grupos 26 y 36.
            dirRaw (if (assoc 16 ed) (cdr (assoc 16 ed)) nil)
            dir (if (and (listp dirRaw) (>= (length dirRaw) 3)
                         (numberp (car dirRaw)) (numberp (cadr dirRaw))
                         (numberp (caddr dirRaw)))
                  dirRaw '(0.0 0.0 1.0))
            topView (and (< (abs (car dir)) 1e-6)
                         (< (abs (cadr dir)) 1e-6)
                         (> (abs (caddr dir)) 0.999)))
      (if (and (> vpW 0.0) (> vpH 0.0) (> viewH 0.0))
        (progn
          (setq halfH (* 0.5 viewH)
                halfW (* halfH (/ vpW vpH)))
          (if (and topView (< (abs twist) 1e-8))
            ;; Vista cartografica ortogonal sin giro: limites exactos en WCS XY.
            (list (+ (car target) (- (car c12) halfW))
                  (+ (cadr target) (- (cadr c12) halfH))
                  (+ (car target) (+ (car c12) halfW))
                  (+ (cadr target) (+ (cadr c12) halfH)))
            (progn
              ;; Para cualquier otra vista ortografica, una caja cuadrada amplia
              ;; contiene la proyeccion XY del rectangulo, sin depender del sentido
              ;; del giro, la orientacion de la vista o el eje vertical del modelo.
              (setq radius (+ (sqrt (+ (* (car c12) (car c12))
                                       (* (cadr c12) (cadr c12))))
                              halfW halfH))
              (list (- (car target) radius) (- (cadr target) radius)
                    (+ (car target) radius) (+ (cadr target) radius))
            )
          )
        )
        (AS:vp-model-bounds vpEnt)
      )
    )
    nil
  )
)

(defun AS:bbox-overlaps-inclusive-dwg (a b)
  ;; Interseccion inclusiva: conserva tambien puntos/lineas degeneradas y
  ;; entidades que tocan exactamente el borde visible del viewport.
  (and a b
       (<= (nth 0 a) (nth 2 b)) (>= (nth 2 a) (nth 0 b))
       (<= (nth 1 a) (nth 3 b)) (>= (nth 3 a) (nth 1 b)))
)

(defun AS:sector-viewport-regions (sheetLayouts / regions lay ss i en ed vpId status flags
                                               frozen box)
  (setq regions nil)
  (foreach lay sheetLayouts
    (setq ss (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 lay))))
    (if ss
      (progn
        (setq i 0)
        (while (< i (sslength ss))
          (setq en (ssname ss i)
                ed (entget en)
                vpId (if (assoc 69 ed) (cdr (assoc 69 ed)) 0)
                status (if (assoc 68 ed) (cdr (assoc 68 ed)) 1)
                flags (if (assoc 90 ed) (cdr (assoc 90 ed)) 0))
          ;; Status -1 sigue siendo un viewport encendido (puede estar fuera de pantalla
          ;; o superar MAXACTVP); se conserva por seguridad para no perder su contexto.
          ;; La capa del borde del viewport no se filtra: apagarla puede ocultar solo
          ;; el marco sin apagar el contenido del viewport.
          (if (and (> vpId 1) (/= status 0)
                   (= 0 (logand flags 131073))) ; descarta viewport apagado o en perspectiva
            (progn
              (setq box (AS:viewport-model-box-dwg en)
                    frozen (AS:viewport-frozen-layer-handles ed))
              (if box
                (setq regions (cons (list box frozen lay vpId) regions))
              )
            )
          )
          (setq i (1+ i))
        )
      )
    )
  )
  (reverse regions)
)

(defun AS:com-safe-array-list (value / v)
  (setq v value)
  (if (= (type v) 'VARIANT)
    (setq v (vlax-variant-value v))
  )
  (if (= (type v) 'SAFEARRAY)
    (vl-catch-all-apply 'vlax-safearray->list (list v))
    (if (listp v) v nil)
  )
)

(defun AS:com-entity-bbox-dwg (en / obj mn mx res mnL mxL)
  ;; GetBoundingBox admite lineas, textos, bloques, polilineas, xrefs, etc.
  (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list en))
        mn nil mx nil)
  (if (vl-catch-all-error-p obj)
    nil
    (setq res (vl-catch-all-apply 'vla-GetBoundingBox (list obj 'mn 'mx)))
  )
  (if (or (vl-catch-all-error-p obj) (vl-catch-all-error-p res))
    nil
    (progn
      (setq mnL (AS:com-safe-array-list mn)
            mxL (AS:com-safe-array-list mx))
      (if (and mnL mxL (>= (length mnL) 2) (>= (length mxL) 2))
        (list (car mnL) (cadr mnL) (car mxL) (cadr mxL))
        nil
      )
    )
  )
)

(defun AS:model-entity-visible-in-regions-p (layName box regions / visible region)
  (setq visible nil)
  (foreach region regions
    (if (and (not visible)
             (AS:layer-visible-in-sector-vp-p layName (nth 1 region))
             (or (null box) (AS:bbox-overlaps-inclusive-dwg box (car region))))
      (setq visible T)
    )
  )
  visible
)

(defun AS:sector-visible-model-handles-CORE(sheetLayouts / regions ss i n en ed layName flags box h out)
  ;; Conserva una entidad completa si su bbox intersecta al menos una vista
  ;; activa del sector y su capa no esta apagada/congelada en esa vista.
  (setq regions (AS:sector-viewport-regions sheetLayouts)
        *AS_DWG_LAST_VP_COUNT* (length regions)
        *AS_DWG_LAST_MODEL_COUNT* 0
        out nil
        ss (ssget "_X" '((410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              ed (entget en)
              layName (if (assoc 8 ed) (cdr (assoc 8 ed)) "0")
              flags (if (assoc 60 ed) (cdr (assoc 60 ed)) 0)
              box nil)
        (if (= flags 0)
          (if (AS:layer-global-visible-p layName)
            (progn
              (setq box (AS:com-entity-bbox-dwg en))
              ;; Si un objeto no expone bbox mediante COM, se conserva de forma
              ;; conservadora siempre que este en una capa visible en algun viewport.
              (if (AS:model-entity-visible-in-regions-p layName box regions)
                (progn
                  (if (assoc 5 ed) (setq out (cons (strcase (cdr (assoc 5 ed))) out)))
                  (setq *AS_DWG_LAST_MODEL_COUNT* (1+ *AS_DWG_LAST_MODEL_COUNT*))
                )
              )
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  (reverse out)
)

(defun AS:prune-sector-dwg-copy-CORE(doc keepHandles sheetLayouts / ms objs obj h res
                                    removed kept failures lays lo allLayouts delLayouts
                                    layName firstLayout activeObj layoutRemoved tStage)
  ;; Se opera exclusivamente sobre el documento temporal abierto desde la copia.
  (setq ms (vla-get-ModelSpace doc)
        objs nil removed 0 kept 0 failures 0
        layoutRemoved 0)
  (if (and sheetLayouts (car sheetLayouts))
    (progn
      (setq lays (vla-get-Layouts doc)
            activeObj (vl-catch-all-apply 'vla-Item (list lays (car sheetLayouts))))
      (if (vl-catch-all-error-p activeObj)
        (setq failures (1+ failures))
        (progn
          (setq res (vl-catch-all-apply 'vla-put-ActiveLayout (list doc activeObj)))
          (if (vl-catch-all-error-p res) (setq failures (1+ failures)))
        )
      )
    )
    (setq failures (1+ failures))
  )
  ;; Borrar del Modelo solo lo que no se ve en ninguno de los viewports del sector.
  (setq tStage (AS:diag-ms-now))
  (vlax-for obj ms (setq objs (cons obj objs)))
  (AS:diag-log *AS_DWG_DIAG_CODE* "RECORTE_LISTAR_ENTIDADES_MODELO" (AS:diag-ms-delta tStage (AS:diag-ms-now))
               (strcat "ENTIDADES=" (itoa (length objs))))
  (setq tStage (AS:diag-ms-now))
  (foreach obj objs
    (setq h (strcase (vla-get-Handle obj)))
    (if (member h keepHandles)
      (setq kept (1+ kept))
      (progn
        (setq res (vl-catch-all-apply 'vla-Delete (list obj)))
        (if (vl-catch-all-error-p res)
          (setq failures (1+ failures))
          (setq removed (1+ removed))
        )
      )
    )
  )
  (AS:diag-log *AS_DWG_DIAG_CODE* "RECORTE_BORRAR_ENTIDADES_NO_VISIBLES" (AS:diag-ms-delta tStage (AS:diag-ms-now))
               (strcat "CONSERVADAS=" (itoa kept) ";ELIMINADAS=" (itoa removed) ";FALLOS=" (itoa failures)))
  ;; Conservar Model y unicamente los layouts que pertenecen al sector.
  (setq tStage (AS:diag-ms-now) allLayouts nil delLayouts nil)
  (vlax-for lo lays
    (setq layName (vla-get-Name lo))
    (if (and (/= (strcase layName) "MODEL")
             (not (member (strcase layName) (mapcar 'strcase sheetLayouts))))
      (setq delLayouts (cons lo delLayouts))
    )
  )
  (foreach lo delLayouts
    (setq res (vl-catch-all-apply 'vla-Delete (list lo)))
    (if (vl-catch-all-error-p res)
      (setq failures (1+ failures))
      (setq layoutRemoved (1+ layoutRemoved))
    )
  )
  (AS:diag-log *AS_DWG_DIAG_CODE* "RECORTE_ELIMINAR_LAYOUTS_AJENOS" (AS:diag-ms-delta tStage (AS:diag-ms-now))
               (strcat "LAYOUTS_ELIMINADOS=" (itoa layoutRemoved) ";FALLOS=" (itoa failures)))
  ;; Verificacion: ningun objeto no retenido puede permanecer en ModelSpace.
  (setq tStage (AS:diag-ms-now) objs nil)
  (vlax-for obj ms (setq objs (cons obj objs)))
  (foreach obj objs
    (if (not (member (strcase (vla-get-Handle obj)) keepHandles))
      (setq failures (1+ failures))
    )
  )
  (AS:diag-log *AS_DWG_DIAG_CODE* "RECORTE_VERIFICAR_MODELO_FINAL" (AS:diag-ms-delta tStage (AS:diag-ms-now))
               (strcat "FALLOS=" (itoa failures)))
  (list (= failures 0) kept removed layoutRemoved failures)
)

(defun AS:export-sector-dwg-CORE(code sheetLayouts outDwgPath / acad docs srcDoc sourcePath outDir
                                  keepHandles stagePath copyRes tempDoc openRes activeRes pruneRes
                                  saveRes closeRes size ok calcRes markerRes markerCountRes validRes)
  ;; Copia el DWG guardado, lo abre temporalmente, recorta su Modelo y guarda la
  ;; copia final. El documento maestro permanece abierto y vuelve a estar activo.
  (vl-load-com)
  (setq ok nil tempDoc nil stagePath nil
        acad (vlax-get-acad-object)
        srcDoc (vla-get-ActiveDocument acad)
        docs (vla-get-Documents acad)
        sourcePath (strcat (getvar "DWGPREFIX") (getvar "DWGNAME"))
        outDir (AS:path-dir outDwgPath))
  (cond
    ((/= (getvar "DWGTITLED") 1)
      (princ "\n[DWG ERROR] El dibujo maestro no tiene una ruta guardada; no se puede crear una copia fiel.")
    )
    ((or (null (findfile sourcePath)) (= (strcase sourcePath) (strcase outDwgPath)))
      (princ "\n[DWG ERROR] No se pudo localizar el DWG maestro o la ruta de salida coincide con el original.")
    )
    ((null sheetLayouts)
      (princ "\n[DWG ERROR] No hay layouts del sector para conservar.")
    )
    (T
      (setq calcRes (vl-catch-all-apply 'AS:sector-visible-model-handles (list sheetLayouts)))
      (if (vl-catch-all-error-p calcRes)
        (princ (strcat "\n[DWG ERROR] No se pudieron calcular las areas visibles de los viewports: "
                       (vl-catch-all-error-message calcRes)))
        (progn
          (setq keepHandles calcRes)
          (if (= *AS_DWG_LAST_VP_COUNT* 0)
            (princ "\n[DWG ERROR] No se detectaron viewports activos en los layouts del sector; se cancela para no recortar incorrectamente.")
            (progn
              (princ (strcat "\n[DWG] Viewports visibles: " (itoa *AS_DWG_LAST_VP_COUNT*)
                             " | entidades Modelo a conservar: " (itoa *AS_DWG_LAST_MODEL_COUNT*) "."))
          ;; Guardar las modificaciones del maestro antes de copiar sus bytes.
          (setq saveRes (AS:diag-call code "GUARDAR_MAESTRO_ANTES_DE_COPIAR" 'vla-Save (list srcDoc)))
          (if (vl-catch-all-error-p saveRes)
            (princ (strcat "\n[DWG ERROR] No se pudo guardar el dibujo maestro: "
                           (vl-catch-all-error-message saveRes)))
            (progn
              (setq stagePath (vl-filename-mktemp
                                (strcat "AS_DWG_" (AS:safe-filename code) "_")
                                outDir ".dwg"))
              (if (and stagePath (findfile stagePath))
                (vl-catch-all-apply 'vl-file-delete (list stagePath)))
              (setq copyRes (if stagePath
                              (AS:diag-call code "COPIAR_DWG_MAESTRO_A_TEMPORAL" 'vl-file-copy (list sourcePath stagePath))
                              nil))
              (if (or (vl-catch-all-error-p copyRes) (not (findfile stagePath)))
                (princ "\n[DWG ERROR] No se pudo crear la copia temporal del dibujo maestro.")
                (progn
                  (setq openRes (AS:diag-call code "ABRIR_DWG_TEMPORAL_COM" 'vla-Open (list docs stagePath :vlax-false)))
                  (if (vl-catch-all-error-p openRes)
                    (princ (strcat "\n[DWG ERROR] No se pudo abrir la copia temporal: "
                                   (vl-catch-all-error-message openRes)))
                    (progn
                      (setq tempDoc openRes)
                      ;; Devuelve inmediatamente el foco al maestro: el temporal se
                      ;; manipula por COM sin convertirlo en el dibujo de trabajo.
                      (setq activeRes (vl-catch-all-apply 'vla-Activate (list srcDoc)))
                      (setq pruneRes (vl-catch-all-apply 'AS:prune-sector-dwg-copy
                                       (list tempDoc keepHandles sheetLayouts)))
                      (if (or (vl-catch-all-error-p pruneRes)
                              (not (car pruneRes)))
                        (princ (if (vl-catch-all-error-p pruneRes)
                          (strcat "\n[DWG ERROR] Fallo al recortar la copia temporal: "
                                  (vl-catch-all-error-message pruneRes))
                          (strcat "\n[DWG ERROR] La copia temporal no supero la verificacion de recorte. Fallos: "
                                  (itoa (nth 4 pruneRes)) ". No se guardo el archivo final.")))
                        (progn
                          ;; USERI1/USERI2 son variables guardadas dentro del DWG.
                          ;; La marca permite distinguir un editable sectorial v39 de
                          ;; un DWG antiguo que solo casualmente tiene el mismo nombre.
                          (setq markerRes (vl-catch-all-apply 'vla-SetVariable
                                          (list tempDoc "USERI1" 3906))
                                markerCountRes (vl-catch-all-apply 'vla-SetVariable
                                               (list tempDoc "USERI2" (length sheetLayouts))))
                          (if (or (vl-catch-all-error-p markerRes)
                                  (vl-catch-all-error-p markerCountRes))
                            (princ "\n[DWG ERROR] No se pudo escribir la marca de validacion en la copia temporal.")
                            (progn
                              (if (findfile outDwgPath)
                                (vl-catch-all-apply 'vl-file-delete (list outDwgPath)))
                              (setq saveRes (AS:diag-call code "GUARDAR_COMO_DWG_FINAL" 'vla-SaveAs (list tempDoc outDwgPath)))
                              (if (vl-catch-all-error-p saveRes)
                                (princ (strcat "\n[DWG ERROR] No se pudo guardar el DWG final: "
                                               (vl-catch-all-error-message saveRes)))
                                (progn
                                  (setq size (if (findfile outDwgPath) (vl-file-size outDwgPath) 0)
                                        validRes (vl-catch-all-apply 'AS:dwg-doc-valid-p
                                                    (list tempDoc sheetLayouts)))
                                  (if (and (> size 1000)
                                           (not (vl-catch-all-error-p validRes)) validRes)
                                    (progn
                                      (setq ok T)
                                      (princ (strcat "\n[DWG OK] " outDwgPath " | " (itoa size)
                                                     " bytes | Modelo: " (itoa (nth 2 pruneRes))
                                                     " entidades retiradas | Layouts: "
                                                     (itoa (nth 3 pruneRes)) " retirados."))
                                    )
                                    (progn
                                      (princ "\n[DWG ERROR] El archivo final no supero la validacion de marca/layouts o su tamano es insuficiente.")
                                      (if (findfile outDwgPath)
                                        (vl-catch-all-apply 'vl-file-delete (list outDwgPath)))
                                    )
                                  )
                                )
                              )
                            )
                          )
                        )
                      )
                      ;; Cierra siempre la copia temporal; nunca cierra el maestro.
                      (if tempDoc
                        (progn
                          (setq closeRes (AS:diag-call code "CERRAR_DWG_TEMPORAL" 'vla-Close (list tempDoc :vlax-false)))
                          (setq tempDoc nil)
                        )
                      )
                      (vl-catch-all-apply 'vla-Activate (list srcDoc))
                    )
                  )
                )
              )
              (if (and stagePath (findfile stagePath))
                (vl-catch-all-apply 'vl-file-delete (list stagePath)))
            )
          )
        )
      )
        )
      )
    )
  )
  ;; Limpieza defensiva si se produjo una excepcion en una de las operaciones COM.
  (if tempDoc
    (progn
      (vl-catch-all-apply 'vla-Activate (list srcDoc))
      (vl-catch-all-apply 'vla-Close (list tempDoc :vlax-false))
      (setq tempDoc nil)
    )
  )
  (vl-catch-all-apply 'vla-Activate (list srcDoc))
  (if (and stagePath (findfile stagePath))
    (vl-catch-all-apply 'vl-file-delete (list stagePath)))
  ok
)



;; =====================================================================
;; DIAGNOSTICO HIPERDETALLADO DE TIEMPOS DWG (v56)
;; Solo instrumentacion: las funciones CORE conservan su cuerpo original.
;; El registro se guarda junto al DWG maestro en CSV, una fila por etapa.
;; =====================================================================
(setq *AS_DWG_DIAG_PATH* nil *AS_DWG_DIAG_ACTIVE* nil)
(defun AS:diag-ms-now () (getvar "MILLISECS"))
(defun AS:diag-ms-delta (a b / d)
  (setq d (- b a))
  (if (< d 0) (setq d (+ d 4294967296.0)))
  d
)
(defun AS:diag-init (/ base f)
  (if (null *AS_DWG_DIAG_PATH*)
    (progn
      (setq *AS_DWG_DIAG_PATH* (strcat (getvar "DWGPREFIX") "DIAGNOSTICO_TIEMPOS_DWG.csv"))
      (if (not (findfile *AS_DWG_DIAG_PATH*))
        (progn
          (setq f (open *AS_DWG_DIAG_PATH* "w"))
          (if f (progn
            (write-line "FECHA_CAD;SECTOR;ETAPA;DURACION_MS;RESULTADO" f)
            (close f)
          ))
        )
      )
    )
  )
  *AS_DWG_DIAG_PATH*
)
(defun AS:diag-log (code stage ms result / f)
  (AS:diag-init)
  (setq f (open *AS_DWG_DIAG_PATH* "a"))
  (if f
    (progn
      (write-line
        (strcat (rtos (getvar "CDATE") 2 6) ";"
                (if code code "GENERAL") ";" stage ";"
                (rtos ms 2 0) ";" (if result result "OK")) f)
      (close f)
    )
  )
  (princ (strcat "\n[DIAG TIEMPOS] " (if code code "GENERAL") " | " stage
                 " | " (rtos (/ ms 1000.0) 2 3) " s"))
  ms
)
(defun AS:diag-call (code stage fn args / t0 t1 res ms outcome)
  (if (not *AS_DWG_DIAG_ACTIVE*)
    (apply fn args)
    (progn
      (setq t0 (AS:diag-ms-now)
            res (vl-catch-all-apply fn args)
            t1 (AS:diag-ms-now)
            ms (AS:diag-ms-delta t0 t1)
            outcome (if (vl-catch-all-error-p res)
                      (strcat "ERROR: " (vl-catch-all-error-message res))
                      "OK"))
      (AS:diag-log code stage ms outcome)
      res
    )
  )
)
(defun AS:diag-call-raise (code stage fn args / res msg)
  (setq res (AS:diag-call code stage fn args))
  (if (vl-catch-all-error-p res)
    (progn
      (setq msg (vl-catch-all-error-message res))
      ;; AutoLISP no usa una funcion generica (error ...). Imprime el detalle
      ;; capturado y usa QUIT para activar el *error* del comando llamador,
      ;; que restaura las variables de AutoCAD y deja el dibujo recuperable.
      (princ (strcat "\n[ERROR CONTROLADO] " stage " | " msg))
      (quit)
    )
  )
  res
)

;; Wrappers cronometrados: no cambian argumentos, retorno ni logica de las rutinas.
(defun AS:dwg-doc-valid-p (doc sheetLayouts)
  (AS:diag-call-raise (if *AS_DWG_DIAG_CODE* *AS_DWG_DIAG_CODE* "GENERAL")
                "VALIDACION_INTERNA_LAYOUTS" 'AS:dwg-doc-valid-p-CORE (list doc sheetLayouts))
)
(defun AS:dwg-valid-file-p (path sheetLayouts)
  (AS:diag-call-raise (if *AS_DWG_DIAG_CODE* *AS_DWG_DIAG_CODE* "GENERAL")
                "COMPROBAR_DWG_EXISTENTE_ABRIR_VALIDAR_CERRAR" 'AS:dwg-valid-file-p-CORE (list path sheetLayouts))
)
(defun AS:sector-visible-model-handles (sheetLayouts)
  (AS:diag-call-raise (if *AS_DWG_DIAG_CODE* *AS_DWG_DIAG_CODE* "GENERAL")
                "ANALIZAR_VIEWPORTS_Y_ENTIDADES_VISIBLES" 'AS:sector-visible-model-handles-CORE (list sheetLayouts))
)
(defun AS:prune-sector-dwg-copy (doc keepHandles sheetLayouts)
  (AS:diag-call-raise (if *AS_DWG_DIAG_CODE* *AS_DWG_DIAG_CODE* "GENERAL")
                "RECORTE_MODELO_Y_ELIMINACION_LAYOUTS_AJENOS" 'AS:prune-sector-dwg-copy-CORE (list doc keepHandles sheetLayouts))
)
(defun AS:export-sector-dwg (code sheetLayouts outDwgPath)
  (setq *AS_DWG_DIAG_CODE* code)
  (AS:diag-call code "EXPORTACION_DWG_TOTAL_COPIA_ABRIR_RECORTAR_GUARDAR" 'AS:export-sector-dwg-CORE
                (list code sheetLayouts outDwgPath))
)
(defun AS:apply-sector-to-layout (layName rec labelIdx polys polyLay hatchLay vertLay rectLay clearBefore)
  (AS:diag-call-raise layName "GENERAR_GEOMETRIA_LAYOUT_SECTOR" 'AS:apply-sector-to-layout-CORE
                (list layName rec labelIdx polys polyLay hatchLay vertLay rectLay clearBefore))
)
(defun AS:generate-custom-fullpp (code sc polyLay hatchLay vertLay rBox rectLay)
  (AS:diag-call-raise code "FULLPP_PROPIO_TABLA_VERTICES_DISTANCIAS" 'AS:generate-custom-fullpp-CORE
                (list code sc polyLay hatchLay vertLay rBox rectLay))
)
(defun AS:configure-split-layouts (code rec pBox polyLay hatchLay vertLay scaleDenom)
  (AS:diag-call-raise code "CONFIGURAR_LAMINAS_VIEWPORTS_Y_CONTENIDOS" 'AS:configure-split-layouts-CORE
                (list code rec pBox polyLay hatchLay vertLay scaleDenom))
)

(defun c:DIAG_DWG_TIEMPOS (/ p)
  (setq p (AS:diag-init))
  (princ (strcat "\nRegistro de tiempos DWG: " p
                 "\nEl archivo se crea/actualiza automaticamente al ejecutar AUTO_TODO con exportacion DWG."))
  (princ)
)

(defun c:AUTO_TODO (/ *error* oldErr oldCmd oldOsm oldBg oldCtab
                      csvPath rows total iIni iFin i rec code
                      polyLay hatchLay vertLay rectLay labelIdx polys res
                      sc pBox rBox lastEnt ssNew polyEnt rectEnt
                      doPdf doDwg outPick outDir pdfPath dwgPath fRep repPath
                      okCnt skipCnt failCnt estado failList pdfOk dflt item delLay nProc nFail stop failStart vlxPath retry probs act pr ppOk
                      cleanRes cleanEnts cleanLayers cleanRemain hatchCnt
                      sheetLayouts sheet pdfAllOK dwgOk exportOK vps vpMain edMain vpW vpH panelW panelH reqW reqH overlayBox
                      pdfCreated pdfKept pdfMissing dwgKept dwgCreated fileOk dwgTry giantPlanRes)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE")
        oldBg  (getvar "BACKGROUNDPLOT")
        oldCtab (getvar "CTAB")
        fRep nil
        i 0
        cleanRes nil cleanEnts 0 cleanLayers 0 cleanRemain 0)

  (defun *error* (msg)
    (if fRep (close fRep))
    (if *AS_ISOLADO* (AS:restore-sectors))
    (setq *AS_BATCH_ACTIVO* nil *AS_DWG_DIAG_ACTIVE* nil
          *AS_GIANT_MODEL_ONCE* nil *AS_GIANT_PLAN_FAILED* nil
          *AS_GIANT_PAGE_RECORDS* nil *AS_GIANT_PANEL_OWNERS* nil
          *AS_GIANT_POLY_COUNT* 0)
    (setvar "BACKGROUNDPLOT" oldBg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (if (AS:layout-exists-p oldCtab)
      (setvar "CTAB" oldCtab)
      (setvar "CTAB" "Model")
    )
    (setq *error* oldErr)
    (if (> i 0)
      (princ (strcat "\n[AUTO_TODO] Interrumpido en la fila " (itoa i)
                     ". Vuelve a ejecutar AUTO_TODO: te propondra continuar desde esa fila."))
    )
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en AUTO_TODO: " msg))
    )
    (princ)
  )

  (if (not (AS:layout-exists-p *LAYOUT_BASE*))
    (princ (strcat "\nERROR: No existe el layout plantilla '" *LAYOUT_BASE* "' en este dibujo."))
    (progn
      (setq csvPath (AS:get-csv-path))
      (if (null csvPath)
        (princ "\nCancelado: no se selecciono el CSV.")
        (progn
          (setq rows (AS:read-csv csvPath)
                total (length rows))
          (princ (strcat "\nCSV cargado: " (itoa total) " sectores."))
          (princ "\nFULLPP PROPIO activo: no se cargara ni abrira FULLPP externo.")
          (setq dflt (if (and *AS_BATCH_NEXT* (<= *AS_BATCH_NEXT* total)) *AS_BATCH_NEXT* 1))
          (setq iIni (getint (strcat "\nFila inicial [1-" (itoa total) "] <" (itoa dflt) ">: ")))
          (if (null iIni) (setq iIni dflt))
          (setq iFin (getint (strcat "\nFila final [" (itoa iIni) "-" (itoa total) "] <" (itoa total) ">: ")))
          (if (null iFin) (setq iFin total))
          (setq iIni (max 1 (min iIni total))
                iFin (max iIni (min iFin total)))

          ;; Los dos formatos se gestionan de forma independiente.
          (setq doPdf (AS:get-sino "\nExportar el PDF de cada sector al terminarlo? [Si/No] <Si>: " "Si"))
          (setq doDwg (AS:get-sino "\nExportar tambien un DWG editable por sector (Modelo + layouts)? [Si/No] <Si>: " "Si"))
          (setq outDir nil outPick nil)
          (if (= doPdf "Si")
            (progn
              (setq outPick (getfiled "Elige la CARPETA donde guardar los PDFs y DWG (pulsa Guardar)"
                                      (strcat (getvar "DWGPREFIX") "GUARDAR_AQUI.pdf") "pdf" 1))
              (if outPick
                (setq outDir (AS:path-dir outPick))
                (setq doPdf "No")
              )
            )
          )
          (if (and (= doDwg "Si") (null outDir))
            (progn
              (setq outPick (getfiled "Elige la CARPETA donde guardar los DWG editables (pulsa Guardar)"
                                      (strcat (getvar "DWGPREFIX") "GUARDAR_AQUI.dwg") "dwg" 1))
              (if outPick
                (setq outDir (AS:path-dir outPick))
                (setq doDwg "No")
              )
            )
          )

          (if (or (= doPdf "Si") (= doDwg "Si"))
            (princ "\nLos archivos validos que ya existan se conservaran; solo se exportaran los que falten o esten vacios.")
          )

          ;; Nunca limpiar hasta confirmar todos los formatos solicitados.
          (setq delLay nil)
          (if (or (= doPdf "Si") (= doDwg "Si"))
            (setq delLay
              (= (AS:get-sino
                   "\nDespues de verificar TODOS los PDF de las laminas y el DWG del sector (si se solicitan), borrar layouts y objetos generados del sector? [Si/No] <No>: "
                   "No")
                 "Si")
            )
          )

          (setvar "CMDECHO" 0)
          (setvar "OSMODE" 0)
          (setvar "BACKGROUNDPLOT" 0)
          (setvar "FILLMODE" 1)
          (setq *AS_BATCH_ACTIVO* T)
          (setq nProc 0)
          (princ "\nIndexando etiquetas y poligonos del Modelo...")
          (setq labelIdx (AS:index-labels)
                polys (AS:index-polys))
          (princ (strcat "\nIndexados: " (itoa (length labelIdx)) " codigos y "
                         (itoa (length polys)) " poligonos."))

          (if (= doDwg "Si")
            (progn
              (AS:diag-init)
              (setq *AS_DWG_DIAG_ACTIVE* T)
              (princ (strcat "\n[DIAG DWG] Registro detallado: " *AS_DWG_DIAG_PATH*))
            )
          )
          (setq repPath (strcat (getvar "DWGPREFIX") "REPORTE_AUTO_TODO_"
                                (itoa iIni) "_" (itoa iFin) ".txt")
                fRep (open repPath "w")
                okCnt 0 skipCnt 0 failCnt 0 failList nil)
          (if fRep (write-line "FILA | CODIGO | ESCALA | PDF | DWG | ESTADO" fRep))

          (setq i iIni nFail 0 stop nil failStart nil)
          (while (and (<= i iFin) (not stop))
            (setq *AS_DWG_DIAG_SECTOR_START* (AS:diag-ms-now))
            (setq rec (nth (1- i) rows)
                  code (cdr (assoc "CODIGO" rec))
                  polyLay  (strcat "AUTO_SEC_" code "_POLY")
                  hatchLay (strcat "AUTO_SEC_" code "_HATCH")
                  vertLay  (strcat "AUTO_SEC_" code "_VERT")
                  rectLay  (strcat "AUTO_SEC_" code "_CUADRO")
                  estado "" sc nil
                  *AS_GIANT_MODEL_ONCE* nil
                  *AS_GIANT_PLAN_FAILED* nil
                  *AS_GIANT_PAGE_RECORDS* nil
                  *AS_GIANT_PANEL_OWNERS* nil
                  *AS_GIANT_POLY_COUNT* 0
                  sheetLayouts nil
                  pdfAllOK (if (= doPdf "Si") nil T)
                  dwgOk (if (= doDwg "Si") nil T)
                  pdfCreated 0 pdfKept 0 pdfMissing 0 dwgKept 0 dwgCreated 0)
            (setq *AS_BATCH_NEXT* i
                  *AS_DWG_DIAG_CODE* code)
            (princ (strcat "\n[" (itoa i) "/" (itoa iFin) "] " code " ..."))
            (cond
              ((or (null code) (= code ""))
                (setq estado "CODIGO_VACIO")
              )
              ((null (cdr (assoc code labelIdx)))
                (setq estado "NO_ENCONTRADO_EN_DWG")
              )
              (T
                ;; 1. Preparar capas propias y layout + poligono verde + cuadro guia.
                (setq *AS_LAST_VERT_LAYER* (strcat "AUTO_SEC_" code "_ANOT_VERT")
                      *AS_LAST_DIST_LAYER* (strcat "AUTO_SEC_" code "_ANOT_DIST")
                      *AS_LAST_TABLE_LAYER* (strcat "AUTO_SEC_" code "_ANOT_TABLA")
                      *AS_LAST_GRID_LAYER* (strcat "AUTO_SEC_" code "_GRILLA")
                      *AS_LAST_VIV_BORDER_LAYER* (strcat "AUTO_SEC_" code "_VIV_BORDE")
                      *AS_LAST_VIV_HATCH_LAYER* (strcat "AUTO_SEC_" code "_VIV_HATCH")
                      *AS_LAST_COLIND_LAYER* (strcat "AUTO_SEC_" code "_COLIND")
                      *AS_LAST_AFECT3D_LAYER* (strcat "AUTO_SEC_" code "_AFECT2_3D"))
                (AS:ensure-layer-ex *AS_LAST_VERT_LAYER* 7 nil 1)
                (AS:ensure-layer-ex *AS_LAST_DIST_LAYER* 7 nil 1)
                (AS:ensure-layer-ex *AS_LAST_TABLE_LAYER* 7 nil 1)
                (AS:ensure-layer-ex *AS_LAST_GRID_LAYER* 8 nil 1)
                (if (not (AS:layout-exists-p code))
                  (command "_.LAYOUT" "_C" *LAYOUT_BASE* code)
                )
                (setq res (AS:apply-sector-to-layout code rec labelIdx polys
                                                     polyLay hatchLay vertLay rectLay T))
                (setq hatchCnt (AS:count-hatches-on-layer hatchLay))
                (if (or (null res) (<= (nth 0 res) 0.0)
                        (and *MOSTRAR_HATCH* (= hatchCnt 0)))
                  (progn
                    (setq estado (if (and res *MOSTRAR_HATCH* (= hatchCnt 0))
                                   "ERROR_HATCH_NO_GENERADO" "ERROR_LAYOUT"))
                    (if (and res *MOSTRAR_HATCH* (= hatchCnt 0))
                      (princ (strcat "\n[ERROR HATCH] No se creo HATCH SOLID en la capa " hatchLay
                                     ". Este sector no se exportara sin sombreado gris."))
                    )
                  )
                  (progn
                    (if (> hatchCnt 0)
                      (princ (strcat "\n[HATCH OK] " (itoa hatchCnt) " relleno(s) gris(es) en " hatchLay "."))
                    )
                    (setq sc   (nth 0 res)
                          pBox *AS_LAST_POLYBOX*
                          rBox *AS_LAST_RECTBOX*
                          polyEnt (AS:first-ent-on-layer polyLay)
                          rectEnt (AS:first-ent-on-layer rectLay))
                    ;; Copiar solo POLYLINE 3D de AFECTACIONES2 a una capa sin HATCH.
                    (AS:draw-afect2-3d-copies code pBox)
                    ;; Detectar/preparar el plan multipanel antes de FULLPP.
                    ;; Si el sector es gigante, limpia salidas antiguas y asigna cada
                    ;; vertice/lado a una unica lamina antes de crear el primer texto.
                    (setq giantPlanRes
                      (vl-catch-all-apply 'AS:prepare-giant-panel-plan (list code polyLay)))
                    (if (vl-catch-all-error-p giantPlanRes)
                      (progn
                        (setq *AS_GIANT_PLAN_FAILED* T)
                        (princ (strcat "\n[ERROR PLAN MODELO UNICO] "
                                       (vl-catch-all-error-message giantPlanRes) ".")))
                    )
                    (if *AS_GIANT_MODEL_ONCE*
                      (progn
                        (AS:clear-giant-panel-annotation-output code)
                        (princ "\n[MODO GIGANTE] Rotulos dimensionados una sola vez para 1:1000; layouts solo encuadraran y aislaran capas.")))
                    ;; 2. FULLPP PROPIO: sin dialogos, numeros simples, distancias y cuadro UTM.
                    (AS:zoom-poly-rect pBox rBox)
                    (setvar "CTAB" code)
                    (command "_.PSPACE")
                    (setq ppOk
                      (if *AS_GIANT_PLAN_FAILED*
                        nil
                        (AS:generate-custom-fullpp code sc polyLay hatchLay vertLay rBox rectLay)))
                    (if *AS_GIANT_PLAN_FAILED* (setq ppOk nil))
                    (if ppOk
                      (progn
                        ;; Detectar Viviendas dentro de la extension de las laminas.
                        (setq sheetLayouts (AS:configure-split-layouts code rec pBox polyLay hatchLay vertLay sc))
                        (if sheetLayouts
                          (progn
                            (setq vps (AS:find-vps code)
                                  vpMain (nth 0 vps)
                                  edMain (if vpMain (entget vpMain) nil)
                                  vpW (if edMain (cdr (assoc 40 edMain)) 0.0)
                                  vpH (if edMain (cdr (assoc 41 edMain)) 0.0)
                                  panelW (if (> vpW 0.0) (* vpW (/ sc 1000.0)) 0.0)
                                  panelH (if (> vpH 0.0) (* vpH (/ sc 1000.0)) 0.0)
                                  reqW (if (> panelW 0.0) (* panelW (max 1.0 (AS:ceil-positive (/ (* (- (nth 2 pBox) (nth 0 pBox)) *MARGEN_ENCUADRE*) panelW)))) 0.0)
                                  reqH (if (> panelH 0.0) (* panelH (max 1.0 (AS:ceil-positive (/ (* (- (nth 3 pBox) (nth 1 pBox)) *MARGEN_ENCUADRE*) panelH)))) 0.0))
                            (if (and (> reqW 0.0) (> reqH 0.0))
                              (progn
                                (setq overlayBox
                                  (list (- (* 0.5 (+ (nth 0 pBox) (nth 2 pBox))) (* 0.5 reqW))
                                        (- (* 0.5 (+ (nth 1 pBox) (nth 3 pBox))) (* 0.5 reqH))
                                        (+ (* 0.5 (+ (nth 0 pBox) (nth 2 pBox))) (* 0.5 reqW))
                                        (+ (* 0.5 (+ (nth 1 pBox) (nth 3 pBox))) (* 0.5 reqH))))
                                (AS:draw-colindantes code overlayBox)
                                (AS:draw-vivienda-overlays code overlayBox)
                              )
                            )
                            ;; v78: en modo gigante, no volver a ejecutar el orden global
                            ;; del Modelo ni REGENALL por cada layout. La visibilidad de
                            ;; anotaciones principales ya fue aplicada/verificada al cerrar
                            ;; CONFIGURAR_LAMINAS; aqui solo se actualiza el localizador y
                            ;; las mascaras de Papel de cada lamina.
                            (foreach sheet sheetLayouts
                              (if (not (AS:is-table-sheet sheet))
                                (if (AS:v90-detail-layout-p sheet)
                                  ;; No reactivar VTX_XX/DST_XX normales en Dxx:
                                  ;; la hoja conserva sus capas de detalle aisladas.
                                  (AS:finalize-giant-sheet-light sheet)
                                  (if *AS_GIANT_MODEL_ONCE*
                                    (AS:finalize-giant-sheet-light sheet)
                                    (progn
                                      (AS:finalize-sheet-viewports sheet polyLay hatchLay vertLay)
                                      (AS:force-sheet-annotation-order code sheet polyLay hatchLay)
                                    )
                                  )
                                )
                              )
                            )
                            (if *AS_GIANT_MODEL_ONCE*
                              (progn
                                (AS:force-giant-model-order-once code polyLay hatchLay pBox (length *AS_GIANT_PAGE_RECORDS*))
                                (command "_.REGEN")
                                (princ "\n[OPTIMIZACION V81] Orden global aplicado una sola vez; regeneracion local y finalizacion ligera por viewport completadas.")
                              )
                            )
                          )
                        )
                      )
                    )
                    (if *AS_ISOLADO* (AS:restore-sectors))
                    (if (not ppOk)
                      (progn
                        (setq estado (if *AS_GIANT_PLAN_FAILED*
                                       "ERROR_PLAN_MODELO_UNICO"
                                       "FULLPP_PROPIO_SIN_RESULTADO"))
                        (if (= nFail 0) (setq failStart i))
                        (setq nFail (1+ nFail))
                        (if (and *AUTO_PARAR_SI_FALLA* (>= nFail 2)) (setq stop T))
                      )
                      (progn
                        (setq nFail 0)
                        ;; 3. La configuracion de laminas ya se intento inmediatamente
                        ;; despues de FULLPP. No volver a ejecutarla si devolvio NIL:
                        ;; la segunda pasada repetia 14 paneles y las tablas sin corregir
                        ;; el motivo del fallo, duplicando el tiempo y la geometria.
                        (if (null sheetLayouts)
                          (setq estado "ERROR_CONFIGURANDO_LAMINAS")
                          (progn
                            ;; PDF: se comprueba cada lamina individualmente. Los PDF validos
                            ;; se conservan y solo se crean los que faltan o estan vacios.
                            (if (= doPdf "Si")
                              (progn
                                (setq pdfAllOK T)
                                (foreach sheet sheetLayouts
                                  (setq pdfPath (AS:pdf-name outDir sheet))
                                  (if (AS:pdf-valid-file-p pdfPath)
                                    (progn
                                      (setq pdfKept (1+ pdfKept))
                                      (princ (strcat "\n[PDF EXISTENTE] Se conserva: " pdfPath))
                                    )
                                    (progn
                                      (setq pdfMissing (1+ pdfMissing))
                                      (if (AS:plot-layout-pdf sheet pdfPath)
                                        (setq pdfCreated (1+ pdfCreated))
                                        (setq pdfAllOK nil)
                                      )
                                    )
                                  )
                                )
                              )
                            )
                            ;; DWG: un archivo por sector con los layouts de todas las laminas.
                            (if (= doDwg "Si")
                              (progn
                                (setq dwgOk nil
                                      dwgPath (strcat outDir (AS:safe-filename code) ".dwg"))
                                (if (AS:dwg-valid-file-p dwgPath sheetLayouts)
                                  (progn
                                    (setq dwgKept 1 dwgOk T)
                                    (princ (strcat "\n[DWG EXISTENTE] Se conserva: " dwgPath))
                                  )
                                  (progn
                                    (if (findfile dwgPath)
                                      (vl-catch-all-apply 'vl-file-delete (list dwgPath)))
                                    (if (findfile dwgPath)
                                      (setq dwgOk nil)
                                      (progn
                                        (setq dwgTry (vl-catch-all-apply 'AS:export-sector-dwg
                                                       (list code sheetLayouts dwgPath)))
                                        (if (vl-catch-all-error-p dwgTry)
                                          (progn
                                            (setq dwgOk nil)
                                            (princ (strcat "\n[DWG ERROR] Error controlado del exportador: "
                                                           (vl-catch-all-error-message dwgTry)))
                                          )
                                          (setq dwgOk dwgTry)
                                        )
                                        (if dwgOk (setq dwgCreated 1))
                                      )
                                    )
                                  )
                                )
                              )
                            )
                            ;; Estado de exportacion conjunta, sin confundir los formatos.
                            (setq exportOK (and (or (/= doPdf "Si") pdfAllOK)
                                                (or (/= doDwg "Si") dwgOk)))
                            (cond
                              ((not exportOK)
                                (setq estado
                                  (cond
                                    ((and (= doPdf "Si") (not pdfAllOK) (= doDwg "Si") (not dwgOk)) "ERROR_PDF_Y_DWG")
                                    ((and (= doPdf "Si") (not pdfAllOK)) "ERROR_PDF")
                                    ((and (= doDwg "Si") (not dwgOk)) "ERROR_DWG")
                                    (T "ERROR_EXPORTACION")))
                              )
                              ((and (= doPdf "Si") (= doDwg "Si"))
                                (setq estado (if (> (length sheetLayouts) 1)
                                               "OK_PDF_DWG_MULTILAMINA" "OK_PDF_DWG"))
                              )
                              ((= doPdf "Si")
                                (setq estado (if (> (length sheetLayouts) 1)
                                               "OK_PDF_MULTILAMINA" "OK_PDF"))
                              )
                              ((= doDwg "Si") (setq estado "OK_DWG"))
                              (T (setq estado (if (> (length sheetLayouts) 1) "OK_MULTILAMINA" "OK")))
                            )
                            ;; Limpieza solo si todos los formatos que se pidieron
                            ;; quedaron verificados (los archivos preexistentes tambien cuentan).
                            (if (and delLay exportOK)
                              (progn
                                (setvar "CTAB" "Model")
                                (foreach sheet sheetLayouts
                                  (if (AS:layout-exists-p sheet)
                                    (command "_.LAYOUT" "_D" sheet)
                                  )
                                )
                                (if (not (AS:layout-exists-p code))
                                  (progn
                                    (setq cleanRes (AS:cleanup-generated-sector-code code)
                                          cleanEnts (car cleanRes)
                                          cleanLayers (cadr cleanRes)
                                          cleanRemain (caddr cleanRes)
                                          estado (if (= cleanRemain 0)
                                                   (strcat estado "_LIMPIO")
                                                   (strcat estado "_LIMPIEZA_PARCIAL")))
                                    (princ (strcat "\n[LIMPIEZA] " code ": "
                                                   (itoa cleanEnts) " entidades eliminadas; "
                                                   (itoa cleanLayers) " capas vacias eliminadas; "
                                                   (itoa cleanRemain) " objetos generados restantes."))
                                  )
                                  (setq estado (strcat estado "_LAYOUT_NO_BORRADO"))
                                )
                              )
                            )
                          )
                        )
                      )
                    )
                  )
                )
              )
            )
            ;; Tiempo total de la fila: preparacion, layouts, exportaciones y limpieza.
            (if (= doDwg "Si")
              (AS:diag-log code "SECTOR_TOTAL_AUTO_TODO"
                           (AS:diag-ms-delta *AS_DWG_DIAG_SECTOR_START* (AS:diag-ms-now)) estado)
            )
            ;; Contadores y reporte.
            (cond
              ((wcmatch estado "OK*")        (setq okCnt (1+ okCnt)))
              ((wcmatch estado "OMITIDO*")   (setq skipCnt (1+ skipCnt)))
              (T (setq failCnt (1+ failCnt)
                       failList (cons (strcat code " (" estado ")") failList)))
            )
            (princ (strcat " " estado (if sc (strcat " 1/" (AS:fmt-scale sc)) "")))
            ;; Guardado periodico del maestro.
            (if (wcmatch estado "OK*")
              (progn
                (setq nProc (1+ nProc))
                (if (and *AUTO_GUARDAR_CADA* (> *AUTO_GUARDAR_CADA* 0)
                         (= (rem nProc *AUTO_GUARDAR_CADA*) 0)
                         (= (getvar "DWGTITLED") 1))
                  (command "_.QSAVE")
                )
              )
            )
            (if fRep
              (write-line (strcat (itoa i) " | " code " | "
                                  (if sc (strcat "1/" (AS:fmt-scale sc)) "-") " | "
                                  (if (/= doPdf "Si") "NO_SOLICITADO"
                                    (if pdfAllOK (strcat "OK_" (itoa (+ pdfKept pdfCreated)) "_" (itoa (length sheetLayouts))) "ERROR")) " | "
                                  (if (/= doDwg "Si") "NO_SOLICITADO"
                                    (if dwgOk (if (= dwgKept 1) "EXISTENTE" "OK") "ERROR")) " | " estado) fRep)
            )
            (setq *AS_GIANT_MODEL_ONCE* nil
                  *AS_GIANT_PLAN_FAILED* nil
                  *AS_GIANT_PAGE_RECORDS* nil
                  *AS_GIANT_PANEL_OWNERS* nil
                  *AS_GIANT_POLY_COUNT* 0)
            (setq i (1+ i))
          )

          (if fRep (progn (close fRep) (setq fRep nil)))
          (setq *AS_BATCH_ACTIVO* nil *AS_DWG_DIAG_ACTIVE* nil)
          (setq *AS_BATCH_NEXT* (if (> iFin total) 1 (1+ iFin)))
          (if (and stop failStart) (setq *AS_BATCH_NEXT* failStart))
          (if (> *AS_BATCH_NEXT* total) (setq *AS_BATCH_NEXT* nil))
          (setq i 0)
          (if (AS:layout-exists-p oldCtab)
            (setvar "CTAB" oldCtab)
            (setvar "CTAB" "Model")
          )
          (if stop
            (princ "\n\n[DETENIDO] FULLPP no genero resultado en 2 sectores seguidos. Revisa el mensaje de arriba, corrige y vuelve a ejecutar AUTO_TODO (continuara desde esa fila).")
          )
          (princ (strcat "\n\nAUTO_TODO TERMINADO | OK: " (itoa okCnt)
                         " | Omitidos: " (itoa skipCnt)
                         " | Con problemas: " (itoa failCnt)))
          (princ "\nFILLMODE=1: rellenos SOLID activados para mostrar y trazar el hatch gris.")
          (if delLay (princ "\nLimpieza activada: solo se ejecuta despues de verificar todos los formatos solicitados (PDF y/o DWG)."))
          (if failList
            (progn
              (princ "\nSectores a revisar:")
              (foreach item (reverse failList) (princ (strcat "\n  - " item)))
            )
          )
          (if outDir (princ (strcat "\nArchivos exportados en: " outDir)))
          (princ (strcat "\nReporte: " repPath))
        )
      )
    )
  )
  (setvar "BACKGROUNDPLOT" oldBg)
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)

;; Limpia objetos generados de un unico sector por codigo. No borra la fuente GIS.
(defun c:LIMPIAR_SECTOR_GENERADO (/ code res ok)
  (setq code (AS:trim (getstring T "\nCodigo exacto del sector a limpiar: ")))
  (if (/= code "")
    (progn
      (setq ok (AS:get-sino
                 (strcat "\nEliminar solo objetos generados AUTO_SEC_ de " code "? [Si/No] <No>: ")
                 "No"))
      (if (= ok "Si")
        (progn
          (setq res (AS:cleanup-generated-sector-code code))
          (princ (strcat "\n[LIMPIEZA] " code ": " (itoa (car res))
                         " entidades y " (itoa (cadr res)) " capas eliminadas."))
        )
        (princ "\n[LIMPIEZA] Cancelada; no se borro nada.")
      )
    )
  )
  (princ)
)

;; =====================================================================
;; COMANDO 7: LIMPIAR_AUTO_SECTORES
;; =====================================================================

(defun c:LIMPIAR_AUTO_SECTORES (/ ss i n cnt tab layName)
  (setq cnt 0)
  (foreach layName (list *CAPA_POLY2D* *CAPA_HATCH* *CAPA_VERTICES* *CAPA_CUADRO_GUIA*)
    (setq ss (ssget "_X" (list (cons 8 layName) '(410 . "Model"))))
    (if ss
      (progn
        (setq i 0 n (sslength ss))
        (while (< i n)
          (entdel (ssname ss i))
          (setq i (1+ i) cnt (1+ cnt))
        )
      )
    )
  )
  (setq ss (ssget "_X" '((8 . "AUTO_SEC_*") (410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (entdel (ssname ss i))
        (setq i (1+ i) cnt (1+ cnt))
      )
    )
  )
  ;; Las tablas v11 viven en Espacio Papel, una por layout. Limpiarlas tambien.
  (foreach tab (layoutlist)
    (setq ss (ssget "_X"
              (list (cons 8 (strcat "AUTO_SEC_" tab "_ANOT_TABLA"))
                    (cons 410 tab))))
    (if ss
      (progn
        (setq i 0 n (sslength ss))
        (while (< i n)
          (entdel (ssname ss i))
          (setq i (1+ i) cnt (1+ cnt))
        )
      )
    )
  )
  (princ (strcat "\n[OK] Eliminadas " (itoa cnt)
                 " entidades generadas por AUTO_SECTORES en Modelo y Espacio Papel."))
  (princ)
)

(princ "\n====================================================================")


;; =====================================================================
;; v52 - ANOTACIONES ADAPTATIVAS PARA IMPRESION A3
;; - Reserva el espacio de las progresivas del eje antes de ubicar vertices/cotas.
;; - Busca posiciones cercanas libres alrededor del elemento; no crea leaders.
;; - Si la densidad lo exige, reduce el texto localmente y de forma limitada.
;; - Registra las cajas reales de vertices y distancias para evitar solapes mutuos.
;; =====================================================================

(defun AS:pp-box-clear (box boxes pad / hit b)
  (setq hit nil)
  (foreach b boxes
    (if (AS:pp-box-hit box b pad) (setq hit T))
  )
  (not hit)
)

(defun AS:pp-overlap-count (box boxes pad / cnt b)
  (setq cnt 0)
  (foreach b boxes
    (if (AS:pp-box-hit box b pad) (setq cnt (1+ cnt)))
  )
  cnt
)

(defun AS:pp-road-label-boxes (pts tileRect / ss i n en ed pt h str rot w cx cy box out
                                  x1 y1 x2 y2 pad)
  ;; Cajas de progresivas del eje; con tileRect evita cargar etiquetas de
  ;; toda la interseccion cuando solo se procesa una celda cartografica.
  (setq out nil x1 1e99 y1 1e99 x2 -1e99 y2 -1e99)
  (if tileRect
    (setq x1 (nth 0 tileRect) y1 (nth 1 tileRect)
          x2 (nth 2 tileRect) y2 (nth 3 tileRect))
    (foreach pt pts
      (setq x1 (min x1 (car pt)) y1 (min y1 (cadr pt))
            x2 (max x2 (car pt)) y2 (max y2 (cadr pt)))))
  (setq pad (max 12.0 (* 0.035 (max (- x2 x1) (- y2 y1))))
        ss (ssget "_X" (list '(0 . "MTEXT") '(8 . "C-ROAD-STAN-MAJR") '(410 . "Model"))))
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en)
              pt (cdr (assoc 10 ed))
              h (if (assoc 40 ed) (cdr (assoc 40 ed)) 1.0)
              str (AS:text-full ed)
              rot (if (assoc 50 ed) (cdr (assoc 50 ed)) 0.0)
              w (if (and (assoc 41 ed) (> (cdr (assoc 41 ed)) 0.0))
                  (cdr (assoc 41 ed))
                  (* h (max 2.0 (* 0.68 (strlen str))))))
        (if (and pt
                 (>= (car pt) (- x1 pad)) (<= (car pt) (+ x2 pad))
                 (>= (cadr pt) (- y1 pad)) (<= (cadr pt) (+ y2 pad)))
          (progn
            (setq cx (+ (car pt) (* 0.5 w (cos rot))
                        (* 0.5 h (sin rot)))
                  cy (+ (cadr pt) (* 0.5 w (sin rot))
                        (* -0.5 h (cos rot)))
                  box (AS:pp-text-box (list cx cy) (* 1.18 h) str rot))
            (setq out (cons box out)))
        )
        (setq i (1+ i))
      )
    )
  )
  out
)

(defun AS:pp-place-label (pt outAng str h lay haloLay pts /
                           dirs radii scales scaleTry ang rad q box chosen
                           best bestScore score pad hh)
  ;; Etiqueta horizontal proxima al vertice. Se prueban posiciones alrededor
  ;; de la esquina y tres tamanos, sin lineas guia ni llamadas externas.
  (setq dirs (list outAng (+ outAng 0.523599) (- outAng 0.523599)
                    (+ outAng 1.047198) (- outAng 1.047198)
                    (+ outAng 1.570796) (- outAng 1.570796)
                    (+ outAng 2.094395) (- outAng 2.094395)
                    (+ outAng 2.617994) (- outAng 2.617994)
                    (+ outAng 3.141593))
        radii (list 1.55 2.05 2.70 3.50 4.50 5.70 7.00)
        scales '(1.0 0.92 0.85)
        chosen nil best nil bestScore 1e99)
  (foreach scaleTry scales
    (setq hh (* h scaleTry) pad (* 0.10 hh))
    (foreach rad radii
      (foreach ang dirs
        (setq q (list (+ (car pt) (* rad hh (cos ang)))
                      (+ (cadr pt) (* rad hh (sin ang))))
              box (AS:pp-text-box q hh str 0.0))
        (if (not (AS:pt-in-poly (car q) (cadr q) pts))
          (progn
            (setq score (AS:pp-overlap-count box *AS_ANN_BOXES* pad))
            (if (< score bestScore)
              (setq bestScore score best (list q box hh)))
            (if (and (= score 0) (null chosen))
              (setq chosen (list q box hh)))
          )
        )
      )
    )
  )
  (if (null chosen) (setq chosen best))
  (if chosen
    (progn
      (AS:pp-make-white-halo-text str (car chosen) (caddr chosen) 0.0 haloLay)
      (AS:pp-make-bold-text str (car chosen) (caddr chosen) 0.0 lay 7 1)
      (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
    )
  )
)

(defun AS:pp-distance-v87 (a b dist sc lay pts annH /
                        dx dy len ux uy nx ny ang h str mid width dirs offs shifts
                        dir off shift q box chosen best bestScore score pad hh scales)
  ;; Cota paralela al lado, con busqueda local en ambos lados y desplazamiento
  ;; tangencial moderado. El texto nunca se conecta con leaders.
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a))
        len (max 1e-9 (sqrt (+ (* dx dx) (* dy dy))))
        ux (/ dx len) uy (/ dy len)
        nx (- uy) ny ux
        ang (atan dy dx))
  (cond ((> ang (/ pi 2.0)) (setq ang (- ang pi)))
        ((<= ang (- (/ pi 2.0))) (setq ang (+ ang pi))))
  (setq h annH str (rtos dist 2 2)
        mid (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
        width (* h (max 1.0 (* 0.68 (strlen str))))
        dirs (list (list nx ny) (list (- nx) (- ny)))
        offs (list 1.25 1.65 2.15 2.80 3.60 4.60)
        shifts (list 0.0 (* 0.22 width) (* -0.22 width)
                     (* 0.42 width) (* -0.42 width))
        scales '(1.0 0.96 0.92)
        chosen nil best nil bestScore 1e99)
  (foreach scaleTry scales
    (setq hh (* h scaleTry) pad (* 0.08 hh)
          width (* hh (max 1.0 (* 0.68 (strlen str)))))
    (foreach off offs
      (foreach dir dirs
        (foreach shift shifts
          (setq q (list (+ (car mid) (* (car dir) off hh) (* ux shift))
                        (+ (cadr mid) (* (cadr dir) off hh) (* uy shift)))
                box (AS:pp-text-box q hh str ang)
                score (AS:pp-overlap-count box *AS_ANN_BOXES* pad))
          (if (< score bestScore)
            (setq bestScore score best (list q box hh)))
          (if (and (= score 0) (null chosen))
            (setq chosen (list q box hh)))
        )
      )
    )
  )
  (if (null chosen) (setq chosen best))
  (if chosen
    (progn
      (AS:pp-make-text str (car chosen) (caddr chosen) ang lay 7 1)
      (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
    )
  )
)

(princ "\n Comandos: MARCAR_CUADRO_TABLA | PROBAR_SECTOR | DIAG_TABLA_VP | IR_FULLPP")
(princ "\n           AJUSTAR_FULLPP | ENCAJAR_TABLA | GENERAR_LAYOUTS")
(princ "\n           AUTO_TODO | FULLPP_AUTO | EXPORTAR_PDFS | EXPORTAR_LAYOUTS | GRILLA_COORD | TEXTOS_NEGRO | DIAG_CAPAS_PLANOS | DIAG_AFECTACIONES | DIAG_DWG_TIEMPOS | LIMPIAR_AUTO_SECTORES | LIMPIAR_SECTOR_GENERADO")
(princ "\n====================================================================\n")
(princ)


;; =====================================================================
;; v53 - JERARQUIA DE VERTICES Y PROXIMIDAD A3
;; - Todos los vertices se colocan antes que las distancias.
;; - El texto de vertice busca el punto libre mas cercano a su simbolo.
;; - Se calcula la separacion minima desde el radio real del circulo del vertice.
;; - Se conserva una jerarquia minima de 1.22:1 entre vertices y distancias.
;; - No se crean leaders ni lineas auxiliares.
;; =====================================================================

(defun AS:pp-place-label (pt outAng str h lay haloLay pts markerR /
                           dirs gaps scales scaleTry hh ang gap rad q box chosen
                           best bestScore score pad support)
  (setq dirs (list outAng
                   (+ outAng 0.523599) (- outAng 0.523599)
                   (+ outAng 1.047198) (- outAng 1.047198)
                   (+ outAng 1.570796) (- outAng 1.570796)
                   (+ outAng 2.094395) (- outAng 2.094395)
                   (+ outAng 2.617994) (- outAng 2.617994)
                   (+ outAng 3.141593))
        ;; Incrementos desde la separacion minima marcador-texto.
        gaps '(0.08 0.18 0.32 0.50 0.72 1.00 1.35 1.80 2.40 3.20 4.20)
        scales '(1.0 0.97 0.94)
        chosen nil best nil bestScore 1e99)
  (foreach scaleTry scales
    ;; Dejar de probar escalas menores en cuanto haya una posicion libre.
    (if (null chosen)
      (progn
        (setq hh (* h scaleTry)
              pad (* 0.14 hh))
        (foreach gap gaps
          ;; Probar primero todas las direcciones a la distancia minima; solo
          ;; alejar la etiqueta si ninguna orientacion cercana esta libre.
          (if (null chosen)
            (foreach ang dirs
              (if (null chosen)
                (progn
                  ;; Proyeccion aproximada de la caja de texto en la direccion de salida.
                  ;; El marcador queda libre y el texto comienza inmediatamente despues.
                  (setq support (+ (* 0.68 hh (abs (cos ang)))
                                   (* 0.50 hh (abs (sin ang)))))
                  (setq rad (+ markerR support (* gap hh))
                        q (list (+ (car pt) (* rad (cos ang)))
                                (+ (cadr pt) (* rad (sin ang))))
                        box (AS:pp-text-box q hh str 0.0))
                  (if (not (AS:pt-in-poly (car q) (cadr q) pts))
                    (progn
                      (setq score (AS:pp-overlap-count box *AS_ANN_BOXES* pad))
                      (if (< score bestScore)
                        (setq bestScore score best (list q box hh)))
                      ;; La primera opcion libre es la mas cercana con el mayor tamaño.
                      (if (= score 0)
                        (setq chosen (list q box hh)))
                    )
                  )
                )
              )
            )
          )
        )
      )
    )
  )
  (if (null chosen) (setq chosen best))
  (if chosen
    (progn
      (AS:pp-make-white-halo-text str (car chosen) (caddr chosen) 0.0 haloLay)
      (AS:pp-make-bold-text str (car chosen) (caddr chosen) 0.0 lay 7 1)
      (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
    )
  )
)



;; Diagnostico de solo lectura: confirma las fuentes geometricas disponibles.
(defun AS:diag-layer-geometry (lay / ss i n en ed typ flags nLw nPoly nClosed n3d nHatch nHatchLoop nOther pts)
  (setq ss (ssget "_X" (list (cons 8 lay) '(410 . "Model")))
        nLw 0 nPoly 0 nClosed 0 n3d 0 nHatch 0 nHatchLoop 0 nOther 0)
  (if ss
    (progn
      (setq i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i) ed (entget en)
              typ (cdr (assoc 0 ed))
              flags (if (assoc 70 ed) (cdr (assoc 70 ed)) 0))
        (cond
          ((= typ "LWPOLYLINE")
            (setq nLw (1+ nLw))
            (if (/= 0 (logand flags 1)) (setq nClosed (1+ nClosed)))
          )
          ((= typ "POLYLINE")
            (setq nPoly (1+ nPoly))
            (if (/= 0 (logand flags 1)) (setq nClosed (1+ nClosed)))
            (if (/= 0 (logand flags 8)) (setq n3d (1+ n3d)))
          )
          ((= typ "HATCH")
            (setq nHatch (1+ nHatch))
            (if (AS:hatch-poly-pts en) (setq nHatchLoop (1+ nHatchLoop)))
          )
          (T (setq nOther (1+ nOther)))
        )
        (setq i (1+ i))
      )
    )
  )
  (princ (strcat "\n  " lay ": LWPOLYLINE=" (itoa nLw)
                 " | POLYLINE=" (itoa nPoly)
                 " | cerradas=" (itoa nClosed)
                 " | 3D=" (itoa n3d)
                 " | HATCH=" (itoa nHatch)
                 " | HATCH con contorno cerrado recuperable=" (itoa nHatchLoop)
                 " | otros=" (itoa nOther)))
  (list nLw nPoly nClosed n3d nHatch nHatchLoop nOther)
)

(defun C:DIAG_AFECTACIONES (/)
  (princ "\n[DIAG AFECTACIONES] Solo lectura; no modifica entidades ni capas.")
  (AS:diag-layer-geometry "AFECTACIONES2")
  (AS:diag-layer-geometry "M_Pluma 0.10")
  (AS:diag-layer-geometry "Predios_Afectados")
  (AS:diag-layer-geometry "DV_GIS")
  (princ "\n[DIAG AFECTACIONES] Si HATCH recuperable=0, el hatch usa limites edge-based, bulges o datos no poligonales y requiere otro metodo.")
  (princ "\n[DIAG AFECTACIONES] Fin.")
  (princ)
)



;; =====================================================================
;; DIAGNOSTICO NO DESTRUCTIVO DE CONTINUACIONES T01...T99
;; Permite inspeccionar el dibujo parcial sin volver a ejecutar AUTO_TODO.
;; =====================================================================
(defun AS:diag-count-layout-entities (layName layoutName types / ss)
  (setq ss (ssget "_X" (list (cons 0 types) (cons 8 layName) (cons 410 layoutName))))
  (if ss (sslength ss) 0)
)

(defun c:DIAG_TABLAS_CONTINUACION (/ code tableLay page tabNm vps vpMain vpUbic ss nLayouts nMap oldTab)
  (setq oldTab (getvar "CTAB")
        code (getstring T "\nCodigo del sector a revisar <LI-119-VIR_VIR-247>: "))
  (if (= code "") (setq code "LI-119-VIR_VIR-247"))
  (setq tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA")
        page 1 nLayouts 0 nMap 0)
  (princ (strcat "\n[DIAG TABLAS] Sector=" code " | capa-tabla=" tableLay))
  (if (AS:layout-exists-p code)
    (princ "\n[DIAG TABLAS] Layout base: EXISTE.")
    (princ "\n[DIAG TABLAS] Layout base: NO EXISTE."))
  (while (<= page 99)
    (setq tabNm (AS:table-sheet-name code page))
    (if (AS:layout-exists-p tabNm)
      (progn
        (setq nLayouts (1+ nLayouts)
              vps (AS:find-vps tabNm)
              vpMain (nth 0 vps)
              vpUbic (nth 1 vps)
              ss (ssget "_X" (list (cons 8 tableLay) (cons 410 tabNm))))
        (princ (strcat "\n[DIAG TABLA HOJA] " tabNm
                       " | vp-grande=" (if vpMain "SI" "NO")
                       " | vp-ubicacion=" (if vpUbic "SI" "NO")
                       " | objetos-capa-tabla=" (if ss (itoa (sslength ss)) "0")
                       " | TEXT=" (itoa (AS:diag-count-layout-entities tableLay tabNm "TEXT"))
                       " | MTEXT=" (itoa (AS:diag-count-layout-entities tableLay tabNm "MTEXT"))
                       " | LINE=" (itoa (AS:diag-count-layout-entities tableLay tabNm "LINE"))
                       " | SOLID=" (itoa (AS:diag-count-layout-entities tableLay tabNm "SOLID"))
                       ".")))
    )
    (setq page (1+ page))
  )
  (setq page 2)
  (while (<= page 99)
    (setq tabNm (AS:sheet-name code page))
    (if (AS:layout-exists-p tabNm) (setq nMap (1+ nMap)))
    (setq page (1+ page))
  )
  (princ (strcat "\n[DIAG TABLAS RESUMEN] Continuaciones encontradas=" (itoa nLayouts)
                 " | laminas cartograficas adicionales encontradas=" (itoa nMap)
                 " | esperado para este caso: 9 continuaciones y 13 laminas cartograficas adicionales."))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (princ "\n[DIAG TABLAS] Sin modificaciones: solo lectura.")
  (princ)
)

;; =====================================================================
;; REPARACION EN SITIO DE TABLAS T01...Txx SIN REPETIR AUTO_TODO/FULLPP
;; Reutiliza las polilineas de afectacion ya creadas en Modelo.
;; Requiere que exista la primera hoja T01 de cada interseccion paginada.
;; =====================================================================
(defun c:REPARAR_TABLAS_CONTINUACION (/ *error* oldErr oldTab code polyLay tableLay ss i n en pts partPolys sourceTag
                                       partIndex tableBase pageCount pageNo tabIndex tabNm firstTab
                                       vps vpMain vpUbic vpState res allOK created skipped totalPages)
  (setq oldErr *error* oldTab (getvar "CTAB")
        code (getstring T "\nCodigo del sector a reparar <LI-119-VIR_VIR-247>: "))
  (if (= code "") (setq code "LI-119-VIR_VIR-247"))
  (setq code (strcase code)
        polyLay (strcat "AUTO_SEC_" code "_POLY")
        tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA")
        partPolys nil sourceTag "MODELO"
        partIndex 1 tableBase 0 allOK T created 0 skipped 0 totalPages 0)
  ;; En la misma sesion, priorizar la geometria exacta conservada por el hatch;
  ;; asi no depende de que las polilineas temporales se hayan guardado.
  (if (and (= code (strcase (if *AS_DWG_DIAG_CODE* *AS_DWG_DIAG_CODE* "")))
           (listp *AS_LAST_HATCH_POLYS*) *AS_LAST_HATCH_POLYS*)
    (setq partPolys *AS_LAST_HATCH_POLYS* sourceTag "CACHE_GEOMETRIA_SECTOR")
  )
  (if (null partPolys)
    (progn
      (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model"))))
      (if ss
        (progn
          (setq i 0 n (sslength ss))
          (while (< i n)
            (setq en (ssname ss i)
                  pts (AS:clean-poly-pts (AS:poly-pts en) *VERT_MIN_DIST*))
            (if (and pts (>= (length pts) 3))
              (setq partPolys (append partPolys (list pts))))
            (setq i (1+ i))
          )
        )
      )
    )
  )
  (defun *error* (msg)
    (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\n[ERROR REPARAR TABLAS] " msg)))
    (princ)
  )
  (cond
    ((null partPolys)
      (princ (strcat "\n[ERROR REPARAR TABLAS] No hay geometria disponible en cache ni LWPOLYLINE de Modelo/capa " polyLay ".")))
    (T
      (princ (strcat "\n[REPARAR TABLAS] Fuente de geometria=" sourceTag "."))
      (if (not (numberp *AS_PP_TOTAL_AREA_HA*))
        (princ "\n[AVISO REPARAR TABLAS] Area total CSV no disponible en memoria; el resumen mostrara --."))
      (AS:ensure-layer-ex tableLay 7 nil 1)
      (setq i 0 n (length partPolys))
      (while (and (< i n) allOK)
        (setq pts (AS:orient-cw (AS:clean-poly-pts (nth i partPolys) *VERT_MIN_DIST*)))
        (if (and pts (> (length pts) 25))
          (progn
            (setq pageCount (AS:ceil-positive (/ (float (length pts)) 48.0))
                  firstTab (AS:table-sheet-name code (1+ tableBase))
                  totalPages (+ totalPages pageCount))
            (princ (strcat "\n[REPARAR TABLA] Interseccion=" (itoa partIndex)
                           " | vertices=" (itoa (length pts))
                           " | hojas=" (itoa pageCount)
                           " | primera=" firstTab "."))
            (if (not (AS:layout-exists-p firstTab))
              (progn
                (setq allOK nil)
                (princ (strcat "\n[ERROR REPARAR TABLAS] Falta la primera hoja " firstTab
                               ". No se puede reconstruir su membrete/localizador sin la lamina fuente."))
              )
              (progn
                (setq pageNo 1)
                (while (and (<= pageNo pageCount) allOK)
                  (setq tabIndex (+ tableBase pageNo)
                        tabNm (AS:table-sheet-name code tabIndex))
                  ;; Las paginas sucesivas se copian desde T01 ya preparada;
                  ;; solo se reemplaza el contenido de la capa de tabla.
                  (if (and (> pageNo 1) (not (AS:layout-exists-p tabNm)))
                    (progn
                      (setvar "CTAB" firstTab)
                      (command "_.PSPACE")
                      (command "_.LAYOUT" "_C" firstTab tabNm)
                    )
                  )
                  (if (not (AS:layout-exists-p tabNm))
                    (progn
                      (setq allOK nil)
                      (princ (strcat "\n[ERROR REPARAR TABLAS] No se pudo crear " tabNm "."))
                    )
                    (progn
                      (setvar "CTAB" tabNm)
                      (if (> (getvar "CVPORT") 1) (command "_.PSPACE"))
                      (setq vps (AS:find-vps tabNm)
                            vpMain (nth 0 vps)
                            vpUbic (nth 1 vps))
                      (if (not (and vpMain vpUbic))
                        (progn
                          (setq allOK nil)
                          (princ (strcat "\n[ERROR REPARAR TABLAS] Viewports incompletos en " tabNm "."))
                        )
                        (progn
                          ;; El viewport grande de la hoja de tabla debe quedar apagado.
                          (setq vpState (cdr (assoc 68 (entget vpMain))))
                          (if (and vpState (/= vpState 0))
                            (AS:pp-blank-table-viewport vpMain))
                          (AS:clear-layer-on-layout tableLay tabNm)
                          (setq res (vl-catch-all-apply 'AS:rebuild-part-table-over-main
                                      (list code 1000.0 pts tableLay tabNm vpMain pageNo 48)))
                          (if (or (vl-catch-all-error-p res) (not res))
                            (progn
                              (setq allOK nil)
                              (princ (strcat "\n[ERROR REPARAR TABLAS] " tabNm " | "
                                (if (vl-catch-all-error-p res)
                                  (vl-catch-all-error-message res)
                                  "la verificacion de tabla devolvio FALLO") "."))
                            )
                            (progn
                              (setq created (1+ created))
                              (if (not (member (strcase tabNm) *AS_TABLE_LAYOUTS*))
                                (setq *AS_TABLE_LAYOUTS*
                                  (append *AS_TABLE_LAYOUTS* (list (strcase tabNm)))))
                              (princ (strcat "\n[REPARAR TABLA OK] " tabNm
                                " | pagina=" (itoa pageNo) "/" (itoa pageCount) "."))
                            )
                          )
                        )
                      )
                    )
                  )
                  (setq pageNo (1+ pageNo))
                )
              )
            )
            (setq tableBase (+ tableBase pageCount))
          )
          (setq skipped (1+ skipped))
        )
        (setq i (1+ i) partIndex (1+ partIndex))
      )
      (if allOK
        (princ (strcat "\n[REPARACION TABLAS COMPLETA] Hojas verificadas=" (itoa created)
                       " | hojas esperadas=" (itoa totalPages)
                       " | intersecciones sin continuacion=" (itoa skipped)
                       ". Ejecuta DIAG_TABLAS_CONTINUACION para comprobarlas y luego QSAVE."))
        (princ (strcat "\n[REPARACION TABLAS INCOMPLETA] Hojas correctas=" (itoa created)
                       " de " (itoa totalPages) ". Conserva el dibujo y comparte el registro."))
      )
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (setq *error* oldErr)
  (princ)
)

(princ "\n AUTO_SECTORES_LT2026_v87_DOS_INTERSECCIONES_BG84_FULLPP_RESTAURADO.lsp cargado (CSV 180; BG_84 auxiliar como padre espacial cerrado y confirmado por DV_GIS).")


;; =====================================================================
;; COMANDO NUEVO: EXPORTAR_SECTOR_REPARADO
;; Exporta los layouts ya existentes, despues de reparar tablas, sin
;; reconstruir geometria, FULLPP ni paneles. Produce un PDF por layout y
;; un DWG editable sectorial con el Modelo recortado a sus viewports.
;; =====================================================================

(defun AS:collect-sector-layouts (code / page nm names mapCount tableCount)
  (setq names nil mapCount 0 tableCount 0)
  ;; Layout cartografico principal.
  (if (AS:layout-exists-p code)
    (progn (setq names (list code) mapCount 1))
  )
  ;; Paneles cartograficos adicionales reservados por AS:sheet-name.
  (setq page 2)
  (while (<= page 99)
    (setq nm (AS:sheet-name code page))
    (if (AS:layout-exists-p nm)
      (progn
        (setq names (append names (list nm)))
        (setq mapCount (1+ mapCount))
      )
    )
    (setq page (1+ page))
  )
  ;; Hojas de continuacion de tablas reservadas por AS:table-sheet-name.
  (setq page 1)
  (while (<= page 99)
    (setq nm (AS:table-sheet-name code page))
    (if (AS:layout-exists-p nm)
      (progn
        (setq names (append names (list nm)))
        (setq tableCount (1+ tableCount))
      )
    )
    (setq page (1+ page))
  )
  (list names mapCount tableCount)
)

(defun c:EXPORTAR_SECTOR_REPARADO (/ *error* oldErr oldCmd oldOsm oldBg oldCtab
                                      defaultCode code collectRes sheetLayouts mapCount tableCount
                                      opt outPick outDir lay pdfPath dwgPath reportPath fRep
                                      pdfOK pdfFail pdfKept dwgOK dwgKept dwgTry
                                      i n result)
  (setq oldErr *error*
        oldCmd (getvar "CMDECHO")
        oldOsm (getvar "OSMODE")
        oldBg (getvar "BACKGROUNDPLOT")
        oldCtab (getvar "CTAB")
        fRep nil)
  (defun *error* (msg)
    (if fRep (close fRep))
    (setvar "BACKGROUNDPLOT" oldBg)
    (setvar "OSMODE" oldOsm)
    (setvar "CMDECHO" oldCmd)
    (if (AS:layout-exists-p oldCtab) (setvar "CTAB" oldCtab))
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\nError en EXPORTAR_SECTOR_REPARADO: " msg)))
    (princ)
  )
  (setq defaultCode "LI-119-VIR_VIR-247")
  (if (and *AS_LAST_CODE* (AS:layout-exists-p *AS_LAST_CODE*))
    (setq defaultCode *AS_LAST_CODE*))
  (setq code (getstring T (strcat "\nCodigo del sector a exportar <" defaultCode ">: ")))
  (if (= code "") (setq code defaultCode))
  (setq collectRes (AS:collect-sector-layouts code)
        sheetLayouts (car collectRes)
        mapCount (cadr collectRes)
        tableCount (caddr collectRes))
  (if (or (null sheetLayouts) (/= mapCount 14) (/= tableCount 9))
    (princ (strcat "\n[EXPORTACION CANCELADA] Layouts detectados: cartograficos="
                   (itoa mapCount) " | tablas=" (itoa tableCount)
                   ". Para este sector se esperan 14 cartograficos y 9 continuaciones."
                   " No se modifico ni recorto el dibujo."))
    (progn
      (princ (strcat "\n[EXPORTAR SECTOR] " code " | laminas cartograficas="
                     (itoa mapCount) " | continuaciones=" (itoa tableCount)
                     " | layouts totales=" (itoa (length sheetLayouts)) "."))
      (initget "PDF DWG Ambos")
      (setq opt (getkword "\nFormatos a exportar [PDF/DWG/Ambos] <Ambos>: "))
      (if (null opt) (setq opt "Ambos"))
      (setq outPick
        (getfiled "Elige la carpeta de salida (pulsa Guardar)"
                  (strcat (getvar "DWGPREFIX") (AS:safe-filename code) ".pdf") "pdf" 1))
      (if (null outPick)
        (princ "\nCancelado: no se eligio carpeta de salida.")
        (progn
          (setq outDir (AS:path-dir outPick)
                pdfOK 0 pdfFail 0 pdfKept 0 dwgOK nil dwgKept nil
                reportPath (strcat outDir "REPORTE_EXPORTACION_"
                                   (AS:safe-filename code) ".txt")
                fRep (open reportPath "w"))
          (if fRep
            (progn
              (write-line (strcat "SECTOR: " code) fRep)
              (write-line (strcat "LAYOUTS: " (itoa (length sheetLayouts))) fRep)))
          (setvar "CMDECHO" 0)
          (setvar "OSMODE" 0)
          (setvar "BACKGROUNDPLOT" 0)
          (if (member opt '("PDF" "Ambos"))
            (progn
              (setq i 0 n (length sheetLayouts))
              (foreach lay sheetLayouts
                (setq i (1+ i)
                      pdfPath (AS:pdf-name outDir lay))
                (princ (strcat "\n[PDF " (itoa i) "/" (itoa n) "] " lay ": "))
                (cond
                  ((AS:pdf-valid-file-p pdfPath)
                    (setq pdfKept (1+ pdfKept))
                    (princ "EXISTENTE_VALIDO")
                    (if fRep (write-line (strcat "PDF | " lay " | CONSERVADO | " pdfPath) fRep)))
                  ((AS:plot-layout-pdf lay pdfPath)
                    (if (AS:pdf-valid-file-p pdfPath)
                      (progn
                        (setq pdfOK (1+ pdfOK))
                        (princ "OK")
                        (if fRep (write-line (strcat "PDF | " lay " | OK | " pdfPath) fRep)))
                      (progn
                        (setq pdfFail (1+ pdfFail))
                        (princ "ERROR_VALIDACION_ARCHIVO")
                        (if fRep (write-line (strcat "PDF | " lay " | ERROR_VALIDACION | " pdfPath) fRep))))
                  )
                  (T
                    (setq pdfFail (1+ pdfFail))
                    (princ "ERROR_PLOT")
                    (if fRep (write-line (strcat "PDF | " lay " | ERROR_PLOT | " pdfPath) fRep)))
                )
              )
              (princ (strcat "\n[PDF RESUMEN] nuevos=" (itoa pdfOK)
                             " | conservados=" (itoa pdfKept)
                             " | fallidos=" (itoa pdfFail) "."))
            )
          )
          (if (member opt '("DWG" "Ambos"))
            (progn
              (setq dwgPath (strcat outDir (AS:safe-filename code) ".dwg"))
              (princ (strcat "\n[DWG] Preparando copia editable sectorial: " dwgPath))
              (if (AS:dwg-valid-file-p dwgPath sheetLayouts)
                (progn
                  (setq dwgKept T dwgOK T)
                  (princ "\n[DWG] Ya existe y supero la validacion; se conserva."))
                (progn
                  (if (findfile dwgPath)
                    (vl-catch-all-apply 'vl-file-delete (list dwgPath)))
                  (if (findfile dwgPath)
                    (princ "\n[DWG ERROR] No se pudo reemplazar el DWG anterior; archivo posiblemente bloqueado.")
                    (progn
                      (setq dwgTry
                        (vl-catch-all-apply 'AS:export-sector-dwg
                          (list code sheetLayouts dwgPath)))
                      (if (vl-catch-all-error-p dwgTry)
                        (princ (strcat "\n[DWG ERROR] " (vl-catch-all-error-message dwgTry)))
                        (setq dwgOK dwgTry)
                      )
                    )
                  )
                )
              )
              (if (and dwgOK (not dwgKept))
                (princ "\n[DWG RESUMEN] Copia sectorial creada y validada."))
              (if (and fRep dwgOK)
                (write-line (strcat "DWG | " code " | "
                                    (if dwgKept "CONSERVADO | " "OK | ") dwgPath) fRep))
              (if (and fRep (not dwgOK))
                (write-line (strcat "DWG | " code " | ERROR | " dwgPath) fRep))
            )
          )
          (if fRep
            (progn
              (write-line (strcat "RESUMEN_PDF | nuevos=" (itoa pdfOK)
                                  " | conservados=" (itoa pdfKept)
                                  " | fallidos=" (itoa pdfFail)) fRep)
              (close fRep)
              (setq fRep nil)))
          (princ (strcat "\n[EXPORTACION SECTOR FINALIZADA] " code
                         " | PDF nuevos=" (itoa pdfOK)
                         " | PDF conservados=" (itoa pdfKept)
                         " | PDF fallidos=" (itoa pdfFail)
                         " | DWG=" (if (member opt '("DWG" "Ambos"))
                                      (if dwgOK "VALIDADO" "FALLIDO") "NO_SOLICITADO")
                         "\nCarpeta=" outDir
                         "\nReporte=" reportPath))
        )
      )
    )
  )
  (setvar "CTAB" (if (AS:layout-exists-p oldCtab) oldCtab "Model"))
  (setvar "BACKGROUNDPLOT" oldBg)
  (setvar "OSMODE" oldOsm)
  (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)

(princ "\n Comando adicional: EXPORTAR_SECTOR_REPARADO (exporta PDFs por lamina y DWG editable sin regenerar el sector).")

;; =====================================================================
;; v68: DIAGNOSTICO Y REPARACION DE ZOOMS DE PANELES CARTOGRAFICOS
;; No regenera geometria, anotaciones, FULLPP ni tablas.
;; Reconstruye las especificaciones de panel usando la misma funcion
;; AS:build-view-pages y el mismo orden de polilineas que AUTO_TODO.
;; =====================================================================

(defun AS:map-layouts-for-sector (code / page nm out)
  (setq out nil page 1)
  (while (<= page 99)
    (setq nm (AS:sheet-name code page))
    (if (AS:layout-exists-p nm)
      (setq out (append out (list nm)))
    )
    (setq page (1+ page))
  )
  out
)

(defun AS:sector-panel-zoom-specs (code / polyLay ss i n en pts
                                         baseVps baseMain baseEd baseW baseH
                                         tiles tileRec pageNo layName vps vpMain ed
                                         vpW vpH partW partH tileScale partScale viewH
                                         center specs polyNo tileNo)
  (setq specs nil
        polyLay (strcat "AUTO_SEC_" code "_POLY")
        baseVps (AS:find-vps code)
        baseMain (nth 0 baseVps)
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model")))
        pageNo 1 polyNo 0)
  (if (and baseMain ss)
    (progn
      (setq baseEd (entget baseMain)
            baseW (cdr (assoc 40 baseEd))
            baseH (cdr (assoc 41 baseEd))
            i 0 n (sslength ss))
      (while (< i n)
        (setq en (ssname ss i)
              pts (AS:poly-pts en)
              polyNo (1+ polyNo))
        (if (and pts (>= (length pts) 3))
          (progn
            (setq tiles (AS:build-view-pages pts baseW baseH)
                  tileNo 0)
            (foreach tileRec tiles
              (setq tileNo (1+ tileNo)
                    layName (AS:sheet-name code pageNo)
                    center (nth 1 tileRec)
                    partW (nth 2 tileRec)
                    partH (nth 3 tileRec)
                    tileScale (nth 6 tileRec)
                    vps (AS:find-vps layName)
                    vpMain (nth 0 vps)
                    ed (if vpMain (entget vpMain) nil)
                    vpW (if ed (cdr (assoc 40 ed)) nil)
                    vpH (if ed (cdr (assoc 41 ed)) nil)
                    partScale
                      (if tileScale
                        tileScale
                        (if (and vpW vpH (> vpW 0.0) (> vpH 0.0))
                          (min *AS_SPLIT_SCALE_LIMIT* (AS:pick-scale partW partH vpW vpH))
                          (min *AS_SPLIT_SCALE_LIMIT* (AS:pick-scale partW partH baseW baseH))))
                    viewH (if (and vpH partScale) (* vpH (/ partScale 1000.0)) nil))
              (setq specs
                (append specs
                  (list (list layName center partScale viewH polyNo tileNo (length tiles)))))
              (setq pageNo (1+ pageNo))
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )
  specs
)

(defun AS:vp-zoom-facts (vpEnt / ed vh ph sc c12 tar id st locked)
  (setq ed (if vpEnt (entget vpEnt) nil)
        vh (if ed (cdr (assoc 45 ed)) nil)
        ph (if ed (cdr (assoc 41 ed)) nil)
        sc (if (and vh ph (> ph 1e-9)) (/ (* vh 1000.0) ph) nil)
        c12 (if ed (cdr (assoc 12 ed)) nil)
        tar (if ed (cdr (assoc 17 ed)) nil)
        id (if ed (cdr (assoc 69 ed)) nil)
        st (if ed (cdr (assoc 90 ed)) 0)
        locked (/= 0 (logand st 16384)))
  (list vh ph sc c12 tar id locked)
)

(defun AS:fmt-xy (pt)
  (if (and (listp pt) (numberp (car pt)) (numberp (cadr pt)))
    (strcat "(" (rtos (car pt) 2 3) ", " (rtos (cadr pt) 2 3) ")")
    "N/D")
)

(defun AS:zoom-height-ok-p (facts expectedH / actualH tol)
  (setq actualH (nth 0 facts)
        tol (max 0.001 (* 0.00001 (abs expectedH))))
  (and (numberp actualH) (<= (abs (- actualH expectedH)) tol))
)

(defun AS:vp-center-wcs (layName vpEnt / oldTab ed vpId dcs pt)
  ;; Convierte el centro DXF 12 desde DCS a WCS dentro del viewport real.
  ;; Esto evita comparar coordenadas DCS directamente con los vertices WCS.
  (setq oldTab (getvar "CTAB")
        ed (if vpEnt (entget vpEnt) nil)
        vpId (if ed (cdr (assoc 69 ed)) nil)
        dcs (if ed (cdr (assoc 12 ed)) nil)
        pt nil)
  (if (and vpId (> vpId 1) (listp dcs) (numberp (car dcs)) (numberp (cadr dcs)))
    (progn
      (setvar "CTAB" layName)
      (command "_.PSPACE")
      (command "_.MSPACE")
      (setvar "CVPORT" vpId)
      (setq pt (trans (list (car dcs) (cadr dcs) 0.0) 2 0))
      (command "_.PSPACE")
      (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    )
  )
  pt
)

(defun AS:zoom-center-ok-p (actualCenter expectedCenter / tol)
  (setq tol 0.05)
  (and (listp actualCenter) (>= (length actualCenter) 2)
       (numberp (car actualCenter)) (numberp (cadr actualCenter))
       (<= (abs (- (car actualCenter) (car expectedCenter))) tol)
       (<= (abs (- (cadr actualCenter) (cadr expectedCenter))) tol))
)

(defun c:DIAG_ZOOMS_SECTOR (/ oldTab code specs maps spec lay center sc expectedH
                              vps vpMain facts actualSc actualH actualCenter
                              i goodScale goodCenter result)
  (setq oldTab (getvar "CTAB")
        code (getstring T (strcat "\nCodigo del sector a diagnosticar <"
                    (if (and *AS_LAST_CODE* (/= *AS_LAST_CODE* "")) *AS_LAST_CODE* "LI-119-VIR_VIR-247") ">: ")))
  (if (= code "") (setq code (if *AS_LAST_CODE* *AS_LAST_CODE* "LI-119-VIR_VIR-247")))
  (setq code (strcase code)
        specs (AS:sector-panel-zoom-specs code)
        maps (AS:map-layouts-for-sector code))
  (princ (strcat "\n[DIAG ZOOMS] Sector=" code
                 " | layouts cartograficos=" (itoa (length maps))
                 " | paneles recalculados=" (itoa (length specs)) "."))
  (if (/= (length maps) (length specs))
    (princ "\n[DIAG ZOOMS AVISO] La cantidad/orden de layouts no coincide con las polilineas y paneles reconstruidos. No se recomienda reparar todavia.")
  )
  (setq i 0 goodScale 0 goodCenter 0)
  (foreach spec specs
    (setq lay (nth 0 spec) center (nth 1 spec)
          sc (nth 2 spec) expectedH (nth 3 spec)
          vps (AS:find-vps lay) vpMain (nth 0 vps)
          facts (if vpMain (AS:vp-zoom-facts vpMain) nil)
          actualSc (if facts (nth 2 facts) nil)
          actualH (if facts (nth 0 facts) nil)
          actualCenter (if vpMain (AS:vp-center-wcs lay vpMain) nil)
          goodScale (if (and actualSc sc
                             (<= (abs (- actualSc sc)) (max 0.5 (* sc 0.0005))))
                      (1+ goodScale) goodScale)
          goodCenter (if (and facts (AS:zoom-center-ok-p actualCenter center))
                       (1+ goodCenter) goodCenter))
    (princ
      (strcat "\n[DIAG ZOOM PANEL] " lay
              " | interseccion=" (itoa (nth 4 spec))
              " | panel=" (itoa (nth 5 spec)) "/" (itoa (nth 6 spec))
              " | centro esperado=" (AS:fmt-xy center)
              " | centro WCS actual=" (AS:fmt-xy actualCenter)
              " | centro DCS12=" (AS:fmt-xy (if facts (nth 3 facts) nil))
              " | target WCS17=" (AS:fmt-xy (if facts (nth 4 facts) nil))
              " | altura esperada=" (if expectedH (rtos expectedH 2 4) "N/D")
              " | altura actual=" (if actualH (rtos actualH 2 4) "N/D")
              " | escala esperada=1/" (if sc (AS:fmt-scale sc) "N/D")
              " | escala actual=1/" (if actualSc (AS:fmt-scale actualSc) "N/D")
              " | vpMain=" (if vpMain "SI" "NO")
              " | bloqueo=" (if (and facts (nth 6 facts)) "SI" "NO") "."))
    (setq i (1+ i))
  )
  (princ (strcat "\n[DIAG ZOOMS RESUMEN] Escala coincide=" (itoa goodScale) "/" (itoa (length specs))
                 " | centro coincide=" (itoa goodCenter) "/" (itoa (length specs))
                 " | solo lectura; no se modifico ningun viewport."))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (princ)
)

(defun c:REPARAR_ZOOMS_SECTOR (/ *error* oldErr oldTab oldCmd oldOsm code specs maps
                                spec lay center sc expectedH vps vpMain before after
                                okH okC allOK repaired failed i actualSc actualH actualCenter)
  (setq oldErr *error* oldTab (getvar "CTAB")
        oldCmd (getvar "CMDECHO") oldOsm (getvar "OSMODE"))
  (defun *error* (msg)
    (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    (setvar "CMDECHO" oldCmd) (setvar "OSMODE" oldOsm)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\n[ERROR REPARAR ZOOMS] " msg)))
    (princ))
  (setq code (getstring T (strcat "\nCodigo del sector a reparar <"
                    (if (and *AS_LAST_CODE* (/= *AS_LAST_CODE* "")) *AS_LAST_CODE* "LI-119-VIR_VIR-247") ">: ")))
  (if (= code "") (setq code (if *AS_LAST_CODE* *AS_LAST_CODE* "LI-119-VIR_VIR-247")))
  (setq code (strcase code)
        specs (AS:sector-panel-zoom-specs code)
        maps (AS:map-layouts-for-sector code)
        allOK T repaired 0 failed 0)
  (if (or (= (length specs) 0) (/= (length specs) (length maps)))
    (princ (strcat "\n[REPARAR ZOOMS CANCELADO] layouts=" (itoa (length maps))
                   " | especificaciones=" (itoa (length specs))
                   ". No se modifico ningun viewport porque no se pudo emparejar cada panel con su layout."))
    (progn
      (setvar "CMDECHO" 0) (setvar "OSMODE" 0)
      (princ (strcat "\n[REPARAR ZOOMS] Aplicando centro, altura y aislamiento selectivo de anotaciones a "
                     (itoa (length specs)) " viewports cartograficos. Tablas y geometria no se tocaran."))
      (foreach spec specs
        (setq lay (nth 0 spec) center (nth 1 spec)
              sc (nth 2 spec) expectedH (nth 3 spec)
              vps (AS:find-vps lay) vpMain (nth 0 vps))
        (if (and vpMain center expectedH (> expectedH 0.0))
          (progn
            (setvar "CTAB" lay) (command "_.PSPACE")
            (setq before (AS:vp-zoom-facts vpMain))
            (AS:set-vp-view vpMain (car center) (cadr center) expectedH 'KEEP)
            (command "_.PSPACE")
            (setq after (AS:vp-zoom-facts vpMain)
                  actualCenter (AS:vp-center-wcs lay vpMain)
                  okH (AS:zoom-height-ok-p after expectedH)
                  okC (AS:zoom-center-ok-p actualCenter center))
            ;; Un segundo intento solamente si el primer ZOOM no quedo aplicado.
            (if (or (not okH) (not okC))
              (progn
                (AS:set-vp-view vpMain (car center) (cadr center) expectedH 'KEEP)
                (command "_.PSPACE")
                (setq after (AS:vp-zoom-facts vpMain)
                      actualCenter (AS:vp-center-wcs lay vpMain)
                      okH (AS:zoom-height-ok-p after expectedH)
                      okC (AS:zoom-center-ok-p actualCenter center)))
            )
            (setq actualSc (nth 2 after) actualH (nth 0 after))
            (if (and okH okC)
              (setq repaired (1+ repaired))
              (progn (setq failed (1+ failed) allOK nil)))
            (princ (strcat "\n[REPARAR ZOOM PANEL] " lay
                           " | centro esperado=" (AS:fmt-xy center)
                           " | centro WCS final=" (AS:fmt-xy actualCenter)
                           " | DCS12=" (AS:fmt-xy (nth 3 after))
                           " | target17=" (AS:fmt-xy (nth 4 after))
                           " | escala esperada=1/" (AS:fmt-scale sc)
                           " | escala final=1/" (if actualSc (AS:fmt-scale actualSc) "N/D")
                           " | altura esperada=" (rtos expectedH 2 4)
                           " | altura final=" (if actualH (rtos actualH 2 4) "N/D")
                           " | centro=" (if okC "OK" "NO_VERIFICADO")
                           " | altura=" (if okH "OK" "NO_VERIFICADA") "."))
          )
          (progn
            (setq failed (1+ failed) allOK nil)
            (princ (strcat "\n[REPARAR ZOOM ERROR] " lay " | vpMain o especificacion ausente.")))
        )
      )
      ;; v71: el reparador manual restablece overrides y aisla solo capas de anotacion.
      ;; Esto repara dibujos parciales de versiones anteriores sin regenerar geometria.
      (if (not (AS:finalize-panel-layer-isolation code
                   (strcat "AUTO_SEC_" code "_POLY")
                   (strcat "AUTO_SEC_" code "_HATCH")
                   (strcat "AUTO_SEC_" code "_VERT") maps))
        (setq allOK nil))
      (if allOK
        (princ (strcat "\n[REPARAR ZOOMS COMPLETA] Centro, altura y capas verificadas="
                       (itoa repaired) "/" (itoa (length specs))
                       " con aislamiento de capas. Ejecuta DIAG_ZOOMS_SECTOR antes de reexportar."))
        (princ (strcat "\n[REPARAR ZOOMS INCOMPLETA] Verificados=" (itoa repaired)
                       " | fallidos/no verificados=" (itoa failed) ". No se tocaron tablas ni geometria.")))
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (setvar "CMDECHO" oldCmd) (setvar "OSMODE" oldOsm)
  (setq *error* oldErr)
  (princ)
)

(princ "\n Comandos auxiliares: REGENERAR_ANOTACIONES_PANELES (reconstruye vertices/distancias/KM20 en paneles existentes) | DIAG_ANOTACIONES_PANEL | DIAG_ZOOMS_SECTOR | REPARAR_ZOOMS_SECTOR.")


;; =====================================================================
;; v68: REEXPORTACION FORZADA DE PDFs (reemplaza PDFs anteriores)
;; Necesaria despues de REPARAR_ZOOMS_SECTOR porque la exportacion normal
;; conserva PDFs validos aunque contengan un encuadre anterior.
;; =====================================================================
(defun c:REEXPORTAR_PDFS_SECTOR (/ *error* oldErr oldTab oldCmd oldOsm oldBg
                                   code collectRes sheetLayouts mapCount tableCount
                                   outPick outDir reportPath fRep lay pdfPath
                                   i n okCnt failCnt result)
  (setq oldErr *error* oldTab (getvar "CTAB")
        oldCmd (getvar "CMDECHO") oldOsm (getvar "OSMODE")
        oldBg (getvar "BACKGROUNDPLOT"))
  (defun *error* (msg)
    (if fRep (close fRep))
    (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
    (setvar "BACKGROUNDPLOT" oldBg)
    (setvar "OSMODE" oldOsm) (setvar "CMDECHO" oldCmd)
    (setq *error* oldErr)
    (if (and msg (not (wcmatch (strcase msg) "*CANCEL*,*QUIT*")))
      (princ (strcat "\n[ERROR REEXPORTAR PDFs] " msg)))
    (princ))
  (setq code (getstring T (strcat "\nCodigo del sector a reexportar <"
                    (if (and *AS_LAST_CODE* (/= *AS_LAST_CODE* "")) *AS_LAST_CODE* "LI-119-VIR_VIR-247") ">: ")))
  (if (= code "") (setq code (if *AS_LAST_CODE* *AS_LAST_CODE* "LI-119-VIR_VIR-247")))
  (setq code (strcase code)
        collectRes (AS:collect-sector-layouts code)
        sheetLayouts (car collectRes)
        mapCount (cadr collectRes)
        tableCount (caddr collectRes))
  (if (or (/= mapCount 14) (/= tableCount 9))
    (princ (strcat "\n[REEXPORTACION CANCELADA] Cartograficas=" (itoa mapCount)
                   " | tablas=" (itoa tableCount) ". Se esperaban 14 y 9."))
    (progn
      (setq outPick
        (getfiled "Elige carpeta y nombre base para reexportar (se reemplazaran los PDFs)"
                  (strcat (getvar "DWGPREFIX") (AS:safe-filename code) ".pdf") "pdf" 1))
      (if outPick
        (progn
          (setq outDir (AS:path-dir outPick)
                reportPath (strcat outDir "REPORTE_REEXPORTACION_"
                                   (AS:safe-filename code) ".txt")
                fRep (open reportPath "w")
                i 0 n (length sheetLayouts) okCnt 0 failCnt 0)
          (if fRep
            (progn
              (write-line (strcat "SECTOR: " code) fRep)
              (write-line "MODO: REEXPORTACION FORZADA; PDFs anteriores reemplazados." fRep)))
          (setvar "CMDECHO" 0) (setvar "OSMODE" 0) (setvar "BACKGROUNDPLOT" 0)
          (foreach lay sheetLayouts
            (setq i (1+ i) pdfPath (AS:pdf-name outDir lay))
            (princ (strcat "\n[REEXPORTAR PDF " (itoa i) "/" (itoa n) "] " lay ": "))
            (setq result (vl-catch-all-apply 'AS:plot-layout-pdf (list lay pdfPath)))
            (if (and (not (vl-catch-all-error-p result)) result
                     (AS:pdf-valid-file-p pdfPath))
              (progn
                (setq okCnt (1+ okCnt))
                (princ "OK_REEMPLAZADO")
                (if fRep (write-line (strcat "PDF | " lay " | OK | " pdfPath) fRep)))
              (progn
                (setq failCnt (1+ failCnt))
                (princ (if (vl-catch-all-error-p result)
                         (strcat "ERROR | " (vl-catch-all-error-message result))
                         "ERROR_VALIDACION"))
                (if fRep (write-line (strcat "PDF | " lay " | ERROR | " pdfPath) fRep)))
            )
          )
          (if fRep
            (progn
              (write-line (strcat "RESUMEN | correctos=" (itoa okCnt)
                                  " | fallidos=" (itoa failCnt)) fRep)
              (close fRep) (setq fRep nil)))
          (princ (strcat "\n[REEXPORTACION PDFs FINALIZADA] nuevos/reemplazados="
                         (itoa okCnt) " | fallidos=" (itoa failCnt)
                         " | esperados=" (itoa n)
                         "\nCarpeta=" outDir "\nReporte=" reportPath))
        )
        (princ "\nReexportacion cancelada: no se eligio carpeta.")
      )
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (setvar "BACKGROUNDPLOT" oldBg)
  (setvar "OSMODE" oldOsm) (setvar "CMDECHO" oldCmd)
  (setq *error* oldErr)
  (princ)
)
(princ "\n Comando adicional v68: REEXPORTAR_PDFS_SECTOR (reemplaza PDF antiguos tras corregir zooms; no conserva PDFs previos).")

(princ "\n v87: recolecta todas las AFECTACIONES2 cerradas del mismo padre confirmadas por DV_GIS, optimiza el conjunto por AREA_AFECT, y restaura el layout origen dentro de FULLPP.")


;; =====================================================================
;; v78 - OPTIMIZACION DE BUSQUEDA DE ANOTACIONES Y FINALIZACION GIGANTE
;; Estas definiciones se colocan al final para sustituir las versiones previas.
;; El orden de candidatos y el fallback mantienen la decision grafica anterior.
;; =====================================================================

(defun AS:pp-any-overlap-fast-p (box boxes pad / hit b)
  ;; Sale en la primera colision. En la busqueda normal solo interesa saber
  ;; si hay una posicion libre; contar todas las colisiones era trabajo inutil.
  (setq hit nil)
  (while (and boxes (not hit))
    (setq b (car boxes))
    (if (AS:pp-box-hit box b pad) (setq hit T))
    (setq boxes (cdr boxes))
  )
  hit
)

(defun AS:pp-place-label (pt outAng str h lay haloLay pts markerR /
                           dirs gaps scales scaleTry hh ang gap rad q box chosen
                           best bestScore score pad support)
  ;; Primera pasada: primera posicion libre en el mismo orden historico.
  ;; Solo si no existe ninguna libre se hace la busqueda exhaustiva de respaldo.
  (setq dirs (list outAng
                   (+ outAng 0.523599) (- outAng 0.523599)
                   (+ outAng 1.047198) (- outAng 1.047198)
                   (+ outAng 1.570796) (- outAng 1.570796)
                   (+ outAng 2.094395) (- outAng 2.094395)
                   (+ outAng 2.617994) (- outAng 2.617994)
                   (+ outAng 3.141593))
        gaps '(0.08 0.18 0.32 0.50 0.72 1.00 1.35 1.80 2.40 3.20 4.20)
        scales '(1.0 0.97 0.94)
        chosen nil best nil bestScore 1e99)
  (foreach scaleTry scales
    (if (null chosen)
      (progn
        (setq hh (* h scaleTry) pad (* 0.14 hh))
        (foreach gap gaps
          (if (null chosen)
            (foreach ang dirs
              (if (null chosen)
                (progn
                  (setq support (+ (* 0.68 hh (abs (cos ang)))
                                   (* 0.50 hh (abs (sin ang))))
                        rad (+ markerR support (* gap hh))
                        q (list (+ (car pt) (* rad (cos ang)))
                                (+ (cadr pt) (* rad (sin ang))))
                        box (AS:pp-text-box q hh str 0.0))
                  (if (and (not (AS:pt-in-poly (car q) (cadr q) pts))
                           (not (AS:pp-any-overlap-fast-p box *AS_ANN_BOXES* pad)))
                    (setq chosen (list q box hh)))
                )
              )
            )
          )
        )
      )
    )
  )
  ;; Respaldo: conserva la seleccion de menor solapamiento del algoritmo previo.
  (if (null chosen)
    (progn
      (foreach scaleTry scales
        (setq hh (* h scaleTry) pad (* 0.14 hh))
        (foreach gap gaps
          (foreach ang dirs
            (setq support (+ (* 0.68 hh (abs (cos ang)))
                             (* 0.50 hh (abs (sin ang))))
                  rad (+ markerR support (* gap hh))
                  q (list (+ (car pt) (* rad (cos ang)))
                          (+ (cadr pt) (* rad (sin ang))))
                  box (AS:pp-text-box q hh str 0.0))
            (if (not (AS:pt-in-poly (car q) (cadr q) pts))
              (progn
                (setq score (AS:pp-overlap-count box *AS_ANN_BOXES* pad))
                (if (< score bestScore)
                  (setq bestScore score best (list q box hh)))
              )
            )
          )
        )
      )
      (setq chosen best)
    )
  )
  (if chosen
    (progn
      (AS:pp-make-white-halo-text str (car chosen) (caddr chosen) 0.0 haloLay)
      (AS:pp-make-bold-text str (car chosen) (caddr chosen) 0.0 lay 7 1)
      (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
    )
  )
)

(defun AS:pp-distance-v87 (a b dist sc lay pts annH /
                        dx dy len ux uy nx ny ang h str mid width dirs offs shifts
                        scales chosen best bestScore score pad hh dir off shift q box)
  ;; Primera pasada de salida temprana. Mantiene exactamente el orden de
  ;; escalas, offsets, lados y desplazamientos del algoritmo previo.
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a))
        len (max 1e-9 (sqrt (+ (* dx dx) (* dy dy))))
        ux (/ dx len) uy (/ dy len)
        nx (- uy) ny ux
        ang (atan dy dx))
  (cond ((> ang (/ pi 2.0)) (setq ang (- ang pi)))
        ((<= ang (- (/ pi 2.0))) (setq ang (+ ang pi))))
  (setq h annH str (rtos dist 2 2)
        mid (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
        width (* h (max 1.0 (* 0.68 (strlen str))))
        dirs (list (list nx ny) (list (- nx) (- ny)))
        offs (list 1.25 1.65 2.15 2.80 3.60 4.60)
        shifts (list 0.0 (* 0.22 width) (* -0.22 width)
                     (* 0.42 width) (* -0.42 width))
        scales '(1.0 0.96 0.92)
        chosen nil best nil bestScore 1e99)
  (foreach scaleTry scales
    (if (null chosen)
      (progn
        (setq hh (* h scaleTry) pad (* 0.08 hh)
              width (* hh (max 1.0 (* 0.68 (strlen str)))))
        (foreach off offs
          (if (null chosen)
            (foreach dir dirs
              (if (null chosen)
                (foreach shift shifts
                  (if (null chosen)
                    (progn
                      (setq q (list (+ (car mid) (* (car dir) off hh) (* ux shift))
                                    (+ (cadr mid) (* (cadr dir) off hh) (* uy shift)))
                            box (AS:pp-text-box q hh str ang))
                      (if (not (AS:pp-any-overlap-fast-p box *AS_ANN_BOXES* pad))
                        (setq chosen (list q box hh)))
                    )
                  )
                )
              )
            )
          )
        )
      )
    )
  )
  ;; Si toda la corona esta ocupada, reproduce la busqueda exhaustiva original.
  (if (null chosen)
    (progn
      (foreach scaleTry scales
        (setq hh (* h scaleTry) pad (* 0.08 hh)
              width (* hh (max 1.0 (* 0.68 (strlen str)))))
        (foreach off offs
          (foreach dir dirs
            (foreach shift shifts
              (setq q (list (+ (car mid) (* (car dir) off hh) (* ux shift))
                            (+ (cadr mid) (* (cadr dir) off hh) (* uy shift)))
                    box (AS:pp-text-box q hh str ang)
                    score (AS:pp-overlap-count box *AS_ANN_BOXES* pad))
              (if (< score bestScore)
                (setq bestScore score best (list q box hh)))
            )
          )
        )
      )
      (setq chosen best)
    )
  )
  (if chosen
    (progn
      (AS:pp-make-text str (car chosen) (caddr chosen) ang lay 7 1)
      (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
    )
  )
)

(defun AS:giant-draworder (types layerName mode pBox direction / ss filter p1 p2 res)
  ;; DRAWORDER se ejecuta mediante vl-cmdf; COMMAND no se pasa como funcion de captura.
  ;; COMMAND es una funcion especial y no puede usarse de forma fiable como
  ;; funcion ordinaria de vl-catch-all-apply. Un fallo de orden visual no aborta AUTO_TODO.
  (setq filter (list (cons 8 layerName) '(410 . "Model")))
  (if types (setq filter (cons (cons 0 types) filter)))
  (if (and (= mode "C") pBox)
    (setq p1 (list (nth 0 pBox) (nth 1 pBox) 0.0)
          p2 (list (nth 2 pBox) (nth 3 pBox) 0.0)
          ss (ssget "_C" p1 p2 filter))
    (setq ss (ssget "_X" filter)))
  (if ss
    (progn
      (setq res (vl-catch-all-apply 'vl-cmdf
                  (list "_.DRAWORDER" ss "" direction)))
      (if (vl-catch-all-error-p res)
        (progn
          (princ (strcat "\\n[AVISO DRAWORDER] Capa " layerName
                         " | orden=" direction " | "
                         (vl-catch-all-error-message res)))
          nil)
        T))
    T)
)

(defun AS:giant-draworder-owned-panels (types code panelCount direction /
                                           ssAll ssOne i j lay filter res added)
  ;; Junta las entidades propietarias de cada panel y aplica un unico DRAWORDER.
  (setq ssAll (ssadd) i 1 added 0)
  (while (<= i panelCount)
    (setq lay (strcat "AUTO_SEC_" code "_VTX_"
                (if (< i 10) (strcat "0" (itoa i)) (itoa i)))
          filter (list (cons 0 types) (cons 8 lay) '(410 . "Model"))
          ssOne (ssget "_X" filter))
    (if ssOne
      (progn
        (setq j 0)
        (while (< j (sslength ssOne))
          (ssadd (ssname ssOne j) ssAll)
          (setq j (1+ j) added (1+ added)))))
    (setq i (1+ i)))
  (if (> added 0)
    (progn
      (setq res (vl-catch-all-apply 'vl-cmdf
                  (list "_.DRAWORDER" ssAll "" direction)))
      (if (vl-catch-all-error-p res)
        (progn
          (princ (strcat "\\n[AVISO DRAWORDER PANELES] "
                         (itoa added) " entidades | orden=" direction " | "
                         (vl-catch-all-error-message res)))
          nil)
        T))
    T)
)

(defun AS:force-giant-model-order-once (code polyLay hatchLay pBox panelCount /
                                         ejeLay outlineLay gridLay kmWild dstWild haloWild vtxWild lay)
  ;; DRAWORDER se aplica una vez a todo el sector, no una vez por cada layout.
  (setq ejeLay (if (and *CAPA_EJE_VIA* (/= *CAPA_EJE_VIA* "")) *CAPA_EJE_VIA* "L53")
        outlineLay (strcat "AUTO_SEC_" code "_CONTORNO_NEGRO")
        gridLay (strcat "AUTO_SEC_" code "_GRILLA")
        kmWild (strcat "AUTO_SEC_" code "_KM20_*")
        dstWild (strcat "AUTO_SEC_" code "_DST_*")
        haloWild (strcat "AUTO_SEC_" code "_VTX_HALO_*")
        vtxWild (strcat "AUTO_SEC_" code "_VTX_*"))
  (setvar "CTAB" "Model")
  (foreach lay (list *AS_LAST_AFECT3D_LAYER* *AS_LAST_COLIND_LAYER*
                     *AS_LAST_VIV_HATCH_LAYER* *AS_LAST_VIV_BORDER_LAYER*)
    (if (and lay (/= lay "")) (AS:giant-draworder nil lay "X" pBox "_B")))
  (AS:giant-draworder "HATCH" hatchLay "X" pBox "_F")
  (AS:giant-draworder nil ejeLay "C" pBox "_F")
  (AS:giant-draworder nil gridLay "X" pBox "_F")
  (AS:giant-draworder nil kmWild "X" pBox "_F")
  (AS:giant-draworder nil polyLay "X" pBox "_F")
  (AS:giant-draworder nil outlineLay "X" pBox "_F")
  (AS:giant-draworder nil dstWild "X" pBox "_F")
  (AS:giant-draworder nil haloWild "X" pBox "_F")
  (AS:giant-draworder-owned-panels "CIRCLE" code panelCount "_F")
  (AS:giant-draworder-owned-panels "TEXT,MTEXT" code panelCount "_F")
  T
)

(defun AS:finalize-giant-sheet-light (layoutName / oldTab vps vpUbic scaleLay scaleSS madeScale)
  ;; La configuracion del layout ya dibuja ESCALA_UBIC y crea su mascara blanca.
  ;; Aqui solo se asegura el aislamiento/color del localizador; no se rehace
  ;; innecesariamente la etiqueta ni se vuelve a escanear todo el Papel para mascaras.
  ;; Si falta el texto por una plantilla atipica, se repara una sola vez y se enmascara.
  (setq oldTab (getvar "CTAB"))
  (setvar "CTAB" layoutName)
  (command "_.PSPACE")
  (setq vps (AS:find-vps layoutName)
        vpUbic (nth 1 vps)
        scaleLay (strcat "AUTO_SEC_" layoutName "_ESC_UBIC"))
  (if vpUbic
    (progn
      (AS:set-vp-only-layers vpUbic (AS:build-keep-layers-ubic))
      (AS:apply-ubic-color-overrides vpUbic)
      (setq scaleSS (ssget "_X" (list '(0 . "TEXT,MTEXT")
                                       (cons 8 scaleLay)
                                       (cons 410 layoutName))))
      (if (null scaleSS)
        (progn
          (setq madeScale (AS:draw-ubic-scale-label layoutName vpUbic))
          (if madeScale (AS:mask-layout-scale-texts layoutName)))))
  )
  (setvar "CTAB" layoutName)
  (command "_.PSPACE")
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  T
)

(princ "\\n[v87] AFECTACIONES2 multipoligono por padre/DV_GIS; FULLPP conserva/restaura layout origen y reporta la causa del ancla.")



; =====================================================================
; v90 STANDALONE - v88 intersecciones + v89 rotulos/tablas + detalles Dxx
; Base v87 SHA d15e01036ad99f1bce23016306c8e1cf27fee0ec
; APPLOAD SOLO este archivo; despues ejecutar AUTO_TODO.
; =====================================================================
(setq *AS_DENSE_ANNOTATIONS* nil)
(setq *AS_V90_OMITTED_DISTANCES* nil)
(setq *AS_V90_RECOVERED_DISTANCES* nil)
(setq *AS_V90_PLACEHOLDER_FAILURES* nil)
(setq *AS_V90_CREATION_FAILURES* nil)
(setq *AS_V90_DETAIL_OVERLAPS* nil)
(setq *AS_V90_VP_CHECKS* nil)
(setq *AS_V90_DETAIL_LAYOUTS* nil)
(setq *AS_V90_DETAIL_PREFIX* "ASV90_DIST")
(setq *AS_V90_PLACEHOLDER_APP* "ASV90_OMIT")
(setq *AS_V90_MIN_GENERAL_MM* 1.00)
(setq *AS_V90_DETAIL_TEXT_MM* 2.10)
(setq *AS_V90_DETAIL_CIRCLE_MM* 0.80)

(defun AS:v90-point-equal-p (a b tol) (and a b (<= (AS:dist2d a b) tol)))
(defun AS:v90-edge-index (pts a b / i n found p q)
  (setq i 0 n (length pts) found nil)
  (while (and (< i n) (null found))
    (setq p (nth i pts) q (nth (if (= i (1- n)) 0 (1+ i)) pts))
    (if (and (AS:v90-point-equal-p p a 0.001) (AS:v90-point-equal-p q b 0.001))
      (setq found i))
    (setq i (1+ i)))
  (if found found 0))
(defun AS:v90-poly-key (pts / m h pt qx qy)
  ;; Hash entero seguro para coordenadas UTM. FIX aplicado despues de REM
  ;; mantiene cada coordenada dentro de 1e9 centesimas, evitando el overflow
  ;; de FIX en Norte UTM (* 1000) y el posterior ITOA de un real.
  ;; El modulo y el paso de mezcla quedan siempre dentro del rango fixnum.
  (setq m (AS:poly-metrics pts) h 17)
  (foreach pt pts
    (setq qx (fix (* 100.0 (rem (abs (car pt)) 10000000.0)))
          qy (fix (* 100.0 (rem (abs (cadr pt)) 10000000.0)))
          qx (rem qx 1000003)
          qy (rem qy 1000003)
          h (rem (+ (* h 31) qx) 1000003)
          h (rem (+ (* h 31) qy) 1000003)))
  (if m
    (strcat "N" (itoa (length pts)) "_H" (itoa h)
            "_X" (rtos (nth 0 m) 2 3) "_Y" (rtos (nth 1 m) 2 3)
            "_A" (rtos (nth 2 m) 2 3) "_B" (rtos (nth 3 m) 2 3)
            "_S" (rtos (nth 4 m) 2 3))
    (strcat "N" (itoa (length pts)) "_H" (itoa h))))
(defun AS:v90-distance-key (pts a b lay / idx pk)
  ;; Un lado conserva el mismo ID en el FULLPP y en todos los paneles.
  ;; No se usa el sufijo de layout: evita contar dos veces el mismo lado.
  (setq idx (AS:v90-edge-index pts a b) pk (AS:v90-poly-key pts))
  (strcat pk "_E" (itoa (1+ idx))))
(defun AS:v90-record-omission (pts a b dist lay / key idx pk)
  (setq key (AS:v90-distance-key pts a b lay)
        idx (AS:v90-edge-index pts a b) pk (AS:v90-poly-key pts))
  (if (null (assoc key *AS_V90_OMITTED_DISTANCES*))
    (progn
      (setq *AS_V90_OMITTED_DISTANCES*
        (append *AS_V90_OMITTED_DISTANCES* (list (list key a b dist pts lay idx pk))))
      (princ (strcat "\n[v90 COTA PENDIENTE] " key " | distancia=" (rtos dist 2 2) "."))))
  key)
(defun AS:v90-label-angle (a b / ang)
  (setq ang (atan (- (cadr b) (cadr a)) (- (car b) (car a))))
  (cond ((> ang (/ pi 2.0)) (setq ang (- ang pi)))
        ((<= ang (- (/ pi 2.0))) (setq ang (+ ang pi))))
  ang)
(defun AS:v90-ensure-regapp (appName)
  ;; REGAPP devuelve NIL cuando la aplicacion YA esta registrada.
  ;; Consultar APPID primero evita interpretar ese caso normal como fallo.
  (or (tblsearch "APPID" appName)
      (regapp appName)))
(defun AS:v90-tag-entity (en key / ed xdata)
  (if (and en (entget en) (AS:v90-ensure-regapp *AS_V90_DETAIL_PREFIX*))
    (progn
      (setq ed (entget en) xdata (list -3 (list *AS_V90_DETAIL_PREFIX* (cons 1000 key))))
      (if (entmod (append ed (list xdata))) (progn (entupd en) T) nil))
    nil))
(defun AS:v90-hidden-placeholder (a b dist sc lay annH key / mid ang en ed xdata ok)
  (setq mid (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
        ang (AS:v90-label-angle a b)
        en (AS:pp-make-text (rtos dist 2 2) mid (max 0.001 annH) ang lay 7 1)
        ok nil)
  (if en
    (progn
      (setq ed (entget en))
      (if (assoc 60 ed)
        (setq ed (subst '(60 . 1) (assoc 60 ed) ed))
        (setq ed (append ed (list '(60 . 1)))))
      (if (and (entmod ed) (AS:v90-ensure-regapp *AS_V90_PLACEHOLDER_APP*))
        (progn
          (setq ed (entget en) xdata (list -3 (list *AS_V90_PLACEHOLDER_APP* (cons 1000 key))))
          (if (entmod (append ed (list xdata))) (progn (entupd en) (setq ok T)))))))
  (if (not ok)
    (setq *AS_V90_PLACEHOLDER_FAILURES* (append *AS_V90_PLACEHOLDER_FAILURES* (list key))))
  ok)

; v89: caja de colision con margen adicional para textos en mapas densos.
(defun AS:pp-text-box (pt h str rot / w boxH dx dy)
  (setq boxH (* h (if *AS_DENSE_ANNOTATIONS* 1.18 1.0))
        w (* h (max 1.0 (* (if *AS_DENSE_ANNOTATIONS* 0.82 0.68) (strlen str))))
        dx (+ (* 0.5 w (abs (cos rot))) (* 0.5 boxH (abs (sin rot))))
        dy (+ (* 0.5 w (abs (sin rot))) (* 0.5 boxH (abs (cos rot)))))
  (list (- (car pt) dx) (- (cadr pt) dy) (+ (car pt) dx) (+ (cadr pt) dy)))

; v89: 40+ vertices: 1.75mm vertices / 1.25mm distancias; tabla 50.
(defun AS:draw-part-annotations (code sheetIndex pts sc layoutName tileRect /
                                  suffix vLay dLay haloLay n i prev next d vmm
                                  hVert hDist oldTab ss metrics fullRect oldDense
                                  vertexIdx edgeIdx mid annIdx)
  (setq suffix (if (< sheetIndex 10) (strcat "0" (itoa sheetIndex)) (itoa sheetIndex))
        vLay (strcat "AUTO_SEC_" code "_VTX_" suffix)
        haloLay (strcat "AUTO_SEC_" code "_VTX_HALO_" suffix)
        dLay (strcat "AUTO_SEC_" code "_DST_" suffix)
        n (length pts) i 0 vmm (AS:table-number-height-mm layoutName (length pts)))
  (setq oldDense *AS_DENSE_ANNOTATIONS* *AS_DENSE_ANNOTATIONS* (>= n 40))
  (if (>= n 40)
    (setq hVert (* 1.75 (/ sc 1000.0)) hDist (* 1.25 (/ sc 1000.0)))
    (setq hVert (if (>= sc 400.0)
                  (* (max 1.80 (* 1.10 vmm)) (/ sc 1000.0))
                  (* (max 1.55 (* 1.05 vmm)) (/ sc 1000.0)))
          hDist (if (>= sc 400.0)
                  (* (max 1.30 (min 1.45 (* 0.70 vmm))) (/ sc 1000.0))
                  (* (max 1.15 (min 1.25 (* 0.72 vmm))) (/ sc 1000.0)))
          hVert (max hVert (* 1.35 hDist))))
  (setq oldTab (getvar "CTAB") metrics (AS:poly-metrics pts)
        fullRect (if metrics (list (nth 0 metrics) (nth 1 metrics) (nth 2 metrics) (nth 3 metrics)) tileRect)
        vertexIdx nil edgeIdx nil)
  (if (null tileRect) (setq tileRect fullRect))
  (while (< i n)
    (if (and (AS:point-in-owned-tile-p (nth i pts) tileRect fullRect)
             (not (member i *AS_ANN_DONE_VERTICES*)))
      (setq vertexIdx (cons i vertexIdx)))
    (setq prev (nth i pts) next (nth (if (= i (1- n)) 0 (1+ i)) pts)
          mid (list (* 0.5 (+ (car prev) (car next))) (* 0.5 (+ (cadr prev) (cadr next)))))
    (if (and (AS:point-in-owned-tile-p mid tileRect fullRect)
             (not (member i *AS_ANN_DONE_EDGES*)))
      (setq edgeIdx (cons i edgeIdx)))
    (setq i (1+ i)))
  (setq vertexIdx (reverse vertexIdx) edgeIdx (reverse edgeIdx)
        *AS_ANN_DONE_VERTICES* (append *AS_ANN_DONE_VERTICES* vertexIdx)
        *AS_ANN_DONE_EDGES* (append *AS_ANN_DONE_EDGES* edgeIdx))
  (setvar "CTAB" "Model")
  (AS:ensure-vertex-bold-style)
  (AS:ensure-layer-ex vLay 7 nil 1)
  (AS:ensure-layer-ex haloLay 7 nil 1)
  (AS:ensure-layer-ex dLay 7 nil 1)
  (AS:clear-layer vLay) (AS:clear-layer haloLay) (AS:clear-layer dLay)
  (setq *AS_ANN_BOXES* (AS:pp-road-label-boxes pts tileRect))
  (foreach annIdx vertexIdx (AS:pp-vertex pts annIdx (1+ annIdx) sc vLay haloLay hVert))
  (foreach annIdx edgeIdx
    (setq prev (nth annIdx pts) next (nth (if (= annIdx (1- n)) 0 (1+ annIdx)) pts)
          d (AS:dist2d prev next))
    (AS:pp-distance prev next d sc dLay pts hDist))
  (setq ss (ssget "_X" (list (cons 8 dLay) '(410 . "Model"))))
  (if ss (command "_.DRAWORDER" ss "" "_F"))
  (setq ss (ssget "_X" (list (cons 8 haloLay) '(410 . "Model"))))
  (if ss (command "_.DRAWORDER" ss "" "_F"))
  (setq ss (ssget "_X" (list (cons 8 vLay) '(410 . "Model"))))
  (if ss (command "_.DRAWORDER" ss "" "_F"))
  (if (>= n 40)
    (princ (strcat "\n[v89 ANOTACIONES] " layoutName " | vertices=" (itoa n)
                   " | altura impresa: vertice=1.75 mm; distancia=1.25 mm.")))
  (princ (strcat "\n[ANOTACIONES PANEL] " layoutName
                 " | vertices=" (itoa (length vertexIdx))
                 " | lados=" (itoa (length edgeIdx)) " | numeracion original conservada."))
  (setq *AS_DENSE_ANNOTATIONS* oldDense)
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (list vLay dLay vmm haloLay))

; Numero de vertices: prioriza ubicaciones libres cercanas y no descarta ninguno.
(defun AS:pp-place-label (pt outAng str h lay haloLay pts markerR /
                           dirs gaps q box chosen best bestScore score gap ang rad)
  (setq dirs (list outAng (+ outAng 0.523599) (- outAng 0.523599)
                   (+ outAng 1.047198) (- outAng 1.047198)
                   (+ outAng 1.570796) (- outAng 1.570796)
                   (+ outAng 2.094395) (- outAng 2.094395)
                   (+ outAng 3.141593))
        gaps '(0.08 0.16 0.25 0.38 0.52) chosen nil best nil bestScore 1e99)
  (foreach gap gaps
    (foreach ang dirs
      (if (null chosen)
        (progn
          (setq rad (+ markerR (* 0.55 h) (* gap h))
                q (list (+ (car pt) (* rad (cos ang))) (+ (cadr pt) (* rad (sin ang))))
                box (AS:pp-text-box q h str 0.0)
                score (AS:pp-overlap-count box *AS_ANN_BOXES* (* 0.08 h)))
          (if (< score bestScore) (setq bestScore score best (list q box h)))
          (if (and (= score 0) (not (AS:pt-in-poly (car q) (cadr q) pts)))
            (setq chosen (list q box h)))))))
  (if (null chosen) (setq chosen best))
  (if chosen
    (progn
      (AS:pp-make-white-halo-text str (car chosen) (caddr chosen) 0.0 haloLay)
      (AS:pp-make-bold-text str (car chosen) (caddr chosen) 0.0 lay 7 1)
      (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*)))
    (progn
      (AS:pp-make-white-halo-text str pt h 0.0 haloLay)
      (AS:pp-make-bold-text str pt h 0.0 lay 7 1))))

; Distancia: busca un emplazamiento cercano al lado; si no cabe >=1mm,
; crea un identificador invisible auditable y la recupera en Dxx.
(defun AS:v90-pp-distance-panel (a b dist sc lay pts annH /
                        dx dy len ux uy nx ny ang h str mid dirs offsets shifts
                        factors fi oi di factor off dir shift hh q box chosen key en minH
                        placeholderOK)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a))
        len (max 1e-9 (sqrt (+ (* dx dx) (* dy dy))))
        ux (/ dx len) uy (/ dy len) nx (- uy) ny ux
        ang (AS:v90-label-angle a b) h annH str (rtos dist 2 2)
        mid (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
        dirs (list (list nx ny) (list (- nx) (- ny)))
        offsets '(0.55 0.68 0.82 0.96)
        shifts (list 0.0 (* 0.05 h) (* -0.05 h))
        factors '(1.0 0.96 0.92 0.88 0.84)
        minH (* *AS_V90_MIN_GENERAL_MM* (/ sc 1000.0))
        chosen nil fi 0 en nil)
  (while (and (< fi (length factors)) (null chosen))
    (setq factor (nth fi factors) hh (* h factor) oi 0)
    (if (>= hh minH)
      (while (and (< oi (length offsets)) (null chosen))
        (setq off (nth oi offsets) di 0)
        (while (and (< di (length dirs)) (null chosen))
          (setq dir (nth di dirs) shift 0)
          (while (and (< shift (length shifts)) (null chosen))
            (setq q (list (+ (car mid) (* (car dir) off hh) (* ux (nth shift shifts)))
                          (+ (cadr mid) (* (cadr dir) off hh) (* uy (nth shift shifts))))
                  box (AS:pp-text-box q hh str ang))
            (if (not (AS:pp-any-overlap-fast-p box *AS_ANN_BOXES* (* 0.04 hh)))
              (setq chosen (list q box hh)))
            (setq shift (1+ shift)))
          (setq di (1+ di)))
        (setq oi (1+ oi))))
    (setq fi (1+ fi)))
  (if chosen
    (progn
      (setq en (AS:pp-make-text str (car chosen) (caddr chosen) ang lay 7 1))
      (if en
        (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*))
        (setq chosen nil))))
  (if (null chosen)
    (progn
      (setq key (AS:v90-distance-key pts a b lay)
            placeholderOK (AS:v90-hidden-placeholder a b dist sc lay annH key))
      (if placeholderOK
        (AS:v90-record-omission pts a b dist lay)
        (princ (strcat "\n[v90 ERROR] No se pudo reservar el lado " key ".")))))
  en)

; v88: FULLPP global se omite en intersecciones multiples; el core separa cada una.

(defun AS:pp-distance (a b dist sc lay pts annH)
  ;; FULLPP no gigante dibuja una capa auxiliar ANOT_DIST que se congela
  ;; en los viewports finales. Mantener ahi el algoritmo v87 evita registrar
  ;; como omitidos lados que luego se anotan correctamente en DST_XX.
  (if (and lay (wcmatch (strcase lay) "*_ANOT_DIST"))
    (AS:pp-distance-v87 a b dist sc lay pts annH)
    (AS:v90-pp-distance-panel a b dist sc lay pts annH))
)

(defun AS:generate-custom-fullpp (code sc polyLay hatchLay vertLay rBox rectLay /
                                  ss n)
  (setq *AS_V90_OMITTED_DISTANCES* nil *AS_V90_RECOVERED_DISTANCES* nil
        *AS_V90_PLACEHOLDER_FAILURES* nil *AS_V90_CREATION_FAILURES* nil
        *AS_V90_DETAIL_OVERLAPS* nil *AS_V90_VP_CHECKS* nil *AS_V90_DETAIL_LAYOUTS* nil
        ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 polyLay) '(410 . "Model")))
        n (if ss (sslength ss) 0))
  (if (and (> n 1) (not *AS_GIANT_MODEL_ONCE*) (not *AS_GIANT_PLAN_FAILED*))
    (progn
      (princ (strcat "\n[v88 MULTI-INTERSECCION] " code
                     " | geometrias independientes=" (itoa n)
                     ". FULLPP global combinado omitido; cada interseccion se configura aparte."))
      (if *AS_DWG_DIAG_ACTIVE*
        (AS:diag-log code "FULLPP_GLOBAL_OMITIDO_MULTIPOLIGONO" 0
          (strcat "POLILINEAS=" (itoa n) ";CONFIGURACION_POR_INTERSECCION")))
      T)
    (AS:diag-call-raise code "FULLPP_PROPIO_TABLA_VERTICES_DISTANCIAS"
      'AS:generate-custom-fullpp-CORE (list code sc polyLay hatchLay vertLay rBox rectLay))))

(defun AS:v90-detail-sheet-name (code page / suffix maxBase)
  (setq suffix (strcat "_D" (if (< page 10) "0" "") (itoa page))
        maxBase (- 31 (strlen suffix)))
  (strcat (substr code 1 (max 1 (min (strlen code) maxBase))) suffix))
(defun AS:v90-detail-layer-name (code page kind / suffix)
  (setq suffix (if (< page 10) (strcat "0" (itoa page)) (itoa page)))
  (strcat "AUTO_SEC_" code "_V90_D" suffix "_" kind))
(defun AS:v90-source-layout (code layerName / pageText pageNo)
  (setq pageText (AS:digits-suffix-before layerName (strlen layerName))
        pageNo (if (/= pageText "") (atoi pageText) 1))
  (if (and (> pageNo 0) (AS:layout-exists-p (AS:sheet-name code pageNo)))
    (AS:sheet-name code pageNo) code))
(defun AS:v90-detail-layer-list (code / out prefix rec nm)
  (setq out nil prefix (strcase (strcat "AUTO_SEC_" code "_V90_D"))
        rec (tblnext "LAYER" T))
  (while rec
    (setq nm (cdr (assoc 2 rec)))
    (if (and nm (= (substr (strcase nm) 1 (strlen prefix)) prefix))
      (setq out (append out (list nm))))
    (setq rec (tblnext "LAYER")))
  out)
(defun AS:v90-delete-old-detail-layouts (code / oldTab layouts nm suffix prefix layers lay)
  (setq oldTab (getvar "CTAB") layouts (layoutlist)
        prefix (strcase (substr code 1 (min (strlen code) 27))))
  (foreach nm layouts
    (setq suffix (strcase (substr nm (max 1 (- (strlen nm) 3)) 4)))
    (if (and (>= (strlen nm) 4)
             (= (substr (strcase nm) 1 (strlen prefix)) prefix)
             (wcmatch suffix "_D[0-9][0-9]"))
      (progn
        (if (= (strcase (getvar "CTAB")) (strcase nm)) (setvar "CTAB" "Model"))
        (command "_.LAYOUT" "_D" nm))))
  (setq layers (AS:v90-detail-layer-list code))
  (foreach lay layers (AS:clear-layer lay))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  T)
(defun AS:v90-map-annotation-layers (code / out tableLay)
  (setq out (AS:panel-annotation-layer-list code)
        tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA"))
  (if (tblsearch "LAYER" tableLay) (setq out (append out (list tableLay))))
  out)
(defun AS:v90-vp-freeze-batched (vpEnt layers / batch batchLen item test result ok)
  ;; Agrupar por longitud del comando (no por numero fijo de capas):
  ;; los nombres AUTO_SEC_* pueden superar 35 caracteres cada uno.
  (setq batch nil batchLen 0 ok T)
  (foreach item layers
    (if (and item (/= item "") (tblsearch "LAYER" item))
      (progn
        (setq test (+ batchLen (strlen item) (if batch 1 0)))
        (if (and batch (> test 160))
          (progn
            (setq result (vl-catch-all-apply 'AS:vp-freeze-layers (list vpEnt batch)))
            (if (vl-catch-all-error-p result) (setq ok nil))
            (setq batch nil batchLen 0)))
        (setq batch (append batch (list item))
              batchLen (+ batchLen (strlen item) (if (> (length batch) 1) 1 0))))))
  (if batch
    (progn
      (setq result (vl-catch-all-apply 'AS:vp-freeze-layers (list vpEnt batch)))
      (if (vl-catch-all-error-p result) (setq ok nil))))
  ok)
(defun AS:v90-thaw-checked (vpEnt layers / res)
  (setq res (vl-catch-all-apply 'AS:vp-thaw-layers (list vpEnt layers)))
  (not (vl-catch-all-error-p res)))
(defun AS:v90-make-detail-circle (pt radius layer / made)
  (setq made (entmake
    (list '(0 . "CIRCLE") '(100 . "AcDbEntity") '(67 . 0) '(410 . "Model")
          (cons 8 layer) '(62 . 6) '(370 . 18) '(100 . "AcDbCircle")
          (cons 10 (list (car pt) (cadr pt) 0.0)) (cons 40 radius))))
  (if made (entlast) nil))
(defun AS:v90-point-seen-p (pt pts / found p)
  (setq found nil)
  (foreach p pts (if (AS:v90-point-equal-p pt p 0.001) (setq found T)))
  found)
(defun AS:v90-edge-adjacent-p (i j n)
  (or (<= (abs (- i j)) 1) (= (abs (- i j)) (1- n))))
(defun AS:v90-group-omissions (/ groups item g other hits members n)
  ;; Une tambien grupos previos cuando un lado omitido hace de puente.
  ;; Asi cada cadena contigua de lados de la misma poligonal genera un Dxx.
  (setq groups nil)
  (foreach item *AS_V90_OMITTED_DISTANCES*
    (setq hits nil n (length (nth 4 item)))
    (foreach g groups
      (if (= (car g) (nth 7 item))
        (foreach other (cadr g)
          (if (AS:v90-edge-adjacent-p (nth 6 item) (nth 6 other) n)
            (if (not (member g hits)) (setq hits (append hits (list g)))))))
    )
    (if hits
      (progn
        (setq members (list item))
        (foreach g hits (setq members (append members (cadr g))))
        (setq groups (vl-remove-if '(lambda (x) (member x hits)) groups)
              members (vl-sort members '(lambda (a b) (< (nth 6 a) (nth 6 b))))
              groups (append groups (list (list (nth 7 item) members)))))
      (setq groups (append groups (list (list (nth 7 item) (list item))))))
  )
  groups)

(defun AS:v90-draw-zone-items (items scale dLay eLay detailLay vpMain center /
                                    item a b dist key dx dy len ux uy nx ny dot mid
                                    ang h q str en rank offset circleR seen pt
                                    dirs offsets shifts off dir shiftMax shift box chosen
                                    best bestScore score oldBoxes oldDense ok madeCount)
  ;; Coloca todas las cotas paralelas y muy cerca de su propio lado.
  ;; Cada posicion se prueba contra las cotas previas y progresivas existentes.
  (setq rank 0 circleR (* *AS_V90_DETAIL_CIRCLE_MM* (/ scale 1000.0))
        h (* *AS_V90_DETAIL_TEXT_MM* (/ scale 1000.0))
        seen nil oldBoxes *AS_ANN_BOXES* oldDense *AS_DENSE_ANNOTATIONS*
        ok T madeCount 0
        *AS_DENSE_ANNOTATIONS* nil
        *AS_ANN_BOXES* (AS:pp-road-label-boxes (nth 4 (car items)) nil))
  (foreach item items
    (setq a (nth 1 item) b (nth 2 item) dist (nth 3 item) key (nth 0 item)
          dx (- (car b) (car a)) dy (- (cadr b) (cadr a))
          len (max 1e-9 (sqrt (+ (* dx dx) (* dy dy))))
          ux (/ dx len) uy (/ dy len) nx (- uy) ny ux
          mid (list (* 0.5 (+ (car a) (car b))) (* 0.5 (+ (cadr a) (cadr b))))
          dot (+ (* (- (car mid) (car center)) nx) (* (- (cadr mid) (cadr center)) ny)))
    (if (< dot 0.0) (setq nx (- nx) ny (- ny)))
    (foreach pt (list a b)
      (if (not (AS:v90-point-seen-p pt seen))
        (progn
          (if (null (AS:v90-make-detail-circle pt circleR eLay))
            (setq *AS_V90_CREATION_FAILURES*
              (append *AS_V90_CREATION_FAILURES* (list (strcat key "_MARCADOR")))))
          (setq seen (append seen (list pt)))))
    )
    (setq str (rtos dist 2 2)
          dirs (list (list nx ny) (list (- nx) (- ny)))
          offsets '(1.15 1.45 1.75 2.05 2.40 2.75)
          shiftMax (min (* 0.28 len) (* 0.28 h (max 1.0 (* 0.68 (strlen str)))))
          shifts (list 0.0 shiftMax (- shiftMax) (* 0.5 shiftMax) (* -0.5 shiftMax))
          chosen nil best nil bestScore 1e99)
    (foreach off offsets
      (foreach dir dirs
        (foreach shift shifts
          (if (null chosen)
            (progn
              (setq q (list (+ (car mid) (* (car dir) off h) (* ux shift))
                            (+ (cadr mid) (* (cadr dir) off h) (* uy shift)))
                    box (AS:pp-text-box q h str (AS:v90-label-angle a b))
                    score (AS:pp-overlap-count box *AS_ANN_BOXES* (* 0.02 h)))
              (if (< score bestScore)
                (setq bestScore score best (list q box)))
              (if (= score 0) (setq chosen (list q box))))))))
    (if (null chosen)
      (progn
        (setq chosen best ok nil
              *AS_V90_DETAIL_OVERLAPS*
                (append *AS_V90_DETAIL_OVERLAPS* (list key)))
        (princ (strcat "\n[v90 ERROR SOLAPE DETALLE] " key
                       " | no existe posicion libre junto al lado."))))
    (if (and chosen
             (setq en (AS:pp-make-text str (car chosen) h (AS:v90-label-angle a b) dLay 7 1))
             (AS:v90-tag-entity en key))
      (progn
        (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*)
              *AS_V90_RECOVERED_DISTANCES*
                (append *AS_V90_RECOVERED_DISTANCES*
                  (list (list key en dLay detailLay vpMain)))
              madeCount (1+ madeCount)))
      (progn
        (setq ok nil
              *AS_V90_CREATION_FAILURES*
                (append *AS_V90_CREATION_FAILURES* (list key)))))
    (setq rank (1+ rank)))
  (setq *AS_ANN_BOXES* oldBoxes *AS_DENSE_ANNOTATIONS* oldDense)
  (and ok (= madeCount (length items)))
)


(defun AS:v90-pick-detail-scale (regionW regionH vpW vpH /
                                 sw sh sReq chosen sc fallback)
  ;; A diferencia de AS:pick-scale, no impone MIN_VENTANA_M=15 m:
  ;; el viewport se acerca al rectangulo real del grupo de lados omitidos.
  (setq sw (/ (* (max 0.25 regionW) 1000.0) (max 1.0 vpW))
        sh (/ (* (max 0.25 regionH) 1000.0) (max 1.0 vpH))
        sReq (max sw sh) chosen nil)
  (foreach sc *ESCALAS_STD*
    (if (and (null chosen) (>= (float sc) sReq))
      (setq chosen (float sc))))
  (if chosen
    chosen
    (progn
      (setq fallback (* 1000.0 (AS:ceil-positive (/ sReq 1000.0))))
      (max fallback (float (car (last *ESCALAS_STD*)))))
  )
)

(defun AS:v90-create-detail-sheet (code sectorRec group pageNo /
                                         items firstItem srcLay detailLay dLay eLay
                                         tableLay oldTab vps vpMain vpUbic vpTabla
                                         ed vpW vpH minX minY maxX maxY pt center
                                         spanW spanH regW regH scale viewH allAnn allDetail
                                         freezeOK thawOK blankOK drawOK tableResult
                                         oldPPTarget oldPPScale)
  (setq items (cadr group) firstItem (car items)
        srcLay (AS:v90-source-layout code (nth 5 firstItem))
        detailLay (AS:v90-detail-sheet-name code pageNo)
        dLay (AS:v90-detail-layer-name code pageNo "DST")
        eLay (AS:v90-detail-layer-name code pageNo "END")
        tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA")
        oldTab (getvar "CTAB")
        oldPPTarget *AS_PP_TARGET_LAYOUT*
        oldPPScale *AS_PP_MAP_SCALE*
        minX (car (nth 1 firstItem)) maxX (car (nth 1 firstItem))
        minY (cadr (nth 1 firstItem)) maxY (cadr (nth 1 firstItem))
        freezeOK T thawOK T blankOK T drawOK nil)
  (foreach item items
    (foreach pt (list (nth 1 item) (nth 2 item))
      (setq minX (min minX (car pt)) maxX (max maxX (car pt))
            minY (min minY (cadr pt)) maxY (max maxY (cadr pt)))))
  (setq center (list (* 0.5 (+ minX maxX)) (* 0.5 (+ minY maxY)))
        spanW (max 0.25 (- maxX minX)) spanH (max 0.25 (- maxY minY))
        regW (* 1.45 spanW) regH (* 1.45 spanH))
  (if (AS:layout-exists-p srcLay)
    (progn
      (setvar "CTAB" srcLay)
      (command "_.LAYOUT" "_C" srcLay detailLay)
      (if (AS:layout-exists-p detailLay)
        (progn
          (setvar "CTAB" detailLay) (command "_.PSPACE")
          (setq vps (AS:find-vps detailLay)
                vpMain (nth 0 vps) vpUbic (nth 1 vps) vpTabla (nth 2 vps)
                ed (if vpMain (entget vpMain) nil)
                vpW (if ed (cdr (assoc 40 ed)) 0.0)
                vpH (if ed (cdr (assoc 41 ed)) 0.0))
          (if (and vpMain (> vpW 0.0) (> vpH 0.0))
            (progn
              (setq scale (AS:v90-pick-detail-scale regW regH vpW vpH)
                    viewH (* vpH (/ scale 1000.0))
                    allAnn (AS:v90-map-annotation-layers code)
                    allDetail (append (AS:v90-detail-layer-list code) (list dLay eLay)))
              (AS:ensure-layer-ex dLay 7 nil 1)
              (AS:ensure-layer-ex eLay 6 nil 1)
              (AS:clear-layer dLay) (AS:clear-layer eLay)
              (setq freezeOK (AS:v90-vp-freeze-batched vpMain allAnn))
              (if (not (AS:v90-vp-freeze-batched vpMain allDetail)) (setq freezeOK nil))
              (setq thawOK (AS:v90-thaw-checked vpMain (list dLay eLay)))
              (if vpUbic
                (progn
                  (if (not (AS:v90-vp-freeze-batched vpUbic allAnn)) (setq freezeOK nil))
                  (if (not (AS:v90-vp-freeze-batched vpUbic allDetail)) (setq freezeOK nil))))
              (if vpTabla
                (progn
                  (setq tableResult (vl-catch-all-apply 'AS:pp-blank-table-viewport (list vpTabla)))
                  (if (vl-catch-all-error-p tableResult) (setq blankOK nil))))
              (if (tblsearch "LAYER" tableLay)
                (progn
                  (AS:clear-layer-on-layout tableLay detailLay)
                  (if (ssget "_X" (list (cons 8 tableLay) (cons 410 detailLay)))
                    (setq blankOK nil))))
              (if (and freezeOK thawOK blankOK)
                (progn
                  (AS:set-vp-view vpMain (car center) (cadr center) viewH 'KEEP)
                  (setvar "CTAB" "Model")
                  (setq *AS_PP_TARGET_LAYOUT* nil *AS_PP_MAP_SCALE* 1.0)
                  (setq drawOK (AS:v90-draw-zone-items items scale dLay eLay detailLay vpMain center))
                  (setq *AS_PP_TARGET_LAYOUT* oldPPTarget *AS_PP_MAP_SCALE* oldPPScale)
                  (setvar "CTAB" detailLay) (command "_.PSPACE")
                  (if drawOK
                    (progn
                      (AS:update-loose-texts detailLay sectorRec scale)
                      (if vpUbic (AS:draw-ubic-scale-label detailLay vpUbic))
                      (AS:mask-layout-scale-texts detailLay)
                      (setq *AS_V90_VP_CHECKS*
                        (append *AS_V90_VP_CHECKS* (list (list detailLay dLay vpMain T))))
                      (princ (strcat "\n[v90 ZONA Dxx OK] " detailLay
                                     " | lados=" (itoa (length items))
                                     " | escala=1/" (AS:fmt-scale scale)))))
                    (princ (strcat "\n[v90 ERROR] No se dibujaron todos los lados en " detailLay ".")))
                (princ (strcat "\n[v90 ERROR AISLAMIENTO] " detailLay
                               " | freeze=" (if freezeOK "OK" "FALLO")
                               " | thaw=" (if thawOK "OK" "FALLO")
                               " | tabla=" (if blankOK "OK" "FALLO") ".")))
            (princ (strcat "\n[v90 ERROR] Viewport principal invalido en " detailLay "."))))
        (princ (strcat "\n[v90 ERROR] No se pudo clonar " srcLay " -> " detailLay ".")))))
    (princ (strcat "\n[v90 ERROR] No existe layout fuente " srcLay ".")))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (and (AS:layout-exists-p detailLay) drawOK))

(defun AS:v90-layer-printable-p (layerName / ed flags color plot)
  (setq ed (tblsearch "LAYER" layerName)
        flags (if ed (cdr (assoc 70 ed)) 0)
        color (if ed (cdr (assoc 62 ed)) 7)
        plot (if ed (cdr (assoc 290 ed)) 1))
  (and ed (= 0 (logand flags 1)) (> color 0) (/= plot 0)))
(defun AS:v90-text-box-in-vp-p (en vpEnt / ed pt h ang str box bounds)
  ;; Usar el centro WCS real: DXF 12 es el centro en DCS y DXF 17 el target.
  ;; AS:vp-model-bounds ya combina ambos, altura, proporcion y giro del viewport.
  (setq ed (if en (entget en) nil)
        pt (if ed (cdr (assoc 10 ed)) nil)
        h (if ed (cdr (assoc 40 ed)) 0.0)
        ang (if ed (cdr (assoc 50 ed)) 0.0)
        str (if ed (cdr (assoc 1 ed)) "")
        bounds (if vpEnt (AS:vp-model-bounds vpEnt) nil))
  (if (and pt bounds (> h 0.0))
    (progn
      (setq box (AS:pp-text-box pt h str ang))
      (and (>= (nth 0 box) (nth 0 bounds))
           (>= (nth 1 box) (nth 1 bounds))
           (<= (nth 2 box) (nth 2 bounds))
           (<= (nth 3 box) (nth 3 bounds))))
    nil)
)
(defun AS:v90-app-key (en app / ed xdata appData xitem)
  (setq ed (if en (entget en (list app)) nil)
        xdata (if ed (assoc -3 ed) nil)
        appData (if xdata (assoc app (cdr xdata)) nil)
        xitem (if appData (assoc 1000 (cdr appData)) nil))
  (if xitem (cdr xitem) nil))
(defun AS:v90-verify-detail-recovery (sheetLayouts / item key ss i n en phCount dtCount
                                          phEnt dtEnt recovered layer layoutName vpEnt expected
                                          vpOk phEd dtEd ok r v)
  (setq ok (and (null *AS_V90_PLACEHOLDER_FAILURES*) (null *AS_V90_CREATION_FAILURES*)
                (null *AS_V90_DETAIL_OVERLAPS*)
                (= (length *AS_V90_RECOVERED_DISTANCES*) (length *AS_V90_OMITTED_DISTANCES*)))
        ss (ssget "_X" (list '(0 . "TEXT") '(410 . "Model")))
        n (if ss (sslength ss) 0))
  (foreach item *AS_V90_OMITTED_DISTANCES*
    (setq key (nth 0 item) phCount 0 dtCount 0 phEnt nil dtEnt nil recovered nil
          expected (rtos (nth 3 item) 2 2))
    (setq i 0)
    (while (< i n)
      (setq en (ssname ss i))
      (if (= (AS:v90-app-key en *AS_V90_PLACEHOLDER_APP*) key)
        (setq phCount (1+ phCount) phEnt en))
      (if (= (AS:v90-app-key en *AS_V90_DETAIL_PREFIX*) key)
        (setq dtCount (1+ dtCount) dtEnt en))
      (setq i (1+ i)))
    (foreach r *AS_V90_RECOVERED_DISTANCES* (if (= (car r) key) (setq recovered r)))
    (if recovered
      (setq layer (nth 2 recovered) layoutName (nth 3 recovered) vpEnt (nth 4 recovered))
      (setq layer nil layoutName nil vpEnt nil))
    (setq phEd (if phEnt (entget phEnt) nil) dtEd (if dtEnt (entget dtEnt) nil) vpOk nil)
    (foreach v *AS_V90_VP_CHECKS*
      (if (and layoutName (= (strcase (car v)) (strcase layoutName))
               (= (strcase (cadr v)) (strcase layer)) (cadddr v))
        (setq vpOk T)))
    (if (not
          (and (= phCount 1) (= dtCount 1) recovered
               phEd (= (cdr (assoc 60 phEd)) 1)
               (= (cdr (assoc 1 phEd)) expected)
               (= (strcase (cdr (assoc 8 phEd))) (strcase (nth 5 item)))
               (= (strcase (cdr (assoc 410 phEd))) "MODEL")
               dtEd (= (cdr (assoc 0 dtEd)) "TEXT")
               (= (cdr (assoc 1 dtEd)) expected)
               (= (strcase (cdr (assoc 8 dtEd))) (strcase layer))
               (= (strcase (cdr (assoc 410 dtEd))) "MODEL")
               (AS:layout-exists-p layoutName) (member layoutName sheetLayouts)
               (AS:v90-layer-printable-p layer) (AS:v90-text-box-in-vp-p dtEnt vpEnt)
               vpOk))
      (progn
        (setq ok nil)
        (princ (strcat "\n[v90 ERROR AUDITORIA] " key
                       " | placeholder=" (itoa phCount) " | detalle=" (itoa dtCount)
                       " | viewport/capa/impresion no verificados.")))))
  (if ok
    (princ (strcat "\n[v90 AUDITORIA 100% OK] Lados omitidos="
                   (itoa (length *AS_V90_OMITTED_DISTANCES*))
                   " | recuperados=" (itoa (length *AS_V90_RECOVERED_DISTANCES*))
                   " | faltantes=0 | duplicados=0 | dentro de viewport=SI."))
    (princ "\n[v90 ERROR AUDITORIA] Exportacion bloqueada: lados sin recuperar o no imprimibles."))
  ok)


(defun AS:v90-detail-vp-isolation-p (vpEnt code dLay eLay /
                                      frozen expected own missing visibleBad lay up)
  ;; Audita el override real de capas del viewport, no solo que VPLAYER no lanzara error.
  (setq frozen (mapcar 'strcase (AS:vp-frozen-layer-names vpEnt))
        own (mapcar 'strcase (list dLay eLay))
        expected (append (AS:v90-map-annotation-layers code)
                         (AS:v90-detail-layer-list code))
        missing nil visibleBad nil)
  (foreach lay expected
    (setq up (strcase lay))
    (if (and (tblsearch "LAYER" lay)
             (not (member up own))
             (not (member up frozen)))
      (setq missing (cons lay missing))))
  (foreach lay (list dLay eLay)
    (if (or (not (tblsearch "LAYER" lay))
            (not (AS:v90-layer-printable-p lay))
            (member (strcase lay) frozen))
      (setq visibleBad (cons lay visibleBad))))
  (and (null missing) (null visibleBad))
)

(defun AS:v90-create-details (code sectorRec sheetLayouts /
                                  ok groups group i names nm vps vpMain vpUbic
                                  layers dLay eLay status oldTab)
  (setq oldTab (getvar "CTAB") ok T groups nil names nil i 1)
  (AS:v90-delete-old-detail-layouts code)
  (setq groups (AS:v90-group-omissions))
  (if (> (length groups) 99) (setq ok nil))
  (foreach group groups
    (if ok
      (if (AS:v90-create-detail-sheet code sectorRec group i)
        (setq names (append names (list (AS:v90-detail-sheet-name code i))))
        (setq ok nil)))
    (setq i (1+ i)))
  (setq layers (AS:v90-detail-layer-list code))
  ;; Las hojas generales nunca deben mostrar anotaciones de detalle.
  (foreach nm sheetLayouts
    (if (not (AS:is-table-sheet nm))
      (progn
        (setvar "CTAB" nm) (command "_.PSPACE")
        (setq vps (AS:find-vps nm) vpMain (nth 0 vps) vpUbic (nth 1 vps))
        (if (or (null vpMain) (not (AS:v90-vp-freeze-batched vpMain layers)))
          (setq ok nil))
        (if (and vpUbic (not (AS:v90-vp-freeze-batched vpUbic layers)))
          (setq ok nil)))))
  ;; En cada Dxx, todas las demas capas de anotacion quedan congeladas.
  (setq i 1)
  (foreach nm names
    (setvar "CTAB" nm) (command "_.PSPACE")
    (setq vps (AS:find-vps nm) vpMain (nth 0 vps) vpUbic (nth 1 vps)
          dLay (AS:v90-detail-layer-name code i "DST")
          eLay (AS:v90-detail-layer-name code i "END") status T)
    (if (or (null vpMain)
            (not (AS:v90-vp-freeze-batched vpMain (AS:v90-map-annotation-layers code)))
            (not (AS:v90-vp-freeze-batched vpMain layers))
            (not (AS:v90-thaw-checked vpMain (list dLay eLay))))
      (setq status nil))
    (if (and vpUbic (not (AS:v90-vp-freeze-batched vpUbic layers)))
      (setq status nil))
    (if (and status (not (AS:v90-detail-vp-isolation-p vpMain code dLay eLay)))
      (setq status nil))
    (if (not status) (setq ok nil))
    (setq *AS_V90_VP_CHECKS*
      (vl-remove-if '(lambda (v) (= (strcase (car v)) (strcase nm))) *AS_V90_VP_CHECKS*))
    (setq *AS_V90_VP_CHECKS*
      (append *AS_V90_VP_CHECKS* (list (list nm dLay vpMain status))))
    (setq i (1+ i)))
  (if (not (AS:v90-verify-detail-recovery (append sheetLayouts names)))
    (setq ok nil))
  ;; No dejar AutoCAD situado en la ultima lamina Dxx al volver a AUTO_TODO.
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (if (and ok names)
    (progn
      (setq *AS_V90_DETAIL_LAYOUTS* names)
      (princ (strcat "\n[v90 DETALLES] Zonas=" (itoa (length names))
                     " | lados recuperados=" (itoa (length *AS_V90_OMITTED_DISTANCES*))
                     " | Dxx agregados a PDF y DWG."))
      (append sheetLayouts names))
    (if (and ok (null names))
      (progn (setq *AS_V90_DETAIL_LAYOUTS* nil) sheetLayouts)
      nil))
)

(defun AS:configure-split-layouts (code rec pBox polyLay hatchLay vertLay scaleDenom /
                                   sheetLayouts)
  (setq sheetLayouts
    (AS:diag-call-raise code "CONFIGURAR_LAMINAS_VIEWPORTS_Y_CONTENIDOS"
      'AS:configure-split-layouts-CORE (list code rec pBox polyLay hatchLay vertLay scaleDenom)))
  (if sheetLayouts (AS:v90-create-details code rec sheetLayouts) nil))

(defun AS:v90-detail-layout-p (layoutName)
  (and *AS_V90_DETAIL_LAYOUTS*
       (member (strcase layoutName) (mapcar 'strcase *AS_V90_DETAIL_LAYOUTS*)))
)

(princ "\n[v93 BASE] REGAPP + hash UTM; funciones Dxx reemplazadas por v94.")
(princ)


;; ===== v94: correccion del flujo de hojas de detalle Dxx =====

(defun AS:v90-draw-zone-items (items scale dLay eLay detailLay vpMain center /
  item a b dist key dx dy len ux uy nx ny dot mid h q str en circleR seen pt
  dirs offsets shifts off dir shiftMax shift box chosen best bestScore score
  oldBoxes oldDense ok madeCount vpBounds inside)
  (setq circleR (* *AS_V90_DETAIL_CIRCLE_MM* (/ scale 1000.0))
        h (* *AS_V90_DETAIL_TEXT_MM* (/ scale 1000.0))
        seen nil oldBoxes *AS_ANN_BOXES* oldDense *AS_DENSE_ANNOTATIONS*
        ok T madeCount 0 *AS_DENSE_ANNOTATIONS* nil
        vpBounds (if vpMain (AS:vp-model-bounds vpMain) nil)
        *AS_ANN_BOXES* (AS:pp-road-label-boxes (nth 4 (car items)) nil))
  (foreach item items
    (setq a (nth 1 item) b (nth 2 item) dist (nth 3 item) key (nth 0 item)
          dx (- (car b) (car a)) dy (- (cadr b) (cadr a))
          len (max 1e-9 (sqrt (+ (* dx dx) (* dy dy))))
          ux (/ dx len) uy (/ dy len) nx (- uy) ny ux
          mid (list (* 0.5 (+ (car a) (car b)))
                    (* 0.5 (+ (cadr a) (cadr b))))
          dot (+ (* (- (car mid) (car center)) nx)
                 (* (- (cadr mid) (cadr center)) ny)))
    (if (< dot 0.0) (setq nx (- nx) ny (- ny)))
    (foreach pt (list a b)
      (if (not (AS:v90-point-seen-p pt seen))
        (progn
          (if (null (AS:v90-make-detail-circle pt circleR eLay))
            (setq *AS_V90_CREATION_FAILURES*
              (append *AS_V90_CREATION_FAILURES* (list (strcat key "_MARCADOR")))))
          (setq seen (append seen (list pt))))))
    (setq str (rtos dist 2 2)
          dirs (list (list nx ny) (list (- nx) (- ny)))
          offsets '(1.15 1.45 1.75 2.05 2.40 2.75 3.25 3.75 4.50 5.50 7.00 9.00 11.00 13.00)
          shiftMax (min (* 0.42 len) (* 1.00 h (max 1.0 (* 0.68 (strlen str)))))
          shifts (list 0.0 shiftMax (- shiftMax)
                       (* 0.5 shiftMax) (* -0.5 shiftMax)
                       (* 0.25 shiftMax) (* -0.25 shiftMax))
          chosen nil best nil bestScore 1e99)
    (foreach off offsets
      (foreach dir dirs
        (foreach shift shifts
          (if (null chosen)
            (progn
              (setq q (list (+ (car mid) (* (car dir) off h) (* ux shift))
                            (+ (cadr mid) (* (cadr dir) off h) (* uy shift)))
                    box (AS:pp-text-box q h str (AS:v90-label-angle a b))
                    inside (and vpBounds
                                (>= (nth 0 box) (nth 0 vpBounds))
                                (>= (nth 1 box) (nth 1 vpBounds))
                                (<= (nth 2 box) (nth 2 vpBounds))
                                (<= (nth 3 box) (nth 3 vpBounds))))
              (if inside
                (progn
                  (setq score (AS:pp-overlap-count box *AS_ANN_BOXES* (* 0.02 h)))
                  (if (< score bestScore)
                    (setq bestScore score best (list q box)))
                  (if (= score 0) (setq chosen (list q box))))))))))
    (if (null chosen)
      (if best
        (progn
          (setq chosen best ok nil
                *AS_V90_DETAIL_OVERLAPS*
                  (append *AS_V90_DETAIL_OVERLAPS* (list key)))
          (princ (strcat "\n[v94 SOLAPE Dxx] " key
                         " | colisiones=" (itoa bestScore)
                         " | cota creada, pendiente de reubicacion.")))
        (progn
          (setq ok nil
                *AS_V90_CREATION_FAILURES*
                  (append *AS_V90_CREATION_FAILURES* (list key)))
          (princ (strcat "\n[v94 SIN POSICION Dxx] " key
                         " | no hay caja completa dentro del viewport.")))))
    (if (and chosen
             (setq en (AS:pp-make-text str (car chosen) h
                                       (AS:v90-label-angle a b) dLay 7 1))
             (AS:v90-tag-entity en key))
      (progn
        (setq *AS_ANN_BOXES* (cons (cadr chosen) *AS_ANN_BOXES*)
              *AS_V90_RECOVERED_DISTANCES*
                (append *AS_V90_RECOVERED_DISTANCES*
                  (list (list key en dLay detailLay vpMain)))
              madeCount (1+ madeCount)))
      (progn
        (setq ok nil
              *AS_V90_CREATION_FAILURES*
                (append *AS_V90_CREATION_FAILURES* (list key)))))
  )
  (setq *AS_ANN_BOXES* oldBoxes *AS_DENSE_ANNOTATIONS* oldDense)
  (and ok (= madeCount (length items)))
)


(defun AS:v90-create-detail-sheet (code sectorRec group pageNo /
  items firstItem srcLay detailLay dLay eLay tableLay oldTab vps vpMain vpUbic vpTabla
  ed vpW vpH pt center minX minY maxX maxY regW regH scale viewH allAnn allDetail
  freezeOK thawOK blankOK drawOK tableResult oldPPTarget oldPPScale pageReady)
  (setq items (cadr group) firstItem (car items)
        srcLay (AS:v90-source-layout code (nth 5 firstItem))
        detailLay (AS:v90-detail-sheet-name code pageNo)
        dLay (AS:v90-detail-layer-name code pageNo "DST")
        eLay (AS:v90-detail-layer-name code pageNo "END")
        tableLay (strcat "AUTO_SEC_" code "_ANOT_TABLA")
        oldTab (getvar "CTAB")
        oldPPTarget *AS_PP_TARGET_LAYOUT* oldPPScale *AS_PP_MAP_SCALE*
        minX (car (nth 1 firstItem)) maxX (car (nth 1 firstItem))
        minY (cadr (nth 1 firstItem)) maxY (cadr (nth 1 firstItem))
        freezeOK T thawOK T blankOK T drawOK nil pageReady nil)
  (foreach item items
    (foreach pt (list (nth 1 item) (nth 2 item))
      (setq minX (min minX (car pt)) maxX (max maxX (car pt))
            minY (min minY (cadr pt)) maxY (max maxY (cadr pt)))))
  (setq center (list (* 0.5 (+ minX maxX)) (* 0.5 (+ minY maxY)))
        regW (* 1.45 (max 0.25 (- maxX minX)))
        regH (* 1.45 (max 0.25 (- maxY minY))))
  (if (not (AS:layout-exists-p srcLay))
    (princ (strcat "\n[v94 ERROR Dxx FUENTE] No existe layout " srcLay "."))
    (progn
      (setvar "CTAB" srcLay)
      (command "_.LAYOUT" "_C" srcLay detailLay)
      (if (not (AS:layout-exists-p detailLay))
        (princ (strcat "\n[v94 ERROR Dxx CLON] No se pudo crear " detailLay
                       " desde " srcLay "."))
        (progn
          (setvar "CTAB" detailLay)
          (command "_.PSPACE")
          (setq vps (AS:find-vps detailLay)
                vpMain (nth 0 vps) vpUbic (nth 1 vps) vpTabla (nth 2 vps)
                ed (if vpMain (entget vpMain) nil)
                vpW (if ed (cdr (assoc 40 ed)) 0.0)
                vpH (if ed (cdr (assoc 41 ed)) 0.0))
          (if (not (and vpMain (> vpW 0.0) (> vpH 0.0)))
            (princ (strcat "\n[v94 ERROR Dxx VP] " detailLay
                           " | viewport principal no encontrado o sin dimensiones."))
            (progn
              (setq scale (AS:v90-pick-detail-scale regW regH vpW vpH)
                    viewH (* vpH (/ scale 1000.0))
                    allAnn (AS:v90-map-annotation-layers code)
                    allDetail (append (AS:v90-detail-layer-list code) (list dLay eLay)))
              (AS:ensure-layer-ex dLay 7 nil 1)
              (AS:ensure-layer-ex eLay 6 nil 1)
              (AS:clear-layer dLay)
              (AS:clear-layer eLay)
              (setq freezeOK (AS:v90-vp-freeze-batched vpMain allAnn))
              (if (not (AS:v90-vp-freeze-batched vpMain allDetail))
                (setq freezeOK nil))
              (setq thawOK (AS:v90-thaw-checked vpMain (list dLay eLay)))
              (if vpUbic
                (progn
                  (if (not (AS:v90-vp-freeze-batched vpUbic allAnn))
                    (setq freezeOK nil))
                  (if (not (AS:v90-vp-freeze-batched vpUbic allDetail))
                    (setq freezeOK nil))))
              (if vpTabla
                (progn
                  (setq tableResult
                    (vl-catch-all-apply 'AS:pp-blank-table-viewport (list vpTabla)))
                  (if (or (vl-catch-all-error-p tableResult) (not tableResult))
                    (setq blankOK nil))))
              (if (tblsearch "LAYER" tableLay)
                (progn
                  (AS:clear-layer-on-layout tableLay detailLay)
                  (if (ssget "_X" (list (cons 8 tableLay) (cons 410 detailLay)))
                    (setq blankOK nil))))
              (if (and freezeOK thawOK blankOK)
                (progn
                  (AS:set-vp-view vpMain (car center) (cadr center) viewH 'KEEP)
                  (setvar "CTAB" "Model")
                  (setq *AS_PP_TARGET_LAYOUT* nil *AS_PP_MAP_SCALE* 1.0)
                  (setq drawOK
                    (AS:v90-draw-zone-items items scale dLay eLay detailLay vpMain center))
                  (setq *AS_PP_TARGET_LAYOUT* oldPPTarget
                        *AS_PP_MAP_SCALE* oldPPScale)
                  (setvar "CTAB" detailLay)
                  (command "_.PSPACE")
                  (AS:update-loose-texts detailLay sectorRec scale)
                  (if vpUbic (AS:draw-ubic-scale-label detailLay vpUbic))
                  (AS:mask-layout-scale-texts detailLay)
                  (setq *AS_V90_VP_CHECKS*
                    (vl-remove-if
                      '(lambda (v) (= (strcase (car v)) (strcase detailLay)))
                      *AS_V90_VP_CHECKS*))
                  (setq *AS_V90_VP_CHECKS*
                    (append *AS_V90_VP_CHECKS* (list (list detailLay dLay vpMain T))))
                  (setq pageReady T)
                  (if drawOK
                    (princ (strcat "\n[v94 ZONA Dxx OK] " detailLay
                                   " | lados=" (itoa (length items))
                                   " | escala=1/" (AS:fmt-scale scale)))
                    (princ (strcat "\n[v94 ZONA Dxx INCOMPLETA] " detailLay
                                   " | lados=" (itoa (length items))
                                   " | solapes=" (itoa (length *AS_V90_DETAIL_OVERLAPS*))
                                   " | hoja conservada para auditoria."))))
                (princ (strcat "\n[v94 ERROR Dxx AISLAMIENTO] " detailLay
                               " | freeze=" (if freezeOK "OK" "FALLO")
                               " | thaw=" (if thawOK "OK" "FALLO")
                               " | tabla=" (if blankOK "OK" "FALLO") ".")))))
        )
      )
    )
  )
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (and pageReady drawOK)
)


(defun AS:v90-create-details (code sectorRec sheetLayouts /
  ok groups group i names nm vps vpMain vpUbic layers dLay eLay status oldTab pageOK pageNo)
  (setq oldTab (getvar "CTAB") ok T groups nil names nil i 1)
  (AS:v90-delete-old-detail-layouts code)
  (setq groups (AS:v90-group-omissions))
  (if (> (length groups) 99)
    (progn (setq ok nil)
           (princ "\n[v94 Dxx] Se supero el limite de 99 hojas de detalle.")))
  ;; No detenerse en el primer grupo con solapes. Se conservan todas las hojas
  ;; existentes para que la auditoria revise todos los lados pendientes.
  (foreach group groups
    (if (<= i 99)
      (progn
        (setq nm (AS:v90-detail-sheet-name code i)
              pageOK (AS:v90-create-detail-sheet code sectorRec group i))
        (if (AS:layout-exists-p nm)
          (setq names (append names (list nm)))
          (setq ok nil))
        (if (not pageOK) (setq ok nil))))
    (setq i (1+ i)))
  (setq layers (AS:v90-detail-layer-list code))
  (foreach nm sheetLayouts
    (if (not (AS:is-table-sheet nm))
      (progn
        (setvar "CTAB" nm)
        (command "_.PSPACE")
        (setq vps (AS:find-vps nm)
              vpMain (nth 0 vps) vpUbic (nth 1 vps))
        (if (or (null vpMain)
                (not (AS:v90-vp-freeze-batched vpMain layers)))
          (setq ok nil))
        (if (and vpUbic
                 (not (AS:v90-vp-freeze-batched vpUbic layers)))
          (setq ok nil)))))
  ;; El numero de pagina se toma del sufijo Dxx, no del contador del bucle.
  (foreach nm names
    (setq pageNo (atoi (substr nm (max 1 (- (strlen nm) 1)) 2))
          dLay (AS:v90-detail-layer-name code pageNo "DST")
          eLay (AS:v90-detail-layer-name code pageNo "END")
          status T)
    (setvar "CTAB" nm)
    (command "_.PSPACE")
    (setq vps (AS:find-vps nm)
          vpMain (nth 0 vps) vpUbic (nth 1 vps))
    (if (or (null vpMain)
            (not (AS:v90-vp-freeze-batched vpMain (AS:v90-map-annotation-layers code)))
            (not (AS:v90-vp-freeze-batched vpMain layers))
            (not (AS:v90-thaw-checked vpMain (list dLay eLay))))
      (setq status nil))
    (if (and vpUbic
             (not (AS:v90-vp-freeze-batched vpUbic layers)))
      (setq status nil))
    (if (and status
             (not (AS:v90-detail-vp-isolation-p vpMain code dLay eLay)))
      (setq status nil))
    (if (not status) (setq ok nil))
    (setq *AS_V90_VP_CHECKS*
      (vl-remove-if
        '(lambda (v) (= (strcase (car v)) (strcase nm)))
        *AS_V90_VP_CHECKS*))
    (setq *AS_V90_VP_CHECKS*
      (append *AS_V90_VP_CHECKS* (list (list nm dLay vpMain status)))))
  (if (not (AS:v90-verify-detail-recovery (append sheetLayouts names)))
    (setq ok nil))
  (if (AS:layout-exists-p oldTab) (setvar "CTAB" oldTab))
  (if (and ok names)
    (progn
      (setq *AS_V90_DETAIL_LAYOUTS* names)
      (princ (strcat "\n[v94 DETALLES] Hojas=" (itoa (length names))
                     " | lados omitidos=" (itoa (length *AS_V90_OMITTED_DISTANCES*))
                     " | recuperados=" (itoa (length *AS_V90_RECOVERED_DISTANCES*))))
      (append sheetLayouts names))
    (if (and ok (null names))
      (progn (setq *AS_V90_DETAIL_LAYOUTS* nil) sheetLayouts)
      (progn (setq *AS_V90_DETAIL_LAYOUTS* names) nil)))
)


(defun AS:v90-verify-detail-recovery (sheetLayouts /
  item key ss i n en phCount dtCount phEnt dtEnt recovered layer layoutName vpEnt
  expected vpOk phEd dtEd ok r v pageExists pageListed layerOK insideOK placeholderOK detailOK)
  (setq ok
        (and (null *AS_V90_PLACEHOLDER_FAILURES*)
             (null *AS_V90_CREATION_FAILURES*)
             (null *AS_V90_DETAIL_OVERLAPS*)
             (= (length *AS_V90_RECOVERED_DISTANCES*)
                (length *AS_V90_OMITTED_DISTANCES*)))
        ss (ssget "_X" (list '(0 . "TEXT") '(410 . "Model")))
        n (if ss (sslength ss) 0))
  (foreach item *AS_V90_OMITTED_DISTANCES*
    (setq key (nth 0 item) phCount 0 dtCount 0 phEnt nil dtEnt nil recovered nil
          expected (rtos (nth 3 item) 2 2))
    (setq i 0)
    (while (< i n)
      (setq en (ssname ss i))
      (if (= (AS:v90-app-key en *AS_V90_PLACEHOLDER_APP*) key)
        (setq phCount (1+ phCount) phEnt en))
      (if (= (AS:v90-app-key en *AS_V90_DETAIL_PREFIX*) key)
        (setq dtCount (1+ dtCount) dtEnt en))
      (setq i (1+ i)))
    (foreach r *AS_V90_RECOVERED_DISTANCES*
      (if (= (car r) key) (setq recovered r)))
    (if recovered
      (setq layer (nth 2 recovered) layoutName (nth 3 recovered)
            vpEnt (nth 4 recovered))
      (setq layer nil layoutName nil vpEnt nil))
    (setq phEd (if phEnt (entget phEnt) nil)
          dtEd (if dtEnt (entget dtEnt) nil)
          vpOk nil
          pageExists (and layoutName (AS:layout-exists-p layoutName))
          pageListed (and layoutName
                          (member (strcase layoutName)
                                  (mapcar 'strcase sheetLayouts)))
          layerOK (and layer (AS:v90-layer-printable-p layer))
          insideOK (and dtEnt vpEnt (AS:v90-text-box-in-vp-p dtEnt vpEnt))
          placeholderOK
            (and phEd (= (cdr (assoc 60 phEd)) 1)
                 (= (cdr (assoc 1 phEd)) expected)
                 (= (strcase (cdr (assoc 8 phEd))) (strcase (nth 5 item)))
                 (= (strcase (cdr (assoc 410 phEd))) "MODEL"))
          detailOK
            (and dtEd (= (cdr (assoc 0 dtEd)) "TEXT")
                 (= (cdr (assoc 1 dtEd)) expected)
                 layer (= (strcase (cdr (assoc 8 dtEd))) (strcase layer))
                 (= (strcase (cdr (assoc 410 dtEd))) "MODEL")))
    (foreach v *AS_V90_VP_CHECKS*
      (if (and layoutName
               (= (strcase (car v)) (strcase layoutName))
               layer (= (strcase (cadr v)) (strcase layer))
               (cadddr v))
        (setq vpOk T)))
    (if (not
          (and (= phCount 1) (= dtCount 1) recovered
               placeholderOK detailOK pageExists pageListed layerOK insideOK vpOk))
      (progn
        (setq ok nil)
        (princ
          (strcat "\n[v94 ERROR AUDITORIA] " key
                  " | placeholder=" (itoa phCount)
                  " | detalle=" (itoa dtCount)
                  " | hoja=" (if pageExists "SI" "NO")
                  " | incluida=" (if pageListed "SI" "NO")
                  " | capa_plot=" (if layerOK "SI" "NO")
                  " | dentro_VP=" (if insideOK "SI" "NO")
                  " | viewport_aislado=" (if vpOk "SI" "NO")
                  " | xdata/texto=" (if (and placeholderOK detailOK) "OK" "FALLO")
                  ".")))))
  (if ok
    (princ (strcat "\n[v94 AUDITORIA 100% OK] Lados omitidos="
                   (itoa (length *AS_V90_OMITTED_DISTANCES*))
                   " | recuperados=" (itoa (length *AS_V90_RECOVERED_DISTANCES*))
                   " | faltantes=0 | duplicados=0 | dentro de viewport=SI."))
    (princ "\n[v94 ERROR AUDITORIA] Exportacion bloqueada: lados sin recuperar o no imprimibles."))
  ok)

(princ "\n[v94 STANDALONE] REGAPP + hash UTM + Dxx completo, busqueda ampliada y auditoria explicita.")
(princ)
