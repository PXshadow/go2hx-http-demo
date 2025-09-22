package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
private function _leadingInt__tp__0(_s:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _x = (0 : go.GoUInt64), _rem = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1524"
        while ((_i < (_s.length) : Bool)) {
            var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1526"
            if (((_c < (48 : go.GoUInt8) : Bool) || (_c > (57 : go.GoUInt8) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1527"
                break;
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1529"
            if ((_x > (922337203685477580i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1531"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _rem, _2 : go._internal.time.Time__errleadingint._errLeadingInt };
                    _x = __tmp__._0;
                    _rem = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
_x = (((_x * (10i64 : go.GoUInt64) : go.GoUInt64) + (_c : go.GoUInt64) : go.GoUInt64) - (48i64 : go.GoUInt64) : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1534"
            if ((_x > (-9223372036854775808i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1536"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _rem, _2 : go._internal.time.Time__errleadingint._errLeadingInt };
                    _x = __tmp__._0;
                    _rem = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1539"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _x, _1 : (_s.__slice__(_i) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
            _x = __tmp__._0;
            _rem = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
overload inline extern function _leadingInt(_s:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return _leadingInt__tp__0(_s);
private function _leadingInt__tp__1(_s:go.GoString):{ var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; } {
        var _x = (0 : go.GoUInt64), _rem = ("" : go.GoString), _err = (null : go.Error);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1524"
        while ((_i < (_s.length) : Bool)) {
            var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1526"
            if (((_c < (48 : go.GoUInt8) : Bool) || (_c > (57 : go.GoUInt8) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1527"
                break;
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1529"
            if ((_x > (922337203685477580i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1531"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _rem.__copy__(), _2 : go._internal.time.Time__errleadingint._errLeadingInt };
                    _x = __tmp__._0;
                    _rem = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
_x = (((_x * (10i64 : go.GoUInt64) : go.GoUInt64) + (_c : go.GoUInt64) : go.GoUInt64) - (48i64 : go.GoUInt64) : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1534"
            if ((_x > (-9223372036854775808i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1536"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _rem.__copy__(), _2 : go._internal.time.Time__errleadingint._errLeadingInt };
                    _x = __tmp__._0;
                    _rem = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1539"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; } = { _0 : _x, _1 : (_s.__slice__(_i) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
            _x = __tmp__._0;
            _rem = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
overload inline extern function _leadingInt(_s:go.GoString):{ var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; } return _leadingInt__tp__1(_s);
