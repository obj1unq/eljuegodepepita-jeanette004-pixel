import wollok.game.*
import extras.*
 
object pepita {
	var energia = 100
    var property position = game.origin()
	
	method estaCansada(){
		return energia <= 0 
	}
	method estaConSilvestre(){
		return self.position()==silvestre.position()
	}
	
	method cae(altura){
		position=game.at(position.x(), 0.max(position.y()-altura))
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
		comidas.quitarComida(comida) 
	}

	method volar(kms) {
		energia = energia - 10 - kms 
	}
	
	method energia() {
		return energia
	}   
	method irA(nuevaPosicion){
		if(self.puedeVolar(nuevaPosicion)){
		self.volar(position.distance(nuevaPosicion)) 
		position=nuevaPosicion
		}if(self.estaCansada()){
			juego.perder()
		}
	}
    
	method puedeVolar(nuevaPosicion){
		return not self.estaCansada() && not self.estaEnElBorde(nuevaPosicion)&& not self.hayObstaculoEn(nuevaPosicion)
	}
	method hayObstaculoEn(posicion){
		return posicion==muro.position()

	}

	method estaEnElBorde(nuevaPosicion){
		return nuevaPosicion.x() == game.width() ||
		nuevaPosicion.x() < 0 || 
		nuevaPosicion.y() == game.height()||
		nuevaPosicion.y() < 0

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
	method choqueCon(ave){
		juego.ganar()
	}
}

object silvestre {
	var presa = pepita 
	method image() = "silvestre.png"
	method position()= game.at(presa.position().x().max(3),0)
	method choqueCon(ave){
		juego.perder()
	}

}


