package addfuel;

public class fuelmodel {
	private int fuel_id;
	private String fuel_name;
	private String fuel_description;
	private int fuel_price;
	private String supplier;
	private String status;
	
	
	public fuelmodel(int fuel_id, String fuel_name, String fuel_description, int fuel_price, String supplier,
			String status) {
		super();
		this.fuel_id = fuel_id;
		this.fuel_name = fuel_name;
		this.fuel_description = fuel_description;
		this.fuel_price = fuel_price;
		this.supplier = supplier;
		this.status = status;
		
		
	}


	public int getFuel_id() {
		return fuel_id;
	}


	public void setFuel_id(int fuel_id) {
		this.fuel_id = fuel_id;
	}


	public String getFuel_name() {
		return fuel_name;
	}


	public void setFuel_name(String fuel_name) {
		this.fuel_name = fuel_name;
	}


	public String getFuel_description() {
		return fuel_description;
	}


	public void setFuel_description(String fuel_description) {
		this.fuel_description = fuel_description;
	}


	public int getFuel_price() {
		return fuel_price;
	}


	public void setFuel_price(int fuel_price) {
		this.fuel_price = fuel_price;
	}


	public String getSupplier() {
		return supplier;
	}


	public void setSupplier(String supplier) {
		this.supplier = supplier;
	}


	public String getStatus() {
		return status;
	}


	public void setStatus(String status) {
		this.status = status;
	}

}
