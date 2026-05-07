import nave.*

object  neo {
    
    var property energia = 100 //le puse property para poder testear

    method esElElegido(){
        return true
    }

    method saltar(){
        energia = energia / 2
        return energia
    }
    method vitalidad(){
        return energia * 0.1
    }

    method subirseALaNave(){
        nave.subirALaNave(self)
    }
    method bajarseDeLaNave(){

        nave.bajarDeLaNave(self)
    }
}

object morfeo{

    var vitalidad = 8
    var estaCansado = false

    method esElElegido(){
        return false
    }

    method saltar(){
        estaCansado =  not estaCansado
        vitalidad = (vitalidad - 1).max (0)
        return vitalidad

    }
    method vitalidad(){
        return vitalidad 
    }

    method subirseALaNave(){
        nave.subirALaNave(self)
    }

    method bajarseDeLaNave(){

        nave.bajarDeLaNave(self)
    }

}
object trinity{

    method esElElegido(){
        return false
    }

    method vitalidad(){
        return 0
    }

    method saltar(){
        return null//Saltar no la afecta. le puse un return para el test,porque en realidad va vacio
    }

    method subirseALaNave(){
        nave.subirALaNave(self)
    }
    method bajarDeLaNave(){

        nave.bajarDeLaNave(self)
    }
}

