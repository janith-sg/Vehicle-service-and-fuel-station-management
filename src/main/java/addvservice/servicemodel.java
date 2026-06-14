package addvservice;

public class servicemodel {
	private int service_id;
	private String service_name;
	private String service_description;
	private int service_price;
	private String service_duration;
	private String available_since;
	
	
	public servicemodel(int service_id, String service_name, String service_description, int service_price,
			String service_duration, String available_since) {
		super();
		this.service_id = service_id;
		this.service_name = service_name;
		this.service_description = service_description;
		this.service_price = service_price;
		this.service_duration = service_duration;
		this.available_since = available_since;
	}


	public int getService_id() {
		return service_id;
	}


	public void setService_id(int service_id) {
		this.service_id = service_id;
	}


	public String getService_name() {
		return service_name;
	}


	public void setService_name(String service_name) {
		this.service_name = service_name;
	}


	public String getService_description() {
		return service_description;
	}


	public void setService_description(String service_description) {
		this.service_description = service_description;
	}


	public int getService_price() {
		return service_price;
	}


	public void setService_price(int service_price) {
		this.service_price = service_price;
	}


	public String getService_duration() {
		return service_duration;
	}


	public void setService_duration(String service_duration) {
		this.service_duration = service_duration;
	}


	public String getAvailable_since() {
		return available_since;
	}


	public void setAvailable_since(String available_since) {
		this.available_since = available_since;
	}

	
	
}
