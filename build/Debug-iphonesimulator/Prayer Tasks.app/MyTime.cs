using System;
using System.Globalization;
using System.Collections.Generic;
using System.Text;

namespace iPrayer
{
    class MyTime
    {
        private int _hour;
        private int _minute;
        private int _second;

        public int Hour
        {
            get { return _hour; }
            set { _hour = value; }            
        }

        public int Minute
        {
            get { return _minute; }
            set { _minute = value; } 
        }

        public int Second
        {
            get { return _second; }
            set { _second = value; }
        }


        public MyTime()
        {
        }

        public MyTime(double hour)
        {
            _hour = (int)hour;
            hour -= _hour;
            hour *= 60;
            _minute = (int)hour;
            hour -= _minute;
            hour *= 60;
            _second = (int)hour;
        }

        public MyTime(int second, int minute, int hour)
        {
            _second = second;
            _minute = minute;
            _hour = hour;
        }

        private string addZero(int input)
        {
            if (input < 10)
            {
                return ("0" + input.ToString().Trim());
            }
            else
            {
                return (input.ToString().Trim());
            }

        }

        public override string ToString()
        {
            return toString();
        }

        public string toString()
        {
            string timeStr = string.Empty;
            bool PM = true;
            if (_hour > 12)
            {
                timeStr = (_hour - 12).ToString();

            }
            else if (_hour == 0)
            {
                timeStr = "12";
                PM = false;
            }
            else if (_hour == 12)
            {
                timeStr = _hour.ToString();
            }
            else
            {
                timeStr = _hour.ToString();
                PM = false;
            }
            timeStr += ":" + addZero(_minute) + " " + (PM == true ? "P" : "A");
            return (timeStr);
        }        
    }
}
