package go.time;
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    * The reference time, in numerical order.
**/
var layout : go.GoString = ("01/02 03:04:05PM \'06 -0700" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var aNSIC : go.GoString = ("Mon Jan _2 15:04:05 2006" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var unixDate : go.GoString = ("Mon Jan _2 15:04:05 MST 2006" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var rubyDate : go.GoString = ("Mon Jan 02 15:04:05 -0700 2006" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var rFC822 : go.GoString = ("02 Jan 06 15:04 MST" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    * RFC822 with numeric zone
**/
var rFC822Z : go.GoString = ("02 Jan 06 15:04 -0700" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var rFC850 : go.GoString = ("Monday, 02-Jan-06 15:04:05 MST" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var rFC1123 : go.GoString = ("Mon, 02 Jan 2006 15:04:05 MST" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    * RFC1123 with numeric zone
**/
var rFC1123Z : go.GoString = ("Mon, 02 Jan 2006 15:04:05 -0700" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var rFC3339 : go.GoString = ("2006-01-02T15:04:05Z07:00" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var rFC3339Nano : go.GoString = ("2006-01-02T15:04:05.999999999Z07:00" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var kitchen : go.GoString = ("3:04PM" : go.GoString);
/**
    * Handy time stamps.
    
    
**/
var stamp : go.GoString = ("Jan _2 15:04:05" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var stampMilli : go.GoString = ("Jan _2 15:04:05.000" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var stampMicro : go.GoString = ("Jan _2 15:04:05.000000" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var stampNano : go.GoString = ("Jan _2 15:04:05.000000000" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var dateTime : go.GoString = ("2006-01-02 15:04:05" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var dateOnly : go.GoString = ("2006-01-02" : go.GoString);
/**
    * These are predefined layouts for use in Time.Format and time.Parse.
    * The reference time used in these layouts is the specific time stamp:
    * 
    * 	01/02 03:04:05PM '06 -0700
    * 
    * (January 2, 15:04:05, 2006, in time zone seven hours west of GMT).
    * That value is recorded as the constant named Layout, listed below. As a Unix
    * time, this is 1136239445. Since MST is GMT-0700, the reference would be
    * printed by the Unix date command as:
    * 
    * 	Mon Jan 2 15:04:05 MST 2006
    * 
    * It is a regrettable historic error that the date uses the American convention
    * of putting the numerical month before the day.
    * 
    * The example for Time.Format demonstrates the working of the layout string
    * in detail and is a good reference.
    * 
    * Note that the RFC822, RFC850, and RFC1123 formats should be applied
    * only to local times. Applying them to UTC times will use "UTC" as the
    * time zone abbreviation, while strictly speaking those RFCs require the
    * use of "GMT" in that case.
    * In general RFC1123Z should be used instead of RFC1123 for servers
    * that insist on that format, and RFC3339 should be preferred for new protocols.
    * RFC3339, RFC822, RFC822Z, RFC1123, and RFC1123Z are useful for formatting;
    * when used with time.Parse they do not accept all the time formats
    * permitted by the RFCs and they do accept time formats not formally defined.
    * The RFC3339Nano format removes trailing zeros from the seconds field
    * and thus may not sort correctly once formatted.
    * 
    * Most programs can use one of the defined constants as the layout passed to
    * Format or Parse. The rest of this comment can be ignored unless you are
    * creating a custom layout string.
    * 
    * To define your own format, write down what the reference time would look like
    * formatted your way; see the values of constants like ANSIC, StampMicro or
    * Kitchen for examples. The model is to demonstrate what the reference time
    * looks like so that the Format and Parse methods can apply the same
    * transformation to a general time value.
    * 
    * Here is a summary of the components of a layout string. Each element shows by
    * example the formatting of an element of the reference time. Only these values
    * are recognized. Text in the layout string that is not recognized as part of
    * the reference time is echoed verbatim during Format and expected to appear
    * verbatim in the input to Parse.
    * 
    * 	Year: "2006" "06"
    * 	Month: "Jan" "January" "01" "1"
    * 	Day of the week: "Mon" "Monday"
    * 	Day of the month: "2" "_2" "02"
    * 	Day of the year: "__2" "002"
    * 	Hour: "15" "3" "03" (PM or AM)
    * 	Minute: "4" "04"
    * 	Second: "5" "05"
    * 	AM/PM mark: "PM"
    * 
    * Numeric time zone offsets format as follows:
    * 
    * 	"-0700"     ±hhmm
    * 	"-07:00"    ±hh:mm
    * 	"-07"       ±hh
    * 	"-070000"   ±hhmmss
    * 	"-07:00:00" ±hh:mm:ss
    * 
    * Replacing the sign in the format with a Z triggers
    * the ISO 8601 behavior of printing Z instead of an
    * offset for the UTC zone. Thus:
    * 
    * 	"Z0700"      Z or ±hhmm
    * 	"Z07:00"     Z or ±hh:mm
    * 	"Z07"        Z or ±hh
    * 	"Z070000"    Z or ±hhmmss
    * 	"Z07:00:00"  Z or ±hh:mm:ss
    * 
    * Within the format string, the underscores in "_2" and "__2" represent spaces
    * that may be replaced by digits if the following number has multiple digits,
    * for compatibility with fixed-width Unix time formats. A leading zero represents
    * a zero-padded value.
    * 
    * The formats __2 and 002 are space-padded and zero-padded
    * three-character day of year; there is no unpadded day of year format.
    * 
    * A comma or decimal point followed by one or more zeros represents
    * a fractional second, printed to the given number of decimal places.
    * A comma or decimal point followed by one or more nines represents
    * a fractional second, printed to the given number of decimal places, with
    * trailing zeros removed.
    * For example "15:04:05,000" or "15:04:05.000" formats or parses with
    * millisecond precision.
    * 
    * Some valid layouts are invalid time values for time.Parse, due to formats
    * such as _ for space padding and Z for zone information.
    
    
**/
var timeOnly : go.GoString = ("15:04:05" : go.GoString);
/**
    
    
    
**/
var january : Month = 1i64;
/**
    
    
    
**/
var february : Month = 2i64;
/**
    
    
    
**/
var march : Month = 3i64;
/**
    
    
    
**/
var april : Month = 4i64;
/**
    
    
    
**/
var may : Month = 5i64;
/**
    
    
    
**/
var june : Month = 6i64;
/**
    
    
    
**/
var july : Month = 7i64;
/**
    
    
    
**/
var august : Month = 8i64;
/**
    
    
    
**/
var september : Month = 9i64;
/**
    
    
    
**/
var october : Month = 10i64;
/**
    
    
    
**/
var november : Month = 11i64;
/**
    
    
    
**/
var december : Month = 12i64;
/**
    
    
    
**/
var sunday : Weekday = 0i64;
/**
    
    
    
**/
var monday : Weekday = 1i64;
/**
    
    
    
**/
var tuesday : Weekday = 2i64;
/**
    
    
    
**/
var wednesday : Weekday = 3i64;
/**
    
    
    
**/
var thursday : Weekday = 4i64;
/**
    
    
    
**/
var friday : Weekday = 5i64;
/**
    
    
    
**/
var saturday : Weekday = 6i64;
/**
    * Common durations. There is no definition for units of Day or larger
    * to avoid confusion across daylight savings time zone transitions.
    * 
    * To count the number of units in a Duration, divide:
    * 
    * 	second := time.Second
    * 	fmt.Print(int64(second/time.Millisecond)) // prints 1000
    * 
    * To convert an integer number of units to a Duration, multiply:
    * 
    * 	seconds := 10
    * 	fmt.Print(time.Duration(seconds)*time.Second) // prints 10s
    
    
**/
var nanosecond : Duration = 1i64;
/**
    * Common durations. There is no definition for units of Day or larger
    * to avoid confusion across daylight savings time zone transitions.
    * 
    * To count the number of units in a Duration, divide:
    * 
    * 	second := time.Second
    * 	fmt.Print(int64(second/time.Millisecond)) // prints 1000
    * 
    * To convert an integer number of units to a Duration, multiply:
    * 
    * 	seconds := 10
    * 	fmt.Print(time.Duration(seconds)*time.Second) // prints 10s
    
    
**/
var microsecond : Duration = 1000i64;
/**
    * Common durations. There is no definition for units of Day or larger
    * to avoid confusion across daylight savings time zone transitions.
    * 
    * To count the number of units in a Duration, divide:
    * 
    * 	second := time.Second
    * 	fmt.Print(int64(second/time.Millisecond)) // prints 1000
    * 
    * To convert an integer number of units to a Duration, multiply:
    * 
    * 	seconds := 10
    * 	fmt.Print(time.Duration(seconds)*time.Second) // prints 10s
    
    
**/
var millisecond : Duration = 1000000i64;
/**
    * Common durations. There is no definition for units of Day or larger
    * to avoid confusion across daylight savings time zone transitions.
    * 
    * To count the number of units in a Duration, divide:
    * 
    * 	second := time.Second
    * 	fmt.Print(int64(second/time.Millisecond)) // prints 1000
    * 
    * To convert an integer number of units to a Duration, multiply:
    * 
    * 	seconds := 10
    * 	fmt.Print(time.Duration(seconds)*time.Second) // prints 10s
    
    
**/
var second : Duration = 1000000000i64;
/**
    * Common durations. There is no definition for units of Day or larger
    * to avoid confusion across daylight savings time zone transitions.
    * 
    * To count the number of units in a Duration, divide:
    * 
    * 	second := time.Second
    * 	fmt.Print(int64(second/time.Millisecond)) // prints 1000
    * 
    * To convert an integer number of units to a Duration, multiply:
    * 
    * 	seconds := 10
    * 	fmt.Print(time.Duration(seconds)*time.Second) // prints 10s
    
    
**/
var minute : Duration = 60000000000i64;
/**
    * Common durations. There is no definition for units of Day or larger
    * to avoid confusion across daylight savings time zone transitions.
    * 
    * To count the number of units in a Duration, divide:
    * 
    * 	second := time.Second
    * 	fmt.Print(int64(second/time.Millisecond)) // prints 1000
    * 
    * To convert an integer number of units to a Duration, multiply:
    * 
    * 	seconds := 10
    * 	fmt.Print(time.Duration(seconds)*time.Second) // prints 10s
    
    
**/
var hour : Duration = 3600000000000i64;
/**
    * UTC represents Universal Coordinated Time (UTC).
    
    
**/
var uTC(get, set) : go.Ref<go._internal.time.Time_location.Location>;
private function get_uTC():go.Ref<go._internal.time.Time_location.Location> return go._internal.time.Time_utc.uTC;
private function set_uTC(v:go.Ref<go._internal.time.Time_location.Location>):go.Ref<go._internal.time.Time_location.Location> {
    go._internal.time.Time_utc.uTC = v;
    return v;
}
/**
    * Local represents the system's local time zone.
    * On Unix systems, Local consults the TZ environment
    * variable to find the time zone to use. No TZ means
    * use the system default /etc/localtime.
    * TZ="" means use UTC.
    * TZ="foo" means use file foo in the system timezone directory.
    
    
**/
var local(get, set) : go.Ref<go._internal.time.Time_location.Location>;
private function get_local():go.Ref<go._internal.time.Time_location.Location> return go._internal.time.Time_local.local;
private function set_local(v:go.Ref<go._internal.time.Time_location.Location>):go.Ref<go._internal.time.Time_location.Location> {
    go._internal.time.Time_local.local = v;
    return v;
}
/**
    * ParseError describes a problem parsing a time string.
    
    
    * @see https://pkg.go.dev/time/#ParseError
**/
@:eager typedef ParseError = go._internal.time.Time_parseerror.ParseError;
/**
    * The Timer type represents a single event.
    * When the Timer expires, the current time will be sent on C,
    * unless the Timer was created by AfterFunc.
    * A Timer must be created with NewTimer or AfterFunc.
    
    
    * @see https://pkg.go.dev/time/#Timer
**/
@:eager typedef Timer = go._internal.time.Time_timer.Timer;
/**
    * A Ticker holds a channel that delivers “ticks” of a clock
    * at intervals.
    
    
    * @see https://pkg.go.dev/time/#Ticker
**/
@:eager typedef Ticker = go._internal.time.Time_ticker.Ticker;
/**
    * A Time represents an instant in time with nanosecond precision.
    * 
    * Programs using times should typically store and pass them as values,
    * not pointers. That is, time variables and struct fields should be of
    * type time.Time, not *time.Time.
    * 
    * A Time value can be used by multiple goroutines simultaneously except
    * that the methods GobDecode, UnmarshalBinary, UnmarshalJSON and
    * UnmarshalText are not concurrency-safe.
    * 
    * Time instants can be compared using the Before, After, and Equal methods.
    * The Sub method subtracts two instants, producing a Duration.
    * The Add method adds a Time and a Duration, producing a Time.
    * 
    * The zero value of type Time is January 1, year 1, 00:00:00.000000000 UTC.
    * As this time is unlikely to come up in practice, the IsZero method gives
    * a simple way of detecting a time that has not been initialized explicitly.
    * 
    * Each Time has associated with it a Location, consulted when computing the
    * presentation form of the time, such as in the Format, Hour, and Year methods.
    * The methods Local, UTC, and In return a Time with a specific location.
    * Changing the location in this way changes only the presentation; it does not
    * change the instant in time being denoted and therefore does not affect the
    * computations described in earlier paragraphs.
    * 
    * Representations of a Time value saved by the GobEncode, MarshalBinary,
    * MarshalJSON, and MarshalText methods store the Time.Location's offset, but not
    * the location name. They therefore lose information about Daylight Saving Time.
    * 
    * In addition to the required “wall clock” reading, a Time may contain an optional
    * reading of the current process's monotonic clock, to provide additional precision
    * for comparison or subtraction.
    * See the “Monotonic Clocks” section in the package documentation for details.
    * 
    * Note that the Go == operator compares not just the time instant but also the
    * Location and the monotonic clock reading. Therefore, Time values should not
    * be used as map or database keys without first guaranteeing that the
    * identical Location has been set for all values, which can be achieved
    * through use of the UTC or Local method, and that the monotonic clock reading
    * has been stripped by setting t = t.Round(0). In general, prefer t.Equal(u)
    * to t == u, since t.Equal uses the most accurate comparison available and
    * correctly handles the case when only one of its arguments has a monotonic
    * clock reading.
    
    
    * @see https://pkg.go.dev/time/#Time
**/
@:eager typedef Time_ = go._internal.time.Time_time.Time;
/**
    * A Location maps time instants to the zone in use at that time.
    * Typically, the Location represents the collection of time offsets
    * in use in a geographical area. For many Locations the time offset varies
    * depending on whether daylight savings time is in use at the time instant.
    
    
    * @see https://pkg.go.dev/time/#Location
**/
@:eager typedef Location = go._internal.time.Time_location.Location;
/**
    * A Month specifies a month of the year (January = 1, ...).
    * @see https://pkg.go.dev/time/#Month
**/
@:eager typedef Month = go._internal.time.Time_month.Month;
/**
    * A Weekday specifies a day of the week (Sunday = 0, ...).
    * @see https://pkg.go.dev/time/#Weekday
**/
@:eager typedef Weekday = go._internal.time.Time_weekday.Weekday;
/**
    * A Duration represents the elapsed time between two instants
    * as an int64 nanosecond count. The representation limits the
    * largest representable duration to approximately 290 years.
    * @see https://pkg.go.dev/time/#Duration
**/
@:eager typedef Duration = go._internal.time.Time_duration.Duration;
@:eager typedef ParseError_asInterface = go._internal.time.Time_parseerror_asinterface.ParseError_asInterface;
@:eager typedef ParseErrorPointer = go._internal.time.Time_parseerrorpointer.ParseErrorPointer;
@:eager typedef Timer_asInterface = go._internal.time.Time_timer_asinterface.Timer_asInterface;
@:eager typedef TimerPointer = go._internal.time.Time_timerpointer.TimerPointer;
@:eager typedef Ticker_asInterface = go._internal.time.Time_ticker_asinterface.Ticker_asInterface;
@:eager typedef TickerPointer = go._internal.time.Time_tickerpointer.TickerPointer;
@:eager typedef Time_asInterface = go._internal.time.Time_time_asinterface.Time_asInterface;
@:eager typedef TimePointer = go._internal.time.Time_timepointer.TimePointer;
@:eager typedef Location_asInterface = go._internal.time.Time_location_asinterface.Location_asInterface;
@:eager typedef LocationPointer = go._internal.time.Time_locationpointer.LocationPointer;
@:eager typedef Month_asInterface = go._internal.time.Time_month_asinterface.Month_asInterface;
@:eager typedef MonthPointer = go._internal.time.Time_monthpointer.MonthPointer;
@:eager typedef Weekday_asInterface = go._internal.time.Time_weekday_asinterface.Weekday_asInterface;
@:eager typedef WeekdayPointer = go._internal.time.Time_weekdaypointer.WeekdayPointer;
@:eager typedef Duration_asInterface = go._internal.time.Time_duration_asinterface.Duration_asInterface;
@:eager typedef DurationPointer = go._internal.time.Time_durationpointer.DurationPointer;
@:eager typedef ParseErrorPointer_asInterface = go._internal.time.Time_parseerrorpointer_asinterface.ParseErrorPointer_asInterface;
@:eager typedef ParseErrorPointerPointer = go._internal.time.Time_parseerrorpointerpointer.ParseErrorPointerPointer;
@:eager typedef TimerPointer_asInterface = go._internal.time.Time_timerpointer_asinterface.TimerPointer_asInterface;
@:eager typedef TimerPointerPointer = go._internal.time.Time_timerpointerpointer.TimerPointerPointer;
@:eager typedef TickerPointer_asInterface = go._internal.time.Time_tickerpointer_asinterface.TickerPointer_asInterface;
@:eager typedef TickerPointerPointer = go._internal.time.Time_tickerpointerpointer.TickerPointerPointer;
@:eager typedef TimePointer_asInterface = go._internal.time.Time_timepointer_asinterface.TimePointer_asInterface;
@:eager typedef TimePointerPointer = go._internal.time.Time_timepointerpointer.TimePointerPointer;
@:eager typedef LocationPointer_asInterface = go._internal.time.Time_locationpointer_asinterface.LocationPointer_asInterface;
@:eager typedef LocationPointerPointer = go._internal.time.Time_locationpointerpointer.LocationPointerPointer;
@:eager typedef MonthPointer_asInterface = go._internal.time.Time_monthpointer_asinterface.MonthPointer_asInterface;
@:eager typedef MonthPointerPointer = go._internal.time.Time_monthpointerpointer.MonthPointerPointer;
@:eager typedef WeekdayPointer_asInterface = go._internal.time.Time_weekdaypointer_asinterface.WeekdayPointer_asInterface;
@:eager typedef WeekdayPointerPointer = go._internal.time.Time_weekdaypointerpointer.WeekdayPointerPointer;
@:eager typedef DurationPointer_asInterface = go._internal.time.Time_durationpointer_asinterface.DurationPointer_asInterface;
@:eager typedef DurationPointerPointer = go._internal.time.Time_durationpointerpointer.DurationPointerPointer;
/**
    * Package time provides functionality for measuring and displaying time.
    * 
    * The calendrical calculations always assume a Gregorian calendar, with
    * no leap seconds.
    * 
    * # Monotonic Clocks
    * 
    * Operating systems provide both a “wall clock,” which is subject to
    * changes for clock synchronization, and a “monotonic clock,” which is
    * not. The general rule is that the wall clock is for telling time and
    * the monotonic clock is for measuring time. Rather than split the API,
    * in this package the Time returned by time.Now contains both a wall
    * clock reading and a monotonic clock reading; later time-telling
    * operations use the wall clock reading, but later time-measuring
    * operations, specifically comparisons and subtractions, use the
    * monotonic clock reading.
    * 
    * For example, this code always computes a positive elapsed time of
    * approximately 20 milliseconds, even if the wall clock is changed during
    * the operation being timed:
    * 
    * 	start := time.Now()
    * 	... operation that takes 20 milliseconds ...
    * 	t := time.Now()
    * 	elapsed := t.Sub(start)
    * 
    * Other idioms, such as time.Since(start), time.Until(deadline), and
    * time.Now().Before(deadline), are similarly robust against wall clock
    * resets.
    * 
    * The rest of this section gives the precise details of how operations
    * use monotonic clocks, but understanding those details is not required
    * to use this package.
    * 
    * The Time returned by time.Now contains a monotonic clock reading.
    * If Time t has a monotonic clock reading, t.Add adds the same duration to
    * both the wall clock and monotonic clock readings to compute the result.
    * Because t.AddDate(y, m, d), t.Round(d), and t.Truncate(d) are wall time
    * computations, they always strip any monotonic clock reading from their results.
    * Because t.In, t.Local, and t.UTC are used for their effect on the interpretation
    * of the wall time, they also strip any monotonic clock reading from their results.
    * The canonical way to strip a monotonic clock reading is to use t = t.Round(0).
    * 
    * If Times t and u both contain monotonic clock readings, the operations
    * t.After(u), t.Before(u), t.Equal(u), t.Compare(u), and t.Sub(u) are carried out
    * using the monotonic clock readings alone, ignoring the wall clock
    * readings. If either t or u contains no monotonic clock reading, these
    * operations fall back to using the wall clock readings.
    * 
    * On some systems the monotonic clock will stop if the computer goes to sleep.
    * On such a system, t.Sub(u) may not accurately reflect the actual
    * time that passed between t and u.
    * 
    * Because the monotonic clock reading has no meaning outside
    * the current process, the serialized forms generated by t.GobEncode,
    * t.MarshalBinary, t.MarshalJSON, and t.MarshalText omit the monotonic
    * clock reading, and t.Format provides no format for it. Similarly, the
    * constructors time.Date, time.Parse, time.ParseInLocation, and time.Unix,
    * as well as the unmarshalers t.GobDecode, t.UnmarshalBinary.
    * t.UnmarshalJSON, and t.UnmarshalText always create times with
    * no monotonic clock reading.
    * 
    * The monotonic clock reading exists only in Time values. It is not
    * a part of Duration values or the Unix times returned by t.Unix and
    * friends.
    * 
    * Note that the Go == operator compares not just the time instant but
    * also the Location and the monotonic clock reading. See the
    * documentation for the Time type for a discussion of equality
    * testing for Time values.
    * 
    * For debugging, the result of t.String does include the monotonic
    * clock reading if present. If t != u because of different monotonic clock readings,
    * that difference will be visible when printing t.String() and u.String().
**/
class Time {
    /**
        * Parse parses a formatted string and returns the time value it represents.
        * See the documentation for the constant called Layout to see how to
        * represent the format. The second argument must be parseable using
        * the format string (layout) provided as the first argument.
        * 
        * The example for Time.Format demonstrates the working of the layout string
        * in detail and is a good reference.
        * 
        * When parsing (only), the input may contain a fractional second
        * field immediately after the seconds field, even if the layout does not
        * signify its presence. In that case either a comma or a decimal point
        * followed by a maximal series of digits is parsed as a fractional second.
        * Fractional seconds are truncated to nanosecond precision.
        * 
        * Elements omitted from the layout are assumed to be zero or, when
        * zero is impossible, one, so parsing "3:04pm" returns the time
        * corresponding to Jan 1, year 0, 15:04:00 UTC (note that because the year is
        * 0, this time is before the zero Time).
        * Years must be in the range 0000..9999. The day of the week is checked
        * for syntax but it is otherwise ignored.
        * 
        * For layouts specifying the two-digit year 06, a value NN >= 69 will be treated
        * as 19NN and a value NN < 69 will be treated as 20NN.
        * 
        * The remainder of this comment describes the handling of time zones.
        * 
        * In the absence of a time zone indicator, Parse returns a time in UTC.
        * 
        * When parsing a time with a zone offset like -0700, if the offset corresponds
        * to a time zone used by the current location (Local), then Parse uses that
        * location and zone in the returned time. Otherwise it records the time as
        * being in a fabricated location with time fixed at the given zone offset.
        * 
        * When parsing a time with a zone abbreviation like MST, if the zone abbreviation
        * has a defined offset in the current location, then that offset is used.
        * The zone abbreviation "UTC" is recognized as UTC regardless of location.
        * If the zone abbreviation is unknown, Parse records the time as being
        * in a fabricated location with the given zone abbreviation and a zero offset.
        * This choice means that such a time can be parsed and reformatted with the
        * same layout losslessly, but the exact instant used in the representation will
        * differ by the actual zone offset. To avoid such problems, prefer time layouts
        * that use a numeric zone offset, or use ParseInLocation.
        * @see https://pkg.go.dev/time/#Parse
    **/
    static public inline function parse(_layout:go.GoString, _value:go.GoString):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } return go._internal.time.Time_parse.parse(_layout, _value);
    /**
        * ParseInLocation is like Parse but differs in two important ways.
        * First, in the absence of time zone information, Parse interprets a time as UTC;
        * ParseInLocation interprets the time as in the given location.
        * Second, when given a zone offset or abbreviation, Parse tries to match it
        * against the Local location; ParseInLocation uses the given location.
        * @see https://pkg.go.dev/time/#ParseInLocation
    **/
    static public inline function parseInLocation(_layout:go.GoString, _value:go.GoString, _loc:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } return go._internal.time.Time_parseinlocation.parseInLocation(_layout, _value, _loc);
    /**
        * ParseDuration parses a duration string.
        * A duration string is a possibly signed sequence of
        * decimal numbers, each with optional fraction and a unit suffix,
        * such as "300ms", "-1.5h" or "2h45m".
        * Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h".
        * @see https://pkg.go.dev/time/#ParseDuration
    **/
    static public inline function parseDuration(_s:go.GoString):{ var _0 : go._internal.time.Time_duration.Duration; var _1 : go.Error; } return go._internal.time.Time_parseduration.parseDuration(_s);
    /**
        * Sleep pauses the current goroutine for at least the duration d.
        * A negative or zero duration causes Sleep to return immediately.
        * @see https://pkg.go.dev/time/#Sleep
    **/
    static public inline function sleep(_d:Duration):Void go._internal.time.Time_sleep.sleep(_d);
    /**
        * NewTimer creates a new Timer that will send
        * the current time on its channel after at least duration d.
        * @see https://pkg.go.dev/time/#NewTimer
    **/
    static public inline function newTimer(_d:Duration):go.Ref<go._internal.time.Time_timer.Timer> return go._internal.time.Time_newtimer.newTimer(_d);
    /**
        * After waits for the duration to elapse and then sends the current time
        * on the returned channel.
        * It is equivalent to NewTimer(d).C.
        * The underlying Timer is not recovered by the garbage collector
        * until the timer fires. If efficiency is a concern, use NewTimer
        * instead and call Timer.Stop if the timer is no longer needed.
        * @see https://pkg.go.dev/time/#After
    **/
    static public inline function after(_d:Duration):go.Chan<go._internal.time.Time_time.Time> return go._internal.time.Time_after.after(_d);
    /**
        * AfterFunc waits for the duration to elapse and then calls f
        * in its own goroutine. It returns a Timer that can
        * be used to cancel the call using its Stop method.
        * @see https://pkg.go.dev/time/#AfterFunc
    **/
    static public inline function afterFunc(_d:Duration, _f:() -> Void):go.Ref<go._internal.time.Time_timer.Timer> return go._internal.time.Time_afterfunc.afterFunc(_d, _f);
    /**
        * NewTicker returns a new Ticker containing a channel that will send
        * the current time on the channel after each tick. The period of the
        * ticks is specified by the duration argument. The ticker will adjust
        * the time interval or drop ticks to make up for slow receivers.
        * The duration d must be greater than zero; if not, NewTicker will
        * panic. Stop the ticker to release associated resources.
        * @see https://pkg.go.dev/time/#NewTicker
    **/
    static public inline function newTicker(_d:Duration):go.Ref<go._internal.time.Time_ticker.Ticker> return go._internal.time.Time_newticker.newTicker(_d);
    /**
        * Tick is a convenience wrapper for NewTicker providing access to the ticking
        * channel only. While Tick is useful for clients that have no need to shut down
        * the Ticker, be aware that without a way to shut it down the underlying
        * Ticker cannot be recovered by the garbage collector; it "leaks".
        * Unlike NewTicker, Tick will return nil if d <= 0.
        * @see https://pkg.go.dev/time/#Tick
    **/
    static public inline function tick(_d:Duration):go.Chan<go._internal.time.Time_time.Time> return go._internal.time.Time_tick.tick(_d);
    /**
        * Since returns the time elapsed since t.
        * It is shorthand for time.Now().Sub(t).
        * @see https://pkg.go.dev/time/#Since
    **/
    static public inline function since(_t:Time_):go._internal.time.Time_duration.Duration return go._internal.time.Time_since.since(_t);
    /**
        * Until returns the duration until t.
        * It is shorthand for t.Sub(time.Now()).
        * @see https://pkg.go.dev/time/#Until
    **/
    static public inline function until(_t:Time_):go._internal.time.Time_duration.Duration return go._internal.time.Time_until.until(_t);
    /**
        * Now returns the current local time.
        * @see https://pkg.go.dev/time/#Now
    **/
    static public inline function now():go._internal.time.Time_time.Time return go._internal.time.Time_now.now();
    /**
        * Unix returns the local Time corresponding to the given Unix time,
        * sec seconds and nsec nanoseconds since January 1, 1970 UTC.
        * It is valid to pass nsec outside the range [0, 999999999].
        * Not all sec values have a corresponding time value. One such
        * value is 1<<63-1 (the largest int64 value).
        * @see https://pkg.go.dev/time/#Unix
    **/
    static public inline function unix(_sec:go.GoInt64, _nsec:go.GoInt64):go._internal.time.Time_time.Time return go._internal.time.Time_unix.unix(_sec, _nsec);
    /**
        * UnixMilli returns the local Time corresponding to the given Unix time,
        * msec milliseconds since January 1, 1970 UTC.
        * @see https://pkg.go.dev/time/#UnixMilli
    **/
    static public inline function unixMilli(_msec:go.GoInt64):go._internal.time.Time_time.Time return go._internal.time.Time_unixmilli.unixMilli(_msec);
    /**
        * UnixMicro returns the local Time corresponding to the given Unix time,
        * usec microseconds since January 1, 1970 UTC.
        * @see https://pkg.go.dev/time/#UnixMicro
    **/
    static public inline function unixMicro(_usec:go.GoInt64):go._internal.time.Time_time.Time return go._internal.time.Time_unixmicro.unixMicro(_usec);
    /**
        * Date returns the Time corresponding to
        * 
        * 	yyyy-mm-dd hh:mm:ss + nsec nanoseconds
        * 
        * in the appropriate zone for that time in the given location.
        * 
        * The month, day, hour, min, sec, and nsec values may be outside
        * their usual ranges and will be normalized during the conversion.
        * For example, October 32 converts to November 1.
        * 
        * A daylight savings time transition skips or repeats times.
        * For example, in the United States, March 13, 2011 2:15am never occurred,
        * while November 6, 2011 1:15am occurred twice. In such cases, the
        * choice of time zone, and therefore the time, is not well-defined.
        * Date returns a time that is correct in one of the two zones involved
        * in the transition, but it does not guarantee which.
        * 
        * Date panics if loc is nil.
        * @see https://pkg.go.dev/time/#Date
    **/
    static public inline function date(_year:go.GoInt, _month:Month, _day:go.GoInt, _hour:go.GoInt, _min:go.GoInt, _sec:go.GoInt, _nsec:go.GoInt, _loc:go.Ref<go._internal.time.Time_location.Location>):go._internal.time.Time_time.Time return go._internal.time.Time_date.date(_year, _month, _day, _hour, _min, _sec, _nsec, _loc);
    /**
        * FixedZone returns a Location that always uses
        * the given zone name and offset (seconds east of UTC).
        * @see https://pkg.go.dev/time/#FixedZone
    **/
    static public inline function fixedZone(_name:go.GoString, _offset:go.GoInt):go.Ref<go._internal.time.Time_location.Location> return go._internal.time.Time_fixedzone.fixedZone(_name, _offset);
    /**
        * LoadLocation returns the Location with the given name.
        * 
        * If the name is "" or "UTC", LoadLocation returns UTC.
        * If the name is "Local", LoadLocation returns Local.
        * 
        * Otherwise, the name is taken to be a location name corresponding to a file
        * in the IANA Time Zone database, such as "America/New_York".
        * 
        * LoadLocation looks for the IANA Time Zone database in the following
        * locations in order:
        * 
        *   - the directory or uncompressed zip file named by the ZONEINFO environment variable
        *   - on a Unix system, the system standard installation location
        *   - $GOROOT/lib/time/zoneinfo.zip
        *   - the time/tzdata package, if it was imported
        * @see https://pkg.go.dev/time/#LoadLocation
    **/
    static public inline function loadLocation(_name:go.GoString):{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } return go._internal.time.Time_loadlocation.loadLocation(_name);
    /**
        * LoadLocationFromTZData returns a Location with the given name
        * initialized from the IANA Time Zone database-formatted data.
        * The data should be in the format of a standard IANA time zone file
        * (for example, the content of /etc/localtime on Unix systems).
        * @see https://pkg.go.dev/time/#LoadLocationFromTZData
    **/
    static public inline function loadLocationFromTZData(_name:go.GoString, _data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } return go._internal.time.Time_loadlocationfromtzdata.loadLocationFromTZData(_name, _data);
}
