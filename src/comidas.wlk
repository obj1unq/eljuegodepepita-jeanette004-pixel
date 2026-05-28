import wollok.game.*

class Manzana {
	const base= 5
	var madurez = 1
	var property position 
	method image() = "manzana.png"
	
	method energiaQueOtorga() {
		return base * madurez	
	}
	method madurar() {
		madurez = madurez + 1
	}
	method choqueCon(ave){
		ave.comer(self)
	}
}

class Alpiste {
    var property position = game.at(2,2)
    const property peso
    method image() = "alpiste.png"
	method energiaQueOtorga() {
		return peso
	} 
	method choqueCon(ave){
		ave.comer(self)
	}

}


