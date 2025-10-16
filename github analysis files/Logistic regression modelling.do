
*** Logistic regression models - advanced stage (stage 3 or 4) versus early stage (stages 1 or 2)


	foreach cancer in lung colon {	
		
		
		use "analysis_`cancer'.dta", clear	
		

	local symlistcolon "redflagsym nonrfsym anaemiac"
	local symlistlung "haemopt coughdysp nonspecsym anaemial"
	
	local m1 "ib1.age_grp i.sex i.dep"
	local m2 "`m1' i.gp_cons_cat"
	local m3 "`m2' i.n_physical `symlist`cancer''"
	
	foreach model in 1 2 3 {
		di ""
		di " ********* Model `model' *************** "
		logistic stage_bin i.cond3_3cat i.cond38_3cat `m`model''
	}
	}