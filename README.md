# msi
En bashrc está los comandos 'eco' y 'performance'.

Al ejecutar 'eco' el procesador se limita al 40% de su potencia y se dejan activos 2 cores y 4 threads.

Al ejecutar 'performance' el procesador actuará a toda su potencia.


Para activar o desactivar la GPU dedicada, instalamos 'envycontrol':

Solo gráfica intel:

sudo envycontrol -s integrated


Para activar ambas(por defecto):

sudo envycontrol -s hybrid --rtd3


