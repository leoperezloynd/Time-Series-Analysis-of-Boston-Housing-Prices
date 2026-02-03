//Unit root tests 
dfgls lhpi 
dfuller lhpi, trend regress lags(13) 
dfuller lhpi, trend regress lags(7) 
pperron lhpi, regress trend 
kpss lhpi 
kpss lhpi, maxlag(15) 
gen dlhpi = D.lhpi 
//Testing dlhpi 
sum dlhpi, detail 
//Graphing 
twoway (line dlhpi month) 
//AC PAC Tests 
ac dlhpi 
pac dlhpi 
//modelling dlhpi 
arima dlhpi, arima(2,0,0) nocons 
//new model  
arima lhpi, arima(2,1,0) 
//Whitenoise test 
arima dlhpi, arima(4,0,0) nocons 
predict edl, resid 
wntestq edl, lags(1) 
wntestq edl, lags(2) 
wntestq edl, lags(3) 
wntestq edl, lags(4) 
wntestq edl, lags(5) 
//seasonal 
arima dlhpi, arima(4,0,0) sarima(1,0,0,12) nocons 
//zandrews not biased when no break on the trend 
dfgls ri, notrend 
zandrews ri, break(intercept) maxlags(11) 
//Detrend 
replace du = 1 if t > 208 
reg ri du 
predict rihat 
predict residri, resid 
//Plot detrended against original 
tsline ri rihat 
//Check Kurtosis 
sum residri, detail 
//Model the residri 
ac residri 
pac residri 
arima residri, arima(2,0,0) 
//detrending removes constant 
arima residri, arima(2,0,0) nocons 
//Whitenoise test 
predict eri, resid 
wntestq eri, lags(1) 
wntestq eri, lags(2) 
wntestq eri, lags(3) 
wntestq eri, lags(4) 
wntestq eri, lags(5) 
//Show stationarity 
arima residri, arima(2,0,0) nocons 
estat aroots 
//seasonal 
arima residri, arima(2,0,0) sarima(1,0,0,12) nocons 
//Whitenoise test 
predict eri2, resid 
wntestq eri2, lags(1) 
wntestq eri2, lags(2) 
wntestq eri2, lags(3) 
wntestq eri2, lags(4) 
wntestq eri2, lags(5) 
//Check for correlation 
corr dlhpi residri 
//Choosing lags 
varsoc dlhpi residri, maxlag(15) 
// 
//Estimate Var 
var dlhpi residri, lags(7) 
//Stability 
varstable, graph 
// found to be stable/ all eigenvalues inside unit circle 
//Granger Causality 
vargranger 
//IRFS 
quietly var dlhpi residri, lags(7) 
irf set irf03 
irf create irf03, step(10) 
irf graph irf, impulse(dlhpi dtri) response(dlhpi dtri) 
irf graph oirf, impulse(dlhpi dtri) response(dlhpi dtri) 
//Forecast Error Variance Decompisition 
varbasic dlhpi residri, lags(7) 
irf table fevd, noci