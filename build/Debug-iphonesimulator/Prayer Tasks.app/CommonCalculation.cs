using System;
using System.Collections.Generic;
using System.Text;

namespace iPrayer
{
    class CommonCalculation: Calculation // deriving class needs to calculate _z, _vd, _u, _w, 
                                         // and _vn and must return back Array of MyTime
    {
        private double _z;
        private double _vd; 
        private double _u;
        private double _w;
        private double _vn;

        public override double Z
        {
            get { return(_z);}
        }
        public override double VD
        {
            get { return (_vd); }
        }
        public override double U
        {
            get { return (_u); }
        }
        public override double W
        {
            get { return (_w); }
        }
        public override double VN
        {
            get { return (_vn); }
        }


        public override MyTime[] performCalculation(double longitude,
            double latitude, double timeZone, double height, double gd, double gn,
            MyDate day, bool dls)
        {
            double d, t, r, g, beta; //z, u, vd, vn, w;
            int Sh = 1;
            int J = day.getYearDay();
            beta = 2 * Math.PI * J / 365;
            d = (180 / Math.PI)
                * (0.006918 - 0.399912 * Math.Cos(beta) + 0.070257 * Math.Sin(beta)
                    - 0.006758 * Math.Cos(2 * beta) + 0.000907 * Math.Sin(2 * beta)
                    - 0.002697 * Math.Cos(3 * beta) + 0.001480 * Math.Sin(3 * beta));
            t = 229.18 * (0.000075 + 0.001868 * Math.Cos(beta) - 0.032077
                * Math.Sin(beta) - 0.014615 * Math.Cos(2 * beta) - 0.040849 * Math
                .Sin(2 * beta));
            r = 15 * timeZone;
            g = 18;

            _z = 12 + (r - longitude) / 15 - t / 60;
            _u = 180
                / (15 * Math.PI)
                * Math.Acos((Math.Sin((-0.833 - 0.0347 * sign((int)height)
                    * Math.Sqrt(height * sign((int)height)))
                    * Math.PI / 180) - Math.Sin(d * Math.PI / 180)
                    * Math.Sin(latitude * Math.PI / 180))
                    / (Math.Cos(d * Math.PI / 180) * Math.Cos(latitude * Math.PI
                        / 180)));
            _vd = 180
                / (15 * Math.PI)
                * Math.Acos((-1 * Math.Sin(gd * Math.PI / 180) - Math.Sin(d
                    * Math.PI / 180)
                    * Math.Sin(latitude * Math.PI / 180))
                    / (Math.Cos(d * Math.PI / 180) * Math.Cos(latitude * Math.PI
                        / 180)));
            _vn = 180
                / (15 * Math.PI)
                * Math.Acos((-1 * Math.Sin(gn * Math.PI / 180) - Math.Sin(d
                    * Math.PI / 180)
                    * Math.Sin(latitude * Math.PI / 180))
                    / (Math.Cos(d * Math.PI / 180) * Math.Cos(latitude * Math.PI
                        / 180)));
            _w = 180
                / (15 * Math.PI)
                * Math.Acos((Math.Sin(Math.Atan(1 / (Sh + Math.Tan(Math
                    .Abs(latitude - d)
                    * Math.PI / 180)))) - Math.Sin(d * Math.PI / 180)
                    * Math.Sin(latitude * Math.PI / 180))
                    / (Math.Cos(d * Math.PI / 180) * Math.Cos(latitude * Math.PI
                        / 180)));

            setPrayerTimes(); // base method

            if (dls)
            {
                for (int i = 0; i < _prayerTimes.Length; ++i)
                {
                    int curHour = _prayerTimes[i].Hour;
                    _prayerTimes[i].Hour += 1;
                }
            }

            return (_prayerTimes);

        }

    }
}
