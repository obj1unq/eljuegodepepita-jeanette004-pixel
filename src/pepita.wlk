import wollok.game.*
 
object pepita {
	var energia = 100
    var property position = game.origin()
	
	method estaCansada(){
		return energia <= 0 
	}
	method estaConSilvestre(){
		return self.position()==silvestre.position()
	}
	
    method image() {
	 if (self.estaCansada() || self.estaConSilvestre()) {
		return "pepita-gris.png"
	 } else {
		return "pepita.png"
	 }
    }

	method comer(comida) {
		energia = energia + comida.energiaQueOtorga()
		game.removeVisual(comida)
	}

	method volar(kms) {
		energia = energia - 10 - kms 
	}
	
	method energia() {
		return energia
	}   
	method irA(nuevaPosicion){
		self.volar(position.distance(nuevaPosicion)) 
		position=nuevaPosicion
	}
	
}
//nuevo 
object energiaPepita { 
	method position() = pepita.position().up(1)
	method text() = "Energia: " + pepita.energia()
}

object nido {
	var property position = game.at(7,7)
	method image()= "nido.png"
}

object silvestre {
	method image() = "silvestre.png"
	method position()= game.at(pepita.position().x().max(3),0)

}


