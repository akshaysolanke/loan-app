package com.example.demo.model;


import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class loan {
	
	@Id
	@GeneratedValue(strategy=GenerationType.AUTO)
	private int lid;
	private int lamt;
	private String lpur;
	private String cemail;
	private String status="PENDING";
	
	public String getCemail() {
		return cemail;
	}

	public void setCemail(String cemail) {
		this.cemail = cemail;
	}

	public int getLid() {
		return lid;
	}

	public void setLid(int lid) {
		this.lid = lid;
	}

	public int getLamt() {
		return lamt;
	}

	public void setLamt(int lamt) {
		this.lamt = lamt;
	}

	public String getLpur() {
		return lpur;
	}

	public void setLpur(String lpur) {
		this.lpur = lpur;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	@Override
	public String toString() {
		return "loan [lid=" + lid + ", lamt=" + lamt + ", lpur=" + lpur + ", cemail=" + cemail + ", status=" + status
				+ "]";
	}
	
	
}
