package com.pahanaEdu.registration;

public class User {
    private int id;
    private String uname;
    private String upwd;
    private String uemail;
    private String unic;
    private String umobile;
    private String uaddress;

    // ID
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    // Name
    public String getUname() { return uname; }
    public void setUname(String uname) { this.uname = uname; }

    // Password
    public String getUpwd() { return upwd; }
    public void setUpwd(String upwd) { this.upwd = upwd; }

    // Email
    public String getUemail() { return uemail; }
    public void setUemail(String uemail) { this.uemail = uemail; }

    // NIC
    public String getUnic() { return unic; }
    public void setUnic(String unic) { this.unic = unic; }

    // Mobile
    public String getUmobile() { return umobile; }
    public void setUmobile(String umobile) { this.umobile = umobile; }

    // Address
    public String getUaddress() { return uaddress; }
    public void setUaddress(String uaddress) { this.uaddress = uaddress; }
}
