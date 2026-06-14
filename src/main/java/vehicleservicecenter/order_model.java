package vehicleservicecenter;
import java.sql.Date;

public class order_model {

	private int order_id;
	private Date oder_date ;
	private String fuel_type ; 
	private int oder_quentity ;
	private Date delevery_date ;
	private String oder_status;
	
	public order_model(int order_id, Date oder_date, String fuel_type, int oder_quentity, Date delevery_date,
			String oder_status) {
		super();
		this.order_id = order_id;
		this.oder_date = oder_date;
		this.fuel_type = fuel_type;
		this.oder_quentity = oder_quentity;
		this.delevery_date = delevery_date;
		this.oder_status = oder_status;
	}

	public int getOrder_id() {
		return order_id;
	}

	public void setOrder_id(int order_id) {
		this.order_id = order_id;
	}

	public Date getOder_date() {
		return oder_date;
	}

	public void setOder_date(Date oder_date) {
		this.oder_date = oder_date;
	}

	public String getFuel_type() {
		return fuel_type;
	}

	public void setFuel_type(String fuel_type) {
		this.fuel_type = fuel_type;
	}

	public int getOder_quentity() {
		return oder_quentity;
	}

	public void setOder_quentity(int oder_quentity) {
		this.oder_quentity = oder_quentity;
	}

	public Date getDelevery_date() {
		return delevery_date;
	}

	public void setDelevery_date(Date delevery_date) {
		this.delevery_date = delevery_date;
	}

	public String getOder_status() {
		return oder_status;
	}

	public void setOder_status(String oder_status) {
		this.oder_status = oder_status;
	}
	
	
	
}

