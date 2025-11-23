using System;
using System.Collections.Generic;
using System.Text;

namespace iPrayer
{
    class Calculation   // base class for different calculation formulas.
    {
        // derived classes MUST calculate this value
        //
        public virtual double Z
        {
            get {return(0);}
        }

        // derived classes MUST calculate this value
        //
        public virtual double VD
        {
            get{return(0);}
        }

        // derived classes MUST calculate this value
        //
        public virtual double U
        {
           get{return(0);}
        }

        // derived classes MUST calculate this value
        //
        public virtual double W
        {
            get{return(0);}
        }

        // derived classes MUST calculate this value
        //
        public virtual double VN
        {
            get{return(0);}
        }

        public MyTime[] _prayerTimes = new MyTime[6];

        public string Fajr
        {
            get { return(_prayerTimes[0].toString());}
        }

        public string Sunrise
        {
            get { return (_prayerTimes[1].toString()); }
        }

        public string Thohr
        {
            get { return (_prayerTimes[2].toString()); }
        }

        public string Aser
        {
            get { return (_prayerTimes[3].toString()); }
        }

        public string Magrib
        {
            get { return (_prayerTimes[4].toString()); }
        }

        public string Isha
        {
            get { return (_prayerTimes[5].toString()); }
        }

        public void setPrayerTimes()
        {
            _prayerTimes[0] = new MyTime(Z - VD);
            _prayerTimes[1] = new MyTime(Z - U);
            _prayerTimes[2] = new MyTime(Z);
            _prayerTimes[3] = new MyTime(Z + W);
            _prayerTimes[4] = new MyTime(Z + U);
            _prayerTimes[5] = new MyTime(Z + VN);

            ActivePrayerTimes = _prayerTimes;
        }

        private bool _dls;

        // must be implemented by the derived class
        //
        public MyTime[] ActivePrayerTimes;

        public int sign(int num)
        {
            return (num > 0 ? 1 : -1);
        }

        // derived classes MUST perform this calculatation
        //
        public virtual MyTime[] performCalculation(Location location, CalculationMethod calcMethod, MyDate day)
        {
            return (performCalculation(location.Longitude, location.Latitude, location.TimeZone, location.Height, calcMethod.AngleFajr, calcMethod.AngleIsha, day, location.DayLightSavig));
        }

        // derived classes MUST perform this calculatation
        //
        public virtual MyTime[] performCalculation(Location location, double gd, double gn,
            MyDate day)
        {
            return (performCalculation(location.Longitude, location.Latitude, location.TimeZone, location.Height, gd, gn, day, location.DayLightSavig));
        }

        // derived classes MUST perform this calculatation
        //
        public virtual MyTime[] performCalculation(double longitude,
            double latitude, double timeZone, double height, double gd, double gn,
            MyDate day, bool dls)
        {
            _dls = dls;
            return (null);

        }

        
    }
}
