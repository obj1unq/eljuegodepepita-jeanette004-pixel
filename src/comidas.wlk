import wollok.game.*

object manzana {
	const base= 5
	var madurez = 1
	var property position = game.at(2,6)
	method image() = "manzana.png"
	
	method energiaQueOtorga() {
		return base * madurez	
	}
	method madurar() {
		madurez = madurez + 1
	}
	method choqueCon(ave){
		//no hace nada
	}
}

object alpiste {
    var property position = game.at(2,2)
	method image() = "alpiste.png"
	method energiaQueOtorga() {
		return 20
	} 
	method choqueCon(ave){
		//no hace nada
	}

}

