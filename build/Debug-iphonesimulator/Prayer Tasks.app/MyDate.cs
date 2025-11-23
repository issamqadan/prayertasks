using System;
using System.Collections.Generic;
using System.Text;

namespace iPrayer
{
    class MyDate
    {

        private static int[] MONTH_DAYS = { 31, 28, 31, 30, 31, 30, 31, 31, 30,
      31, 30, 31 };

        private int day;

        private int month;

        private int year;

        public MyDate()
        {
            //();
        }

        public MyDate(int day, int month, int year)
        {
            //super();
            this.day = day;
            this.month = month;
            this.year = year;
        }

        public int getDay()
        {
            return day;
        }

        public void setDay(int day)
        {
            this.day = day;
        }

        public int getMonth()
        {
            return month;
        }

        public void setMonth(int month)
        {
            this.month = month;
        }

        public int getYear()
        {
            return year;
        }

        public void setYear(int year)
        {
            this.year = year;
        }

        public int getYearDay()
        {
            int days = 0;
            for (int i = 1; i < month; ++i)
            {
                if (i != 2)
                    days += MONTH_DAYS[i];
                else
                {
                    // Special check for February
                    if ((year % 4) == 0)
                        days += 29;
                    else
                        days += 28;
                }
            }
            days += day;
            return days;
        }

        public string toString()
        {
            return (year + ":" + month + ":" + day);
        }
    }

}
