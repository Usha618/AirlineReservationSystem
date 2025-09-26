package com.java.model;

public class SigupModel {

	private String fname;
	 private String Email;
	 private String password;
	 private String mobile;
	 private String Gender;

	 public SigupModel() {

	 }

	 public SigupModel(String fname, String email, String password, String mobile, String gender) {
		super();
		this.fname = fname;
		Email = email;
		this.password = password;
		this.mobile = mobile;
		Gender = gender;
	}


	public String getFname() {
		return fname;
	}
	public void setFname(String fname) {
		this.fname = fname;
	}
	public String getEmail() {
		return Email;
	}
	public void setEmail(String email) {
		Email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getMobile() {
		return mobile;
	}
	public void setMobile(String mobile) {
		this.mobile = mobile;
	}
	public String getGender() {
		return Gender;
	}
	public void setGender(String gender) {
		Gender = gender;
	}


	@Override
	public String toString() {
		return "StudentModel [fname=" + fname + ", Email=" + Email + ", password=" + password + ", mobile=" + mobile
				+ ", Gender=" + Gender + "]";
	}


}
