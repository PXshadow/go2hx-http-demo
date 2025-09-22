package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _parse(_layout:go.GoString, _value:go.GoString, _defaultLocation:go.Ref<go._internal.time.Time_location.Location>, _local:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        var __tv0 = (_layout?.__copy__() : go.GoString), __tv1 = (_value?.__copy__() : go.GoString);
var _avalue = __tv1, _alayout = __tv0;
        var _rangeErrString = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        var _amSet = (false : Bool);
        var _pmSet = (false : Bool);
        var _year:go.GoInt = (0 : go.GoInt), _month:go.GoInt = (-1 : go.GoInt), _day:go.GoInt = (-1 : go.GoInt), _yday:go.GoInt = (-1 : go.GoInt), _hour:go.GoInt = (0 : go.GoInt), _min:go.GoInt = (0 : go.GoInt), _sec:go.GoInt = (0 : go.GoInt), _nsec:go.GoInt = (0 : go.GoInt), _z:go.Ref<go._internal.time.Time_location.Location> = (null : go.Ref<go._internal.time.Time_location.Location>), _zoneOffset:go.GoInt = (-1 : go.GoInt), _zoneName:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1054"
        while (true) {
            var _err:go.Error = (null : go.Error);
            var __tmp__ = go._internal.time.Time__nextstdchunk._nextStdChunk(_layout?.__copy__()), _prefix:go.GoString = __tmp__._0, _std:go.GoInt = __tmp__._1, _suffix:go.GoString = __tmp__._2;
            var _stdstr = ((_layout.__slice__((_prefix.length), ((_layout.length) - (_suffix.length) : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
            {
                var __tmp__ = go._internal.time.Time__skip._skip(_value?.__copy__(), _prefix?.__copy__());
                _value = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1059"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1060"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), _prefix?.__copy__(), _value?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1062"
            if (_std == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1063"
                if ((_value.length) != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1064"
                    return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), (go.Go.str() : go.GoString)?.__copy__(), _value?.__copy__(), ((": extra text: " : go.GoString) + go._internal.time.Time__quote._quote(_value?.__copy__())?.__copy__() : go.GoString)?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1066"
                break;
            };
            _layout = _suffix?.__copy__();
            var _p:go.GoString = ("" : go.GoString);
            var _hold = (_value?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1071"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = (_std & (65535 : go.GoInt) : go.GoInt);
                        if (__value__ == ((276 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1073"
                            if (((_value.length) < (2 : go.GoInt) : Bool)) {
                                _err = go._internal.time.Time__errbad._errBad;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1075"
                                break;
                            };
                            {
                                final __tmp__0 = (_value.__slice__((0 : go.GoInt), (2 : go.GoInt)) : go.GoString)?.__copy__();
                                final __tmp__1 = (_value.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                                _p = @:binopAssign __tmp__0;
                                _value = @:binopAssign __tmp__1;
                            };
                            {
                                var __tmp__ = (go._internal.time.Time__atoi._atoi(_p?.__copy__()) : { var _0 : go.GoInt; var _1 : go.Error; });
                                _year = @:tmpset0 __tmp__._0;
                                _err = @:tmpset0 __tmp__._1;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1079"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1080"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1082"
                            if ((_year >= (69 : go.GoInt) : Bool)) {
                                _year = (_year + ((1900 : go.GoInt)) : go.GoInt);
                            } else {
                                _year = (_year + ((2000 : go.GoInt)) : go.GoInt);
                            };
                            break;
                        } else if (__value__ == ((275 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1088"
                            if ((((_value.length) < (4 : go.GoInt) : Bool) || !(go._internal.time.Time__isdigit._isDigit(_value?.__copy__(), (0 : go.GoInt)) : Bool) : Bool)) {
                                _err = go._internal.time.Time__errbad._errBad;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1090"
                                break;
                            };
                            {
                                final __tmp__0 = (_value.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.GoString)?.__copy__();
                                final __tmp__1 = (_value.__slice__((4 : go.GoInt)) : go.GoString)?.__copy__();
                                _p = @:binopAssign __tmp__0;
                                _value = @:binopAssign __tmp__1;
                            };
                            {
                                var __tmp__ = (go._internal.time.Time__atoi._atoi(_p?.__copy__()) : { var _0 : go.GoInt; var _1 : go.Error; });
                                _year = @:tmpset0 __tmp__._0;
                                _err = @:tmpset0 __tmp__._1;
                            };
                            break;
                        } else if (__value__ == ((258 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__lookup._lookup(go._internal.time.Time__shortmonthnames._shortMonthNames, _value?.__copy__());
                                _month = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1096"
                            _month++;
                            break;
                        } else if (__value__ == ((257 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__lookup._lookup(go._internal.time.Time__longmonthnames._longMonthNames, _value?.__copy__());
                                _month = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1099"
                            _month++;
                            break;
                        } else if (__value__ == ((259 : go.GoInt)) || __value__ == ((260 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_value?.__copy__(), _std == ((260 : go.GoInt)));
                                _month = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1102"
                            if (((_err == null) && (((_month <= (0 : go.GoInt) : Bool) || ((12 : go.GoInt) < _month : Bool) : Bool)) : Bool)) {
                                _rangeErrString = ("month" : go.GoString);
                            };
                            break;
                        } else if (__value__ == ((262 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__lookup._lookup(go._internal.time.Time__shortdaynames._shortDayNames, _value?.__copy__());
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            break;
                        } else if (__value__ == ((261 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__lookup._lookup(go._internal.time.Time__longdaynames._longDayNames, _value?.__copy__());
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            break;
                        } else if (__value__ == ((263 : go.GoInt)) || __value__ == ((264 : go.GoInt)) || __value__ == ((265 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1111"
                            if (((_std == ((264 : go.GoInt)) && ((_value.length) > (0 : go.GoInt) : Bool) : Bool) && (_value[(0 : go.GoInt)] == (32 : go.GoUInt8)) : Bool)) {
                                _value = (_value.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            };
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_value?.__copy__(), _std == ((265 : go.GoInt)));
                                _day = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            break;
                        } else if (__value__ == ((266 : go.GoInt)) || __value__ == ((267 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1118"
                            {
                                var _i = (0 : go.GoInt);
                                while ((_i < (2 : go.GoInt) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1119"
                                    if (((_std == ((266 : go.GoInt)) && ((_value.length) > (0 : go.GoInt) : Bool) : Bool) && (_value[(0 : go.GoInt)] == (32 : go.GoUInt8)) : Bool)) {
                                        _value = (_value.__slice__((1 : go.GoInt)) : go.GoString).__copy__();
                                    };
                                    _i++;
                                };
                            };
                            {
                                var __tmp__ = go._internal.time.Time__getnum3._getnum3(_value?.__copy__(), _std == ((267 : go.GoInt)));
                                _yday = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            break;
                        } else if (__value__ == ((524 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_value?.__copy__(), false);
                                _hour = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1128"
                            if (((_hour < (0 : go.GoInt) : Bool) || ((24 : go.GoInt) <= _hour : Bool) : Bool)) {
                                _rangeErrString = ("hour" : go.GoString);
                            };
                            break;
                        } else if (__value__ == ((525 : go.GoInt)) || __value__ == ((526 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_value?.__copy__(), _std == ((526 : go.GoInt)));
                                _hour = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1133"
                            if (((_hour < (0 : go.GoInt) : Bool) || ((12 : go.GoInt) < _hour : Bool) : Bool)) {
                                _rangeErrString = ("hour" : go.GoString);
                            };
                            break;
                        } else if (__value__ == ((527 : go.GoInt)) || __value__ == ((528 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_value?.__copy__(), _std == ((528 : go.GoInt)));
                                _min = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1138"
                            if (((_min < (0 : go.GoInt) : Bool) || ((60 : go.GoInt) <= _min : Bool) : Bool)) {
                                _rangeErrString = ("minute" : go.GoString);
                            };
                            break;
                        } else if (__value__ == ((529 : go.GoInt)) || __value__ == ((530 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_value?.__copy__(), _std == ((530 : go.GoInt)));
                                _sec = @:tmpset0 __tmp__._0;
                                _value = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1143"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1144"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1146"
                            if (((_sec < (0 : go.GoInt) : Bool) || ((60 : go.GoInt) <= _sec : Bool) : Bool)) {
                                _rangeErrString = ("second" : go.GoString);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1148"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1152"
                            if (((((_value.length) >= (2 : go.GoInt) : Bool) && go._internal.time.Time__commaorperiod._commaOrPeriod(_value[(0 : go.GoInt)]) : Bool) && (go._internal.time.Time__isdigit._isDigit(_value?.__copy__(), (1 : go.GoInt)) : Bool) : Bool)) {
                                {
                                    var __tmp__ = go._internal.time.Time__nextstdchunk._nextStdChunk(_layout?.__copy__());
                                    _std = @:tmpset0 __tmp__._1;
                                };
                                _std = (_std & ((65535 : go.GoInt)) : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1155"
                                if (((_std == (34 : go.GoInt)) || (_std == (35 : go.GoInt)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1157"
                                    break;
                                };
                                var _n = (2 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1161"
                                while (((_n < (_value.length) : Bool) && (go._internal.time.Time__isdigit._isDigit(_value?.__copy__(), _n) : Bool) : Bool)) {
                                    {};
                                    _n++;
                                };
                                {
                                    var __tmp__ = (go._internal.time.Time__parsenanoseconds._parseNanoseconds(_value?.__copy__(), _n) : { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; });
                                    _nsec = @:tmpset0 __tmp__._0;
                                    _rangeErrString = @:tmpset0 __tmp__._1?.__copy__();
                                    _err = @:tmpset0 __tmp__._2;
                                };
                                _value = (_value.__slice__(_n) : go.GoString)?.__copy__();
                            };
                            break;
                        } else if (__value__ == ((533 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1167"
                            if (((_value.length) < (2 : go.GoInt) : Bool)) {
                                _err = go._internal.time.Time__errbad._errBad;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1169"
                                break;
                            };
                            {
                                final __tmp__0 = (_value.__slice__((0 : go.GoInt), (2 : go.GoInt)) : go.GoString)?.__copy__();
                                final __tmp__1 = (_value.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                                _p = @:binopAssign __tmp__0;
                                _value = @:binopAssign __tmp__1;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1172"
                            {
                                final __value__ = _p;
                                if (__value__ == (("PM" : go.GoString))) {
                                    _pmSet = true;
                                } else if (__value__ == (("AM" : go.GoString))) {
                                    _amSet = true;
                                } else {
                                    _err = go._internal.time.Time__errbad._errBad;
                                };
                            };
                            break;
                        } else if (__value__ == ((534 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1181"
                            if (((_value.length) < (2 : go.GoInt) : Bool)) {
                                _err = go._internal.time.Time__errbad._errBad;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1183"
                                break;
                            };
                            {
                                final __tmp__0 = (_value.__slice__((0 : go.GoInt), (2 : go.GoInt)) : go.GoString)?.__copy__();
                                final __tmp__1 = (_value.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                                _p = @:binopAssign __tmp__0;
                                _value = @:binopAssign __tmp__1;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1186"
                            {
                                final __value__ = _p;
                                if (__value__ == (("pm" : go.GoString))) {
                                    _pmSet = true;
                                } else if (__value__ == (("am" : go.GoString))) {
                                    _amSet = true;
                                } else {
                                    _err = go._internal.time.Time__errbad._errBad;
                                };
                            };
                            break;
                        } else if (__value__ == ((24 : go.GoInt)) || __value__ == ((27 : go.GoInt)) || __value__ == ((25 : go.GoInt)) || __value__ == ((26 : go.GoInt)) || __value__ == ((28 : go.GoInt)) || __value__ == ((29 : go.GoInt)) || __value__ == ((31 : go.GoInt)) || __value__ == ((32 : go.GoInt)) || __value__ == ((30 : go.GoInt)) || __value__ == ((33 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1195"
                            if ((((((_std == ((24 : go.GoInt)) || _std == ((26 : go.GoInt)) : Bool) || (_std == (27 : go.GoInt)) : Bool)) && ((_value.length) >= (1 : go.GoInt) : Bool) : Bool) && (_value[(0 : go.GoInt)] == (90 : go.GoUInt8)) : Bool)) {
                                _value = (_value.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                                _z = go._internal.time.Time_utc.uTC;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1198"
                                break;
                            };
                            var _sign:go.GoString = ("" : go.GoString), _hour:go.GoString = ("" : go.GoString), _min:go.GoString = ("" : go.GoString), _seconds:go.GoString = ("" : go.GoString);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1201"
                            if (((_std == (27 : go.GoInt)) || (_std == (32 : go.GoInt)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1202"
                                if (((_value.length) < (6 : go.GoInt) : Bool)) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1204"
                                    break;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1206"
                                if (_value[(3 : go.GoInt)] != ((58 : go.GoUInt8))) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1208"
                                    break;
                                };
                                {
                                    final __tmp__0 = (_value.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__1 = (_value.__slice__((1 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__2 = (_value.__slice__((4 : go.GoInt), (6 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__3 = ("00" : go.GoString);
                                    final __tmp__4 = (_value.__slice__((6 : go.GoInt)) : go.GoString)?.__copy__();
                                    _sign = @:binopAssign __tmp__0;
                                    _hour = @:binopAssign __tmp__1;
                                    _min = @:binopAssign __tmp__2;
                                    _seconds = @:binopAssign __tmp__3;
                                    _value = @:binopAssign __tmp__4;
                                };
                            } else if (((_std == (31 : go.GoInt)) || (_std == (26 : go.GoInt)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1212"
                                if (((_value.length) < (3 : go.GoInt) : Bool)) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1214"
                                    break;
                                };
                                {
                                    final __tmp__0 = (_value.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__1 = (_value.__slice__((1 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__2 = ("00" : go.GoString);
                                    final __tmp__3 = ("00" : go.GoString);
                                    final __tmp__4 = (_value.__slice__((3 : go.GoInt)) : go.GoString)?.__copy__();
                                    _sign = @:binopAssign __tmp__0;
                                    _hour = @:binopAssign __tmp__1;
                                    _min = @:binopAssign __tmp__2;
                                    _seconds = @:binopAssign __tmp__3;
                                    _value = @:binopAssign __tmp__4;
                                };
                            } else if (((_std == (28 : go.GoInt)) || (_std == (33 : go.GoInt)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1218"
                                if (((_value.length) < (9 : go.GoInt) : Bool)) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1220"
                                    break;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1222"
                                if (((_value[(3 : go.GoInt)] != (58 : go.GoUInt8)) || (_value[(6 : go.GoInt)] != (58 : go.GoUInt8)) : Bool)) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1224"
                                    break;
                                };
                                {
                                    final __tmp__0 = (_value.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__1 = (_value.__slice__((1 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__2 = (_value.__slice__((4 : go.GoInt), (6 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__3 = (_value.__slice__((7 : go.GoInt), (9 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__4 = (_value.__slice__((9 : go.GoInt)) : go.GoString)?.__copy__();
                                    _sign = @:binopAssign __tmp__0;
                                    _hour = @:binopAssign __tmp__1;
                                    _min = @:binopAssign __tmp__2;
                                    _seconds = @:binopAssign __tmp__3;
                                    _value = @:binopAssign __tmp__4;
                                };
                            } else if (((_std == (25 : go.GoInt)) || (_std == (30 : go.GoInt)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1228"
                                if (((_value.length) < (7 : go.GoInt) : Bool)) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1230"
                                    break;
                                };
                                {
                                    final __tmp__0 = (_value.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__1 = (_value.__slice__((1 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__2 = (_value.__slice__((3 : go.GoInt), (5 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__3 = (_value.__slice__((5 : go.GoInt), (7 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__4 = (_value.__slice__((7 : go.GoInt)) : go.GoString)?.__copy__();
                                    _sign = @:binopAssign __tmp__0;
                                    _hour = @:binopAssign __tmp__1;
                                    _min = @:binopAssign __tmp__2;
                                    _seconds = @:binopAssign __tmp__3;
                                    _value = @:binopAssign __tmp__4;
                                };
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1234"
                                if (((_value.length) < (5 : go.GoInt) : Bool)) {
                                    _err = go._internal.time.Time__errbad._errBad;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1236"
                                    break;
                                };
                                {
                                    final __tmp__0 = (_value.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__1 = (_value.__slice__((1 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__2 = (_value.__slice__((3 : go.GoInt), (5 : go.GoInt)) : go.GoString)?.__copy__();
                                    final __tmp__3 = ("00" : go.GoString);
                                    final __tmp__4 = (_value.__slice__((5 : go.GoInt)) : go.GoString)?.__copy__();
                                    _sign = @:binopAssign __tmp__0;
                                    _hour = @:binopAssign __tmp__1;
                                    _min = @:binopAssign __tmp__2;
                                    _seconds = @:binopAssign __tmp__3;
                                    _value = @:binopAssign __tmp__4;
                                };
                            };
                            var _hr:go.GoInt = (0 : go.GoInt), _mm:go.GoInt = (0 : go.GoInt), _ss:go.GoInt = (0 : go.GoInt);
                            {
                                var __tmp__ = go._internal.time.Time__getnum._getnum(_hour?.__copy__(), true);
                                _hr = @:tmpset0 __tmp__._0;
                                _err = @:tmpset0 __tmp__._2;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1242"
                            if (_err == null) {
                                {
                                    var __tmp__ = go._internal.time.Time__getnum._getnum(_min?.__copy__(), true);
                                    _mm = @:tmpset0 __tmp__._0;
                                    _err = @:tmpset0 __tmp__._2;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1245"
                            if (_err == null) {
                                {
                                    var __tmp__ = go._internal.time.Time__getnum._getnum(_seconds?.__copy__(), true);
                                    _ss = @:tmpset0 __tmp__._0;
                                    _err = @:tmpset0 __tmp__._2;
                                };
                            };
                            _zoneOffset = (((((_hr * (60 : go.GoInt) : go.GoInt) + _mm : go.GoInt)) * (60 : go.GoInt) : go.GoInt) + _ss : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1249"
                            {
                                final __value__ = _sign[(0 : go.GoInt)];
                                if (__value__ == ((43 : go.GoUInt8))) {} else if (__value__ == ((45 : go.GoUInt8))) {
                                    _zoneOffset = -_zoneOffset;
                                } else {
                                    _err = go._internal.time.Time__errbad._errBad;
                                };
                            };
                            break;
                        } else if (__value__ == ((23 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1258"
                            if ((((_value.length) >= (3 : go.GoInt) : Bool) && ((_value.__slice__((0 : go.GoInt), (3 : go.GoInt)) : go.GoString) == ("UTC" : go.GoString)) : Bool)) {
                                _z = go._internal.time.Time_utc.uTC;
                                _value = (_value.__slice__((3 : go.GoInt)) : go.GoString)?.__copy__();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1261"
                                break;
                            };
                            var __tmp__ = go._internal.time.Time__parsetimezone._parseTimeZone(_value?.__copy__()), _n:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1264"
                            if (!_ok) {
                                _err = go._internal.time.Time__errbad._errBad;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1266"
                                break;
                            };
                            {
                                final __tmp__0 = (_value.__slice__(0, _n) : go.GoString)?.__copy__();
                                final __tmp__1 = (_value.__slice__(_n) : go.GoString)?.__copy__();
                                _zoneName = @:binopAssign __tmp__0;
                                _value = @:binopAssign __tmp__1;
                            };
                            break;
                        } else if (__value__ == ((34 : go.GoInt))) {
                            var _ndigit = ((1 : go.GoInt) + go._internal.time.Time__digitslen._digitsLen(_std) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1274"
                            if (((_value.length) < _ndigit : Bool)) {
                                _err = go._internal.time.Time__errbad._errBad;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1276"
                                break;
                            };
                            {
                                var __tmp__ = (go._internal.time.Time__parsenanoseconds._parseNanoseconds(_value?.__copy__(), _ndigit) : { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; });
                                _nsec = @:tmpset0 __tmp__._0;
                                _rangeErrString = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            _value = (_value.__slice__(_ndigit) : go.GoString)?.__copy__();
                            break;
                        } else if (__value__ == ((35 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1282"
                            if ((((((_value.length) < (2 : go.GoInt) : Bool) || !go._internal.time.Time__commaorperiod._commaOrPeriod(_value[(0 : go.GoInt)]) : Bool) || (_value[(1 : go.GoInt)] < (48 : go.GoUInt8) : Bool) : Bool) || ((57 : go.GoUInt8) < _value[(1 : go.GoInt)] : Bool) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1284"
                                break;
                            };
                            var _i = (0 : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1289"
                            while (((((_i + (1 : go.GoInt) : go.GoInt) < (_value.length) : Bool) && ((48 : go.GoUInt8) <= _value[(_i + (1 : go.GoInt) : go.GoInt)] : Bool) : Bool) && (_value[(_i + (1 : go.GoInt) : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1290"
                                _i++;
                            };
                            {
                                var __tmp__ = (go._internal.time.Time__parsenanoseconds._parseNanoseconds(_value?.__copy__(), ((1 : go.GoInt) + _i : go.GoInt)) : { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; });
                                _nsec = @:tmpset0 __tmp__._0;
                                _rangeErrString = @:tmpset0 __tmp__._1?.__copy__();
                                _err = @:tmpset0 __tmp__._2;
                            };
                            _value = (_value.__slice__(((1 : go.GoInt) + _i : go.GoInt)) : go.GoString)?.__copy__();
                            break;
                        };
                    };
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1295"
            if (_rangeErrString != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1296"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), _stdstr?.__copy__(), _value?.__copy__(), (((": " : go.GoString) + _rangeErrString?.__copy__() : go.GoString) + (" out of range" : go.GoString)?.__copy__() : go.GoString)?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1298"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1299"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), _stdstr?.__copy__(), _hold?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1302"
        if ((_pmSet && (_hour < (12 : go.GoInt) : Bool) : Bool)) {
            _hour = (_hour + ((12 : go.GoInt)) : go.GoInt);
        } else if ((_amSet && (_hour == (12 : go.GoInt)) : Bool)) {
            _hour = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1309"
        if ((_yday >= (0 : go.GoInt) : Bool)) {
            var _d:go.GoInt = (0 : go.GoInt);
            var _m:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1312"
            if (go._internal.time.Time__isleap._isLeap(_year)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1313"
                if (_yday == ((60 : go.GoInt))) {
                    _m = ((2 : go._internal.time.Time_month.Month) : go.GoInt);
                    _d = (29 : go.GoInt);
                } else if ((_yday > (60 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1317"
                    _yday--;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1320"
            if (((_yday < (1 : go.GoInt) : Bool) || (_yday > (365 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1321"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), (go.Go.str() : go.GoString)?.__copy__(), _value?.__copy__(), (": day-of-year out of range" : go.GoString)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1323"
            if (_m == ((0 : go.GoInt))) {
                _m = ((((_yday - (1 : go.GoInt) : go.GoInt)) / (31 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1325"
                if (((go._internal.time.Time__daysbefore._daysBefore[(_m : go.GoInt)] : go.GoInt) < _yday : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1326"
                    _m++;
                };
                _d = (_yday - (go._internal.time.Time__daysbefore._daysBefore[(_m - (1 : go.GoInt) : go.GoInt)] : go.GoInt) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1332"
            if (((_month >= (0 : go.GoInt) : Bool) && (_month != _m) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1333"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), (go.Go.str() : go.GoString)?.__copy__(), _value?.__copy__(), (": day-of-year does not match month" : go.GoString)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
            _month = _m;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1336"
            if (((_day >= (0 : go.GoInt) : Bool) && (_day != _d) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1337"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), (go.Go.str() : go.GoString)?.__copy__(), _value?.__copy__(), (": day-of-year does not match day" : go.GoString)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
            _day = _d;
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1341"
            if ((_month < (0 : go.GoInt) : Bool)) {
                _month = ((1 : go._internal.time.Time_month.Month) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1344"
            if ((_day < (0 : go.GoInt) : Bool)) {
                _day = (1 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1350"
        if (((_day < (1 : go.GoInt) : Bool) || (_day > go._internal.time.Time__daysin._daysIn((_month : go._internal.time.Time_month.Month), _year) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1351"
            return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface(go._internal.time.Time__newparseerror._newParseError(_alayout?.__copy__(), _avalue?.__copy__(), (go.Go.str() : go.GoString)?.__copy__(), _value?.__copy__(), (": day out of range" : go.GoString)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1354"
        if (({
            final value = _z;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1355"
            return { _0 : go._internal.time.Time_date.date(_year, (_month : go._internal.time.Time_month.Month), _day, _hour, _min, _sec, _nsec, _z)?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1358"
        if (_zoneOffset != ((-1 : go.GoInt))) {
            var _t = (go._internal.time.Time_date.date(_year, (_month : go._internal.time.Time_month.Month), _day, _hour, _min, _sec, _nsec, go._internal.time.Time_utc.uTC)?.__copy__() : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1360"
            _t._addSec(-(_zoneOffset : go.GoInt64));
            var __tmp__ = _local._lookup(_t._unixSec()), _name:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, __1:go.GoInt64 = __tmp__._2, __2:go.GoInt64 = __tmp__._3, __3:Bool = __tmp__._4;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1365"
            if (((_offset == _zoneOffset) && (((_zoneName == (go.Go.str() : go.GoString)) || (_name == _zoneName) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1366"
                _t._setLoc(_local);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1367"
                return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
            };
            var _zoneNameCopy = (go._internal.time.Time__clonestring._cloneString(_zoneName?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1372"
            _t._setLoc(go._internal.time.Time_fixedzone.fixedZone(_zoneNameCopy?.__copy__(), _zoneOffset));
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1373"
            return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1376"
        if (_zoneName != ((go.Go.str() : go.GoString))) {
            var _t = (go._internal.time.Time_date.date(_year, (_month : go._internal.time.Time_month.Month), _day, _hour, _min, _sec, _nsec, go._internal.time.Time_utc.uTC)?.__copy__() : go._internal.time.Time_time.Time);
            var __tmp__ = _local._lookupName(_zoneName?.__copy__(), _t._unixSec()), _offset:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1381"
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1382"
                _t._addSec(-(_offset : go.GoInt64));
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1383"
                _t._setLoc(_local);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1384"
                return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1388"
            if ((((_zoneName.length) > (3 : go.GoInt) : Bool) && ((_zoneName.__slice__(0, (3 : go.GoInt)) : go.GoString) == ("GMT" : go.GoString)) : Bool)) {
                {
                    var __tmp__ = (go._internal.time.Time__atoi._atoi((_zoneName.__slice__((3 : go.GoInt)) : go.GoString)?.__copy__()) : { var _0 : go.GoInt; var _1 : go.Error; });
                    _offset = @:tmpset0 __tmp__._0;
                };
                _offset = (_offset * ((3600 : go.GoInt)) : go.GoInt);
            };
            var _zoneNameCopy = (go._internal.time.Time__clonestring._cloneString(_zoneName?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1393"
            _t._setLoc(go._internal.time.Time_fixedzone.fixedZone(_zoneNameCopy?.__copy__(), _offset));
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1394"
            return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1398"
        return { _0 : go._internal.time.Time_date.date(_year, (_month : go._internal.time.Time_month.Month), _day, _hour, _min, _sec, _nsec, _defaultLocation)?.__copy__(), _1 : (null : go.Error) };
    }
