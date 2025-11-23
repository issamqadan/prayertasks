using System;
using System.Collections.Generic;
using System.Text;

namespace iPrayer
{
//    Method					Fajr Angle  	Isha Angle  	Region
//=======================================================================================================================================
//University Of Islamic Sciences, Karachi 18 Degrees  	18 Degrees  	Pakistan, Bangladesh,
//                                    India, Afghanistan, Parts of Europe  

//North America  				15 Degrees  	15 Degrees  	Parts of the USA, Canada, Parts of the UK 
 
//Muslim World League  			18 Degrees  	17 Degrees  	Europe, The Far East, Parts of the USA  

//Umm Al-Qura Committee  			19 Degrees  	90 minutes  
//                                120 minutes 	The Arabian Peninsula 
 
//Egyptian General Authority of Survey  	19.5 Degrees	17.5 Degrees  	Africa, Syria, Iraq, Lebanon, Malaysia, Parts of the USA 
    class CalculationMethod
    {
        public static CalculationMethod ISNA_CM = new CalculationMethod(15, 15);
        public static CalculationMethod UIK_CM  = new CalculationMethod(18, 18);
        public static CalculationMethod MWL_CM  = new CalculationMethod(18, 17);
        public static CalculationMethod UMLQ_CM = new CalculationMethod(19, 19);
        public static CalculationMethod EGA_CM  = new CalculationMethod(19.5, 17.5);

        private string _name;
        private double _angleFajr;
        private double _angleIsha;

        public double AngleFajr
        {
            get { return _angleFajr; }
            set { _angleFajr = value; }
        }

        public double AngleIsha
        {
            get { return _angleIsha; }
            set { _angleIsha = value; }
        }

        public CalculationMethod(double angleFajr, double angleIsha)
        {
            _angleFajr = angleFajr;
            _angleIsha = angleIsha;
        }
        // ISNA, MWL: Muslim World League, EGA: Egyption General Authority, IUK: Islamic University Karatchi, UALQ: Umm AlQurra-->
        public static CalculationMethod SelectedCalculationMethod
        {
            get
            {
                CalculationMethod CMToReturn;
                switch (AppSettings.CalcMethod.ToLower())
                {
                    case ("isna"):
                        CMToReturn = ISNA_CM;
                        break;
                    case ("mwl"):
                        CMToReturn = MWL_CM;
                        break;
                    case("ega"):
                        CMToReturn = EGA_CM;
                        break;
                    case("iuk"):
                        CMToReturn = ISNA_CM;
                        break;
                    case("uaiq"):
                        CMToReturn = UMLQ_CM;
                        break;
                    default:
                        CMToReturn = UMLQ_CM;
                        break;
                }

                return(CMToReturn);
            }

        }
    }
}
