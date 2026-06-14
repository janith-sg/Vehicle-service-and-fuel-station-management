package FuelOrderReq;

public class FuelOrderReqModel {
	
	private int id;
	private String vehiclenumber ;
	private String fueltype ;
	private String quantity ;
	private String mobilenumber ;
	private String paymentmethod ;
	
	public FuelOrderReqModel(int id, String vehiclenumber, String fueltype, String quantity, String mobilenumber,
			String paymentmethod) {
		super();
		this.id = id;
		this.vehiclenumber = vehiclenumber;
		this.fueltype = fueltype;
		this.quantity = quantity;
		this.mobilenumber = mobilenumber;
		this.paymentmethod = paymentmethod;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getVehiclenumber() {
		return vehiclenumber;
	}

	public void setVehiclenumber(String vehiclenumber) {
		this.vehiclenumber = vehiclenumber;
	}

	public String getFueltype() {
		return fueltype;
	}

	public void setFueltype(String fueltype) {
		this.fueltype = fueltype;
	}

	public String getQuantity() {
		return quantity;
	}

	public void setQuantity(String quantity) {
		this.quantity = quantity;
	}

	public String getMobilenumber() {
		return mobilenumber;
	}

	public void setMobilenumber(String mobilenumber) {
		this.mobilenumber = mobilenumber;
	}

	public String getPaymentmethod() {
		return paymentmethod;
	}

	public void setPaymentmethod(String paymentmethod) {
		this.paymentmethod = paymentmethod;
	}
	
}
