import nave.*

object  neo {
    
    var energia = 100

    method esElElegido(){
        return true
    }

    method saltar(){
        energia = energia / 2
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
        //Saltar no la afecta.
    }

    method subirseALaNave(){
        nave.subirALaNave(self)
    }
    method bajarDeLaNave(){

        nave.bajarDeLaNave(self)
    }
}

