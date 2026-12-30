package com.sist.dao;

import lombok.Data;

/*
TITLE                                     NOT NULL VARCHAR2(2000)
POSTER                                    NOT NULL VARCHAR2(300)
CHEF                                      NOT NULL VARCHAR2(1000)
LINK                                               VARCHAR2(200)
HIT                                                NUMBER
*/

@Data
public class RecipeBean {
	
	private String title;
	private String poster;
	private String chef;
	private String link;
	private int hit;

}
