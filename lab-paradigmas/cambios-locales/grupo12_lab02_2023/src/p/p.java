package p;
public class p {
    int ID;
    public p (int ID){
        this.ID = ID;
    }
}

public interface Gun{
    public int shot();
}

public class Persona{
    String name;
    String nacionality;
    public Persona(String name, String nacionality){
        this.name = name;
        this. nacionality = nacionality;
    }
}

abstract class saltar{
    public calculate_meters(){
        return "10 meters";
    }
}

public class Soldado extends persona implements gun{
    int munition = 10;
    public Soldado(String name, String nacionality){
        super(name, nacionality);
    }
    public shot(){
        munition -= 1;
    }
}

public interface ak extends gun{
    Sting nombre = "ak47";
}