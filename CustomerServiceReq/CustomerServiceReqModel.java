package CustomerServiceReq;

public class CustomerServiceReqModel {
	
	private int id;
	private String vehiclenumber ;
	private String vehicletype ;
	private String servicetype ;
	private String additionalnotes ;
	private String mobilenumber ;
	
	
	public CustomerServiceReqModel(int id, String vehiclenumber, String vehicletype, String servicetype,
			String additionalnotes, String mobilenumber) {
		super();
		this.id = id;
		this.vehiclenumber = vehiclenumber;
		this.vehicletype = vehicletype;
		this.servicetype = servicetype;
		this.additionalnotes = additionalnotes;
		this.mobilenumber = mobilenumber;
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


	public String getVehicletype() {
		return vehicletype;
	}


	public void setVehicletype(String vehicletype) {
		this.vehicletype = vehicletype;
	}


	public String getServicetype() {
		return servicetype;
	}


	public void setServicetype(String servicetype) {
		this.servicetype = servicetype;
	}


	public String getAdditionalnotes() {
		return additionalnotes;
	}


	public void setAdditionalnotes(String additionalnotes) {
		this.additionalnotes = additionalnotes;
	}


	public String getMobilenumber() {
		return mobilenumber;
	}


	public void setMobilenumber(String mobilenumber) {
		this.mobilenumber = mobilenumber;
	}
	
	

}
