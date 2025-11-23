using System;
using System.Globalization;
using System.Collections.Generic;
using System.Text;

namespace iPrayer
{
    class Location
    {
        // double longitude,double latitude, double timeZone
        private string _name;
        private double _latitude;
        private double _longitude;
        private double _timeZone;
        private double _height;

        private bool _dayLightSaving;

        public bool DayLightSavig
        {
            get { return _dayLightSaving; }
            set { _dayLightSaving = value; }
        }

        public double Height
        {
            get { return _height; }
            set { _height = value; }
        }

        public double Latitude
        {
            get { return _latitude; }
            set { _latitude = value; }
        }

        public double Longitude
        {
            get { return _longitude; }
            set { _longitude = value; }
        }

        public double TimeZone
        {
            get { return _timeZone; }
            set { _timeZone = value; }
        }

        public Location()
        :this(AppSettings.Long, AppSettings.Lat, AppSettings.TimeZone, AppSettings.Height, AppSettings.DayLightSaving)
        {

        }

        public Location(double longitude, double latitude, double timeZone, double height, bool dayLightSaving)
            : this(longitude, latitude, timeZone, height)
        {
            _dayLightSaving = dayLightSaving;
        }

        public Location(double longitude, double latitude, double timeZone, double height)
        {
            _longitude = longitude;
            _latitude = latitude;
            _timeZone = timeZone;
            _height = height;

            if (AppSettings.AutoCheckDayLightSaving) autoSetDLS();
            if (AppSettings.AutoGetTimeZone) autoSetTimeZone();
        }

        public void autoSetTimeZone()
        {
            DateTime curDate = DateTime.Now;
            string timeZoneStr = System.TimeZone.CurrentTimeZone.GetUtcOffset(curDate).ToString();

            string[] timeZoneArray = timeZoneStr.Split(new char[] { ':' });

            double timeZoneHour = double.Parse(timeZoneArray[0]);
            double timeZoneMinute = double.Parse(timeZoneArray[1])/60; // get decimal format

            _timeZone = timeZoneHour + timeZoneMinute;
            if (_dayLightSaving) _timeZone -= 1;
       }

        public void autoSetDLS()
        {
            DateTime curDate = DateTime.Now;
            _dayLightSaving = System.TimeZone.CurrentTimeZone.IsDaylightSavingTime(curDate);
        }
    }
}
