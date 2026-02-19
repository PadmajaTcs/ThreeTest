/**
 * 
 */
package com.workday.custom.intIcscAllowances;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.TimeZone;

/**
 * @author john.smail
 *
 */
public class DateUtils {

	private static SimpleDateFormat xmlDateWithZoneFormat = new SimpleDateFormat("yyyy-MM-ddXXX");
	private static SimpleDateFormat xmlDateTimeWithZoneFormat = new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSSXXX");
	private static SimpleDateFormat jsonDateWithoutZoneFormat = new SimpleDateFormat("yyyy-MM-dd");
	private static SimpleDateFormat jsonDateTimeWithZoneFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSSZ");
	
	public DateUtils() {}
	
	//createDate methods accept months as 1-based instead of 0-based
	
	public static Date now() {
		return Calendar.getInstance().getTime();
	}
	
	public static Date createDate(int year, int month, int day) {
		return createDate(year, month, day, 0, 0, 0, 0, TimeZone.getDefault());
	}
	
	public static Date createDate(int year, int month, int day, String timezone) {
		return createDate(year, month, day, 0, 0, 0, 0, TimeZone.getTimeZone(timezone));
	}
	
	public static Date createDate(int year, int month, int day, TimeZone tz) {
		return createDate(year, month, day, 0, 0, 0, 0, tz);
	}
	
	public static Date createDate(int year, int month, int day, int hour, int minute, int second, int milliseconds) {
		return createDate(year, month, day, hour, minute, second, milliseconds, TimeZone.getDefault());
	}

	public static Date createDate(int year, int month, int day, int hour, int minute, int second, int milliseconds, String timezone) {
		return createDate(year, month, day, hour, minute, second, milliseconds, TimeZone.getTimeZone(timezone));
	}

	public static Date createDate(int year, int month, int day, int hour, int minute, int second, int milliseconds, TimeZone tz) {
		Calendar cal = Calendar.getInstance();
		cal.setTimeZone(tz);

		cal.set(year, month - 1, day, hour, minute, second);
		cal.set(Calendar.MILLISECOND, milliseconds);
		
		return cal.getTime();
	}
	
	public static Date convertXmlStringToDate(String dateAsXmlString) throws ParseException {
		return xmlDateWithZoneFormat.parse(dateAsXmlString);
	}
	
	public static String convertDateToXmlString(Date dateAsDate) {
		return xmlDateWithZoneFormat.format(dateAsDate);
	}
	
	public static Date convertXmlStringToDateTime(String datetimeAsXmlString) throws ParseException {
		return xmlDateTimeWithZoneFormat.parse(datetimeAsXmlString);
	}
	
	public static String convertDateTimeToXmlString(Date datetimeAsDate) {
		return xmlDateTimeWithZoneFormat.format(datetimeAsDate);
	}
	
	public static Date convertJsonStringToDate(String dateAsString) throws ParseException {
		return jsonDateWithoutZoneFormat.parse(dateAsString);
	}
	
	public static String convertDateToJsonString(Date dateAsDate) {
		return jsonDateWithoutZoneFormat.format(dateAsDate);
	}
	
	public static Date convertJsonStringToDateTime(String datetimeAsJsonString) throws ParseException {
		return jsonDateTimeWithZoneFormat.parse(datetimeAsJsonString);
	}
	
	public static String convertDateTimeToJsonString(Date datetimeAsDate) {
		return jsonDateTimeWithZoneFormat.format(datetimeAsDate);
	}
	
	public static Date addDaysToDate(Date originalDate, int daysToAdd) {
		Calendar cal = Calendar.getInstance();
		cal.setTime(originalDate);
		cal.add(Calendar.DAY_OF_MONTH, daysToAdd);
		
		return cal.getTime();
	}
	
	public static Date addMonthsToDate(Date originalDate, int monthsToAdd) {
		Calendar cal = Calendar.getInstance();
		cal.setTime(originalDate);
		cal.add(Calendar.MONTH, monthsToAdd);
		
		return cal.getTime();
	}
	
	public static Date addSecondsToDate(Date originalDate, int secondsToAdd) {
		Calendar cal = Calendar.getInstance();
		cal.setTime(originalDate);
		cal.add(Calendar.SECOND, secondsToAdd);
		
		return cal.getTime();
	}
	
	public static boolean isDateAfter(Date originalDate, Date comparisonDate) {
		if (originalDate == null && comparisonDate != null) {
			return true;
		} else if (originalDate != null && comparisonDate != null) {
			return originalDate.compareTo(comparisonDate) < 0;
		} else {
			return false;
		}
	}
	
	public static boolean isDateBefore(Date originalDate, Date comparisonDate) {
		if (originalDate != null && comparisonDate != null) {
			return originalDate.compareTo(comparisonDate) > 0;
		} else if (originalDate == null && comparisonDate != null) {
			return true;
		} else {
			return false;
		}
	}
	
	public static boolean isDateSame(Date originalDate, Date comparisonDate) {
		if (originalDate != null && comparisonDate != null) {
			return originalDate.compareTo(comparisonDate) == 0;
		} else if (originalDate == null && comparisonDate == null) {
			return true;
		} else {
			return false;
		}
	}
	
	public static boolean isDateOnOrAfter(Date originalDate, Date comparisonDate) {
		if (originalDate == null && comparisonDate != null) {
			return true;
		} else if (originalDate != null && comparisonDate != null) {
			return originalDate.compareTo(comparisonDate) <= 0;
		} else {
			return false;
		}
	}
	
	public static boolean isDateOnOrBefore(Date originalDate, Date comparisonDate) {
		if (originalDate != null && comparisonDate != null) {
			return originalDate.compareTo(comparisonDate) >= 0;
		} else if (originalDate == null && comparisonDate != null) {
			return true;
		} else {
			return false;
		}
	}
	
	public static Date nextDayAtMidnight(Date originalDate) {
		return truncateDateTimeToDate(addDaysToDate(originalDate, 1));
	}
	
	public static Date truncateDateTimeToDate(Date originalDateTime) {
		Calendar cal = Calendar.getInstance();
		cal.setTime(originalDateTime);
		cal.set(Calendar.HOUR_OF_DAY, 0);
		cal.set(Calendar.MINUTE, 0);
		cal.set(Calendar.SECOND, 0);
		cal.set(Calendar.MILLISECOND, 0);
		
		return cal.getTime();
	}
	
	public static boolean isDateBetweenDates(Date rangeStartDate, Date rangeEndDate, Date comparisonDate) {
		return isDateOnOrAfter(rangeStartDate, comparisonDate) && isDateOnOrBefore(rangeEndDate, comparisonDate);
	}

	public static Date getFirstDayOfYear(String xmlDate) throws ParseException {
		Calendar cal = Calendar.getInstance();
		cal.setTime(convertXmlStringToDate(xmlDate));
		cal.set(Calendar.DATE, 1);
		cal.set(Calendar.MONTH, Calendar.JANUARY);
		
		return cal.getTime();
	}

	public static Date getLastDayOfYear(String xmlDate) throws ParseException {
		Calendar cal = Calendar.getInstance();
		cal.setTime(convertXmlStringToDate(xmlDate));
		cal.set(Calendar.MONTH, Calendar.DECEMBER);
		cal.set(Calendar.DATE, 31);
		
		return cal.getTime();
	}
	
	public static Date getFirstDayOfNextMonth(Date originalDate) {
		Calendar cal = Calendar.getInstance();
		cal.setTime(originalDate);
		cal.set(Calendar.DATE, 1);
		cal.add(Calendar.MONTH, 1);
		
		return cal.getTime();
	}
	
	public static int getYear(Date originalDate) {
		Calendar cal = Calendar.getInstance();
		cal.setTime(originalDate);
		return cal.get(Calendar.YEAR);
	}
	
	public static boolean isMonth(Date originalDate, int month) {
		if (originalDate == null) {
			return false;
		} else {
			Calendar cal = Calendar.getInstance();
			cal.setTime(originalDate);
			return cal.get(Calendar.MONTH) == month;
		}
	}
	
	public static boolean isMonthJanuary(Date originalDate) {
		return isMonth(originalDate, Calendar.JANUARY);
	}
	
	public static boolean isMonthFebruary(Date originalDate) {
		return isMonth(originalDate, Calendar.FEBRUARY);
	}
	
	public static boolean isMonthMarch(Date originalDate) {
		return isMonth(originalDate, Calendar.MARCH);
	}
	
	public static boolean isMonthApril(Date originalDate) {
		return isMonth(originalDate, Calendar.APRIL);
	}
	
	public static boolean isMonthMay(Date originalDate) {
		return isMonth(originalDate, Calendar.MAY);
	}
	
	public static boolean isMonthJune(Date originalDate) {
		return isMonth(originalDate, Calendar.JUNE);
	}
	
	public static boolean isMonthJuly(Date originalDate) {
		return isMonth(originalDate, Calendar.JULY);
	}
	
	public static boolean isMonthAugust(Date originalDate) {
		return isMonth(originalDate, Calendar.AUGUST);
	}
	
	public static boolean isMonthSeptember(Date originalDate) {
		return isMonth(originalDate, Calendar.SEPTEMBER);
	}
	
	public static boolean isMonthOctober(Date originalDate) {
		return isMonth(originalDate, Calendar.OCTOBER);
	}
	
	public static boolean isMonthNovember(Date originalDate) {
		return isMonth(originalDate, Calendar.NOVEMBER);
	}
	
	public static boolean isMonthDecember(Date originalDate) {
		return isMonth(originalDate, Calendar.DECEMBER);
	}
}
