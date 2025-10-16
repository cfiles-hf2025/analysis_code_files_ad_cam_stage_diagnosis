**** Testing for interactions between Chronic Analgesic Medication use and age and sex *****
	
	
	foreach cancer in lung colon {
		
		use "analysis_`cancer'.dta", clear
	
	* Test base model versus model with interaction term using likelihood ratio test *
	

			local symlistcolon "redflagsym nonrfsym anaemiac"
			local symlistlung "haemopt coughdysp nonspecsym anaemial"	
	
			foreach cond in 38 {
				local name38 "Chronic Analgesic Medication use"
		logistic stage_bin i.cond`cond'_3cat ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base
		estimates store cond`cond'_standard_`cancer'
		di "*******************************************************************"
		di "**************** `name`cond'': Interaction with age *****************************"
		logistic stage_bin i.cond`cond'_3cat##ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base	
		estimates store cond`cond'_ageint_`cancer'
		lrtest cond`cond'_standard_`cancer' cond`cond'_ageint_`cancer'
			}

			
		***************************************************************************
	

		local symlistcolon "redflagsym nonrfsym anaemiac"
	local symlistlung "haemopt coughdysp nonspecsym anaemial"	
		logistic stage_bin i.cond38_3cat##ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base						
					
		foreach t in 1 2  {
			foreach age in 0 /*1*/ 2 3 {
				local t0 None				
				local t1 Recent
				local t2 "Persistent or Historic"
				local age0 "<60yrs"
				local age1 "60y-69rs"
				local age2 "70-79yrs"
				local age3 "80+yrs"
				di ""
				di "********************* `t`t'' & `age`age'' **************************"
				lincom `t'.cond38_3cat + `age'.age_grp + `t'.cond38_3cat#`age'.age_grp
				di ""
			}
		}
							
				
	
	***************************************************************************
	
		margins cond38_cat#age_grp, expression(exp(predict(xb)))
										
			
	***************************************************************************		
			

		local symlistcolon "redflagsym nonrfsym anaemiac"
	local symlistlung "haemopt coughdysp nonspecsym anaemial"			
			
			
			
					foreach cond in 3 38 {
				local name3 "Anxiety or Depression"
				local name38 "Chronic Analgesic Medication use"
		logistic stage_bin i.cond`cond'_3cat ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base
		estimates store cond`cond'_standard_`cancer'
		di "*******************************************************************"
		di "**************** `name`cond'': Interaction with age *****************************"
		logistic stage_bin i.cond`cond'_3cat##ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base	
		estimates store cond`cond'_ageint_`cancer'
		lrtest cond`cond'_standard_`cancer' cond`cond'_ageint_`cancer'
		di "**************** `name`cond'': Interaction with sex *****************************"		
		logistic stage_bin i.cond`cond'_3cat##i.sex ib1.age_grp  i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base
		estimates store cond`cond'_sexint_`cancer'
		lrtest cond`cond'_standard_`cancer' cond`cond'_sexint_`cancer'
			}	
		
	
	
	**************************************************************************************************************
	******************* A/D and CAM interaction *************************************************
	

		local symlistcolon "redflagsym nonrfsym anaemiac"
	local symlistlung "haemopt coughdysp nonspecsym anaemial"
		logistic stage_bin i.cond3_3cat i.cond38_3cat ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base	
			estimates store standard_`cancer'	
		logistic stage_bin i.cond3_3cat##i.cond38_3cat ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base	
			estimates store int_`cancer'
			lrtest standard_`cancer' int_`cancer'
			
			

		local symlistcolon "redflagsym nonrfsym anaemiac"
	local symlistlung "haemopt coughdysp nonspecsym anaemial"		

		logistic stage_bin i.cond3_3cat##i.cond38_3cat ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base	
	
			
			foreach ad in 1 2 {
				foreach pc in 1 2 {
					local ad1 "Recent A/D"
					local ad2 "Historic or Persistent A/D"
					local pc1 "Recent PC"
					local pc2 "Historic or Persistent CAM"					
				di ""
				di "********************* `ad`ad'' & `pc`pc'' **************************"
				lincom `ad'.cond3_3cat + `pc'.cond38_3cat + `ad'.cond3_3cat#`pc'.cond38_3cat
				di ""
				}
			}
	
			***********
			
				margins cond3_3cat#cond38_3cat, expression(exp(predict(xb)))	
				
	}