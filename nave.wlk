import pasajeros.*

object nave{
    //construye el metodo solo de consulta
    const property  pasajeros = [neo, morfeo, trinity]

    method estaEnLaNave(unPasajero){
        pasajeros.contains(unPasajero)

    }

    method subirALaNave(unPasajero){ 
        if(not self.estaEnLaNave(unPasajero)){
            pasajeros.add(unPasajero)
        }
        
    }

    method bajarDeLaNave(unPasajero){ //revisar
        if( self.estaEnLaNave(unPasajero)){
            pasajeros.remove(unPasajero)
        }
    
    }

    

    method cuantosPasajerosHay(){
        return pasajeros.size()

    }
    
    method pasajeroDeMayorVitalidad(){
        return pasajeros.max({p => p.vitalidad()})

    }

    method pasajeroDeMenorVitalidad(){
        return pasajeros.min({p => p.vitalidad()})
    }

    method estaEquilibradaEnVitalidad(){
        return self.pasajeroDeMayorVitalidad().vitalidad() <= self.pasajeroDeMenorVitalidad().vitalidad() * 2

    }


    method elElegidoEstaEnLaNave(){
        return pasajeros.any({p =>p.esElElegido()})

    }
    method saltan(unaLista){
        unaLista.forEach({p=> p})
    }

    method chocar(){
        pasajeros.forEach({p => p.saltar() p.bajarDeLaNave()})
    }
    method chocarfacil(){
        pasajeros.forEach({p => p.saltar()})
        pasajeros.clear()

    }

    method removerAlgunos(unaLista){
        pasajeros.removeAll(unaLista)
    }

    method acelerar(){
        self.saltan(self.noElegidos())

    }

    method noElegidos(){
        return pasajeros.filter({p=> not p.esElElegido()})
    }

    method vitalidadesDePasajeros(){
        return pasajeros.map({p=> p.vitalidad()})
    }

    //ordenar la lista de menor a mayor vitalidad
    //lst.sortBy uso dos parámetros.

    method ordenarDeMenorAMayorVitalidad(){
        pasajeros.sortBy({p1,p2 => p1.vitalidad()< p2.vitalidad()})
    }

    //anyOne me devuelve a cualquier elemento sin ninguna condicion.
    method cualquierPasajero(){
        return pasajeros.anyOne()
    }

    // count

    method cantidadeElegidosEnLaNave(){
        return pasajeros.count({p=> p.esElElegido()})
    
    }


}

//for each(un comando) es una orden a cad elemento. no devuelve nada,ni modifica la coleccion