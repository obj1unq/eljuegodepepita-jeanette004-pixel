import wollok.game.*
import pepitaMain.*
import pepita.*
import comidas.*

object juego{
	method colisiones(){
    	game.onCollideDo(pepita, {objeto=>objeto.choqueCon(pepita)})
	}

	method movimientosDePepita(){
		keyboard.right().onPressDo(
			{pepita.irA(pepita.position().right(1))}
		)
		keyboard.left().onPressDo(
			{pepita.irA(pepita.position().left(1))}
		)
		keyboard.up().onPressDo(
			{pepita.irA(pepita.position().up(1))}
		)
		keyboard.down().onPressDo(
			{pepita.irA(pepita.position().down(1))}
		)
	}

	method perder(){
		game.say(pepita, "perdí")
		game.onTick(800, "perder", {game.stop()})
	}

	method ganar(){
		game.say(pepita, "gané")
		game.onTick(2000, "ganar", {game.stop()})
	}
	/*method gravedad()
	{ game.onTick(800, "gravedad", {pepita.cae(1)}) nuevo
	} */
}

object muro{
	var property position = game.at(2,4)
	method image() = "muro.png"
	method choqueCon(ave){

	}
}

object comidas{
	var comidasEnElTablero=0
	var tiposDeComidas=[manzanaFactory,alpisteFactory]

	method quitarComida(comida){
		game.removeVisual(comida)
		comidasEnElTablero=comidasEnElTablero-1
	}

	method generarNuevaComida() {
        if (comidasEnElTablero < 3) {
            self.ponerComida()
        }
    }
	method ponerComida(){
	const posicionRandom = game.at((0 .. game.width() - 1).anyOne(), 
        (0 .. game.height() - 1).anyOne())
		if (game.getObjectsIn(posicionRandom).isEmpty()) {
            game.addVisual(tiposDeComidas.anyOne().crear(posicionRandom))
			comidasEnElTablero += 1
        } else {
            self.ponerComida()
        }
	}
}


object manzanaFactory {
	method crear(posicionRandom) {
		return new Manzana(position = posicionRandom)
	}
}

object alpisteFactory {
	method crear(posicionRandom) {
		return new Alpiste(position = posicionRandom, peso=40.randomUpTo(100).truncate(0))
	}
}