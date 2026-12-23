package in.kce.wad.model;

public class Rental {

    int id, days;
    String carModel, driver;
    double rate;

    public Rental() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getDays() { return days; }
    public void setDays(int days) { this.days = days; }

    public String getCarModel() { return carModel; }
    public void setCarModel(String carModel) {
        this.carModel = carModel;
    }

    public String getDriver() { return driver; }
    public void setDriver(String driver) {
        this.driver = driver;
    }

    public double getRate() { return rate; }
    public void setRate(double rate) {
        this.rate = rate;
    }
}