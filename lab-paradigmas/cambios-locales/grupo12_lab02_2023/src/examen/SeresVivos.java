package examen;

public class SeresVivos {
    boolean vivo;
}

public abstract class Animal extends SeresVivos {
    int cantPatas;
    public Animal(int patas){
        this.cantPatas = patas;
    }
    abstract boolean tieneCola();
}

public class Perro extends Animal{

    public Perro(int patas){
        super(patas);
    }
    boolean tieneCola(){
        return true;
    }
}

public class Pez extends Animal{

    public Pez(int patas){
        super(patas);
    }
    boolean tieneCola(){
        return false;
    }
}
