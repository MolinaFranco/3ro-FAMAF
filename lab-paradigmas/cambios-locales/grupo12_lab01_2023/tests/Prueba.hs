data TipoMio = AlgoUno Bool | AlgoDos Int

algoUno :: Bool -> TipoMio
algoUno = AlgoUno

algoDos :: Int -> TipoMio
algoDos = AlgoDos

fun :: TipoMio -> TipoMio -> TipoMio
fun (AlgoUno x) (AlgoUno y) = AlgoUno (x && y)
fun (AlgoDos x) (AlgoDos y) = AlgoDos (x + y)
fun _ _ = error "Tipos ingresados invalidos"








