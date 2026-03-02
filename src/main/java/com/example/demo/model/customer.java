package com.example.demo.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;


@Entity
public class customer {
		
		@Id
		@GeneratedValue(strategy=GenerationType.AUTO)
		private int cid;
		
		@Column(nullable=false,length = 100)
		private String cname;
		
		@Column(unique=true,nullable=false,length = 100) //validation constraints
		private String cemail;
		
		@Column(nullable=false,length = 100)
		private String cphone;
		
		@Column(nullable=false,length = 100)
		private String cpass;
		
		public int getCid() {
			return cid;
		}
		public void setCid(int cid) {
			this.cid = cid;
		}
		public String getCname() {
			return cname;
		}
		public void setCname(String cname) {
			this.cname = cname;
		}
		public String getCemail() {
			return cemail;
		}
		public void setCemail(String cemail) {
			this.cemail = cemail;
		}
		public String getCphone() {
			return cphone;
		}
		public void setCphone(String cphone) {
			this.cphone = cphone;
		}
		public String getCpass() {
			return cpass;
		}
		public void setCpass(String cpass) {
			this.cpass = cpass;
		}
		
		@Override
		public String toString() {
			return "customer [cid=" + cid + ", cname=" + cname + ", cemail=" + cemail + ", cphone=" + cphone
					+ ", cpass=" + cpass + "]";
		}
		
		
}
