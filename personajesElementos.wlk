object luisa {
    var personajeUsando = mario
    var unElemento = castillo

    method cambiarPersonaje(jugador) {personajeUsando = jugador}
    method personajeActual() = personajeUsando
    method aparece(elementoN) {unElemento = elementoN} 
    method elementoABuscar() = unElemento
}

object floki {
    const rol = 'Guerrero'
    var arma = ballesta
    var jugador = luisa 
    
    method cambiarArma(nuevaArma) {arma = nuevaArma}
    method encontrar(elemento){
        if (jugador.elementoABuscar() == elemento) {
            console.println('Encontrado')
        } else {
            console.println('No encontrado')
        }
    }
    method rolDePJ() = rol
    method cambiarJugador(nuevoJugador) {jugador = nuevoJugador}
}

object mario {
    const rol = 'Trabajador'
    var jugador = luisa 

    method encontrar(elemento) {
        if (jugador.elementoABuscar() == elemento) {
            console.println('Encontrado')
        } else {
            console.println('No encontrado')
        }
    }
    method rolDePJ() = rol
    method cambiarJugador(nuevoJugador) {jugador = nuevoJugador}
}

object ballesta {
    var municion = 10
    const potencia = 4

    method usarBallesta() {
        if (self.municionActual() > 0){
            municion = municion - 1
        }else {
            console.println('No hay municion')
        }
    }
    method municionActual() = municion
    method potenciaDeAtaque() = potencia
}

object jabalina {
    var municion = 1
    const potencia = 30

    method usarJabalina() {
        if (self.municionActual() > 0){
            municion = municion - 1
        }else {
            console.println('No hay municion')
        }
    }
    method municionActual() = municion
    method potenciaDeAtaque() = potencia
}

object castillo {
    const altura = 20
    var nivelDeDefensa = 150 

    method recibioAtque(potencia) {nivelDeDefensa = nivelDeDefensa - potencia}
    method defensaActual() = nivelDeDefensa  
    method alturaDeCastillo() = altura
}

object aurora {
    const altura = 1
    var estaViva = true

    method recibioAtque(potencia) {
        if (potencia >= 10) {
            self.muerta()
        } else {
            console.println('Esta Viva')
        }
    }
    method muerta() {estaViva = false}
    method condicionDeAurora() = estaViva
    method alturaDeAurora() = altura
    
}

object tipa {
    var altura = 8

    method recibioAtque(potencia) {console.println('No pasa nada')}
    method alturaDeTipa() = altura
    method cambiarAltura(nuevaAltura) {altura = nuevaAltura}
}









