object knightRider {
    method peso() = 500
    method peligrosidad() = 10
}

object modoAuto{
    method peligrosidad() = 15
}
object modoRobot {
    method peligrosidad() = 30
}

object bumblebee {
    var modoActual = modoAuto

    method transformarEnAuto() { modoActual = modoAuto}
    method transformarEnRobot() { modoActual = modoRobot}

    method peso() = 800
    method peligrosidad() = modoActual.peligrosidad()
}

object paqueteDeLadrillos {
    var cantidadDeLadrillos = 0

    method cantidadDeLadrillos(unaCantidad){ cantidadDeLadrillos = unaCantidad}
    method cantidadDeLadrillos() = cantidadDeLadrillos

    method peso() = cantidadDeLadrillos * 2  //method peso() { return ladrillo * 2 }
    method peligrosidad() = 2
}

object arenAGrenal {
    var peso = 0                             // var preoperty peso = 0
                                             // method peso(unPeso){ peso = unPeso}
    method peso(unPeso){ peso = unPeso}      // method peso(){ return peso }
    method peso() = peso
    method peligrosidad() = 1  
}

object conMisiles {
    method peso() = 300
    method peligrosidad() = 100  
}
object sinMisiles {
    method peso() = 200
    method peligrosidad() = 0 
}

object bateriaAntiaerea {
    var estadoActual = sinMisiles

    method cargarMisiles(){ estadoActual = conMisiles}
    method descargarMisiles(){ estadoActual = sinMisiles}

    method peso() = estadoActual.peso()
    method peligrosidad() = estadoActual.peligrosidad()  
}

object contenedorPortuario {
    const cosasEnContenedor = []                                                  // var cosas = []
                                                                                  // method agregarCosas(unaCosa)
    method agregarCosas(unaCosa){ cosasEnContenedor.add(unaCosa)}                 // method sacarCosas(unaCosa){ cosa.remove(unaCosa)} 
    method peso() = 100 + cosasEnContenedor.sum({ cosa => cosa.peso()})  

    method peligrosidad(){ 
        return cosasEnContenedor.map({ cosa => cosa.peligrosidad()}).max({0}) }
}

object residuosRadioactivos {
    var peso = 0

    method peso(unPeso){ peso = unPeso}
    method peso() = peso
    method peligrosidad() = 200   
}

object embalajeDeSeguridad {
    var cosasEnvuelta = knightRider

    method envolver(unaCosa){ cosasEnvuelta = unaCosa}
    method cosasEnvuelta() = cosasEnvuelta 

    method peso() = cosasEnvuelta.peso()
    method peligrosidad() = cosasEnvuelta.peligrosidad() / 2  
}