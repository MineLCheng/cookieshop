package com.cookieshop.system.admin.orderitem.javaBean;

public class Orderitem {
    private Integer id;

    private Float price;

    private Integer amount;

    private Integer goodsId;

    private String orderId;

    public Orderitem() {
		super();
	}

	public Orderitem(Integer id, Float price, Integer amount, Integer goodsId, String orderId) {
		super();
		this.id = id;
		this.price = price;
		this.amount = amount;
		this.goodsId = goodsId;
		this.orderId = orderId;
	}

	@Override
	public String toString() {
		return "Orderitem [id=" + id + ", price=" + price + ", amount=" + amount + ", goodsId=" + goodsId + ", orderId="
				+ orderId + "]";
	}

	public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Float getPrice() {
        return price;
    }

    public void setPrice(Float price) {
        this.price = price;
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    public Integer getGoodsId() {
        return goodsId;
    }

    public void setGoodsId(Integer goodsId) {
        this.goodsId = goodsId;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId == null ? null : orderId.trim();
    }
}