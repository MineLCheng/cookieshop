package com.cookieshop.system.admin.order.javaBean;

public class Order {
    private String id;

    private Float total;

    private Integer amount;

    private Integer status;

    private Integer paytype;

    private String name;

    private String phone;

    private String address;

    private String datetime;

    private Integer userId;

    public Order() {
		super();
	}

	public Order(String id, Float total, Integer amount, Integer status, Integer paytype, String name, String phone,
			String address, String datetime, Integer userId) {
		super();
		this.id = id;
		this.total = total;
		this.amount = amount;
		this.status = status;
		this.paytype = paytype;
		this.name = name;
		this.phone = phone;
		this.address = address;
		this.datetime = datetime;
		this.userId = userId;
	}

	@Override
	public String toString() {
		return "Order [id=" + id + ", total=" + total + ", amount=" + amount + ", status=" + status + ", paytype="
				+ paytype + ", name=" + name + ", phone=" + phone + ", address=" + address + ", datetime=" + datetime
				+ ", userId=" + userId + "]";
	}

	public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id == null ? null : id.trim();
    }

    public Float getTotal() {
        return total;
    }

    public void setTotal(Float total) {
        this.total = total;
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getPaytype() {
        return paytype;
    }

    public void setPaytype(Integer paytype) {
        this.paytype = paytype;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name == null ? null : name.trim();
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone == null ? null : phone.trim();
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address == null ? null : address.trim();
    }

    public String getDatetime() {
        return datetime;
    }

    public void setDatetime(String datetime) {
        this.datetime = datetime == null ? null : datetime.trim();
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }
}