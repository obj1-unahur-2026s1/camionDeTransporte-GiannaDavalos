import cosas.*

object camion {
    const cosasCargadas = []
    const tara = 1000
    const pesoMaximoPermitido = 2500

    method cargar(unaCosa){ cosasCargadas.add(unaCosa)}
    method descargar(unaCosa){cosasCargadas.remove(unaCosa)}
    method cosasCargadas() = cosasCargadas
    method pesoTotal() = tara + cosasCargadas.sum({ cosas => cosas.peso()})

    method todoPesoPar(){ return cosasCargadas.all({ cosas => cosas.peso()}).even()}

    method hayAlgoQuePesa(unPeso) = cosasCargadas.any({ cosa => cosa.peso() == unPeso})

    method primeraCosaConPeligrosidad(unNivel) = cosasCargadas.find({ cosa => cosa.peligrosidad() == unNivel})

    method cosasMasPeligrosasQue(unNivel) =cosasCargadas.filter({ cosas => cosas.peligrosidad() > unNivel})

    method cosasMasPeligrosasQueCosas(unaCosa){ 
        return cosasCargadas.filter({ cosa => cosa.peligrosidad() > unaCosa.peligrosidad()}) } 
   
    method excedidoDePeso(){ return pesoTotal() > pesoMaximoPermitido} 

    method puedeCircularEnRuta(nivelMaximoPeligro){ 
        return not excedidoDePeso() and cosasCargadas.all({ cosas => cosas.peligrosidad() < nivelMaximoPeligro})
    }

    method tieneAlgoQuePesaEntre(minimo,maximo){ 
        return cosasCargadas.any({ cosa => cosa.peso().between(minimo,maximo)})
    }

    method cosaMasPesada(){ return cosasCargadas.max({ cosa => cosa.peso()})}
}