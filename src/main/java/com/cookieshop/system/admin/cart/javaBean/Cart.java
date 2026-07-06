package com.cookieshop.system.admin.cart.javaBean;

public class Cart {
    private Integer id;

    private String goodId;

    private String userName;

    private String intro;

    private Integer amount;

    private Float price;

    private Float totalPrice;

    private String cover;

    
    @Override
	public String toString() {
		return "Cart [id=" + id + ", goodId=" + goodId + ", userName=" + userName + ", intro=" + intro + ", amount="
				+ amount + ", price=" + price + ", totalPrice=" + totalPrice + ", cover=" + cover + "]";
	}

	public Cart(Integer id, String goodId, String userName, String intro, Integer amount, Float price, Float totalPrice,
			String cover) {
		super();
		this.id = id;
		this.goodId = goodId;
		this.userName = userName;
		this.intro = intro;
		this.amount = amount;
		this.price = price;
		this.totalPrice = totalPrice;
		this.cover = cover;
	}

	public Cart() {
		super();
	}

	public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getGoodId() {
        return goodId;
    }

    public void setGoodId(String goodId) {
        this.goodId = goodId == null ? null : goodId.trim();
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName == null ? null : userName.trim();
    }

    public String getIntro() {
        return intro;
    }

    public void setIntro(String intro) {
        this.intro = intro == null ? null : intro.trim();
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    public Float getPrice() {
        return price;
    }

    public void setPrice(Float price) {
        this.price = price;
    }

    public Float getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(Float totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getCover() {
        return cover;
    }

    public void setCover(String cover) {
        this.cover = cover == null ? null : cover.trim();
    }
}