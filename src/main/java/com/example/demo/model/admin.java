package com.example.demo.model;

public class admin {

		
		private String aemail;
		private String apass;
		

		public String getAemail() {
			return aemail;
		}
		public void setAemail(String aemail) {
			this.aemail = aemail;
		}
		public String getApass() {
			return apass;
		}
		public void setApass(String apass) {
			this.apass = apass;
		}
		@Override
		public String toString() {
			return "admin [aemail=" + aemail + ", apass=" + apass + "]";
		}
		
		
}
