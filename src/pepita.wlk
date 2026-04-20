import wollok.game.*
 
object pepita {
	var energia = 100
    var property position = game.origin()

    method image()= "pepita.png"

	method comer(comida) {
		energia = energia + comida.energiaQueOtorga()
	}

	method volar(kms) {
		energia = energia - 10 - kms 
	}
	
	method energia() {
		return energia
	}   
}
object nido {
	var property position = game.at(7,7)
	method image()= "nido.png"
}

object silvestre {
	method image() = "silvestre.png"
	method position()= game.at(pepita.position().x(),0)

}
