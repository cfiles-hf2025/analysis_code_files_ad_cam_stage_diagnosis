*** Coefficient plot from logistic regression analysis ***




	* Logistic regression *
	
	foreach cancer in lung colon {
		
		
		use "analysis_`cancer'.dta", clear
		
		
		local symlistcolon "redflagsym nonrfsym anaemiac"
	local symlistlung "haemopt coughdysp nonspecsym anaemial"

		logistic stage_bin i.cond3_3cat i.cond38_3cat ib1.age_grp i.sex i.dep i.gp_cons_cat i.n_physical `symlist`cancer'', base
			estimates store `cancer'_cond_both
	
	}	
 
	***************************************************************************


		* Coefficient plot - log scale *
		
	coefplot ///
		(lung_cond_both, keep(0.cond3_3cat 1.cond3_3cat 2.cond3_3cat  0.cond38_3cat 1.cond38_3cat 2.cond38_3cat)), ///
		bylabel(Lung cancer)  ///
		 || ////
		(colon_cond_both, keep(0.cond3_3cat 1.cond3_3cat 2.cond3_3cat  0.cond38_3cat 1.cond38_3cat 2.cond38_3cat)), ///
		bylabel(Colon cancer) ///
		eform  horizontal xsc(log) xlabel(0.3 0.5 0.75 1.0 1.5 2.0 2.5, labsize(medsmall)) xline(1) legend(off) ylabel(,labsize(small))   ///
		coeflabels( ///
		0.cond3_3cat = "{bf:No A/D (Ref.)}" ///		
		1.cond3_3cat = `""Recent-onset A/D" "(<12 months pre-cancer)""' ///
		2.cond3_3cat = `""Persistent or Historic A/D" "(12-72 months pre-cancer)""' ///
		0.cond38_3cat = "{bf:No CAM (Ref.)}" ///		
		1.cond38_3cat = `""Recent-onset CAM" "(<12 months pre-cancer)""' ///
		2.cond38_3cat = `""Persistent or Historic CAM" "(12-72 months pre-cancer)""', wrap(20)) ///
			groups( ///
		0.cond3_3cat 1.cond3_3cat 2.cond3_3cat  = "Anxiety / Depression (A/D)" ///
		0.cond38_3cat 1.cond38_3cat 2.cond38_3cat = "Chronic Analgesic Medication (CAM)", wrap(10)) ///			
		mcolor(maroon) ciopts(color(navy)) ///
		msymbol(s) ///
		msize(medsmall) ///
		grid(none) ///
		xtitle("Adjusted OR with 95% CI", size(small)) ///
		baselevels ///
		name(Fig2, replace)	
		
		
		
	