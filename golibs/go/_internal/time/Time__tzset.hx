package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _tzset(_s:go.GoString, _lastTxSec:go.GoInt64, _sec:go.GoInt64):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } {
        var _name = ("" : go.GoString), _offset = (0 : go.GoInt), _start = (0 : go.GoInt64), _end = (0 : go.GoInt64), _isDST = false, _ok = false;
        var _stdName:go.GoString = ("" : go.GoString), _dstName:go.GoString = ("" : go.GoString), _stdOffset:go.GoInt = (0 : go.GoInt), _dstOffset:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = go._internal.time.Time__tzsetname._tzsetName(_s?.__copy__());
            _stdName = @:tmpset0 __tmp__._0?.__copy__();
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L279"
        if (_ok) {
            {
                var __tmp__ = go._internal.time.Time__tzsetoffset._tzsetOffset(_s?.__copy__());
                _stdOffset = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _ok = @:tmpset0 __tmp__._2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L282"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L283"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : (0i64 : go.GoInt64), _3 : (0i64 : go.GoInt64), _4 : false, _5 : false };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
        _stdOffset = -_stdOffset;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L291"
        if (((_s.length == (0 : go.GoInt)) || (_s[(0 : go.GoInt)] == (44 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L293"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : _stdName?.__copy__(), _1 : _stdOffset, _2 : _lastTxSec, _3 : (9223372036854775807i64 : go.GoInt64), _4 : false, _5 : true };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
        {
            var __tmp__ = go._internal.time.Time__tzsetname._tzsetName(_s?.__copy__());
            _dstName = @:tmpset0 __tmp__._0?.__copy__();
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L297"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L298"
            if (((_s.length == (0 : go.GoInt)) || (_s[(0 : go.GoInt)] == (44 : go.GoUInt8)) : Bool)) {
                _dstOffset = (_stdOffset + (3600 : go.GoInt) : go.GoInt);
            } else {
                {
                    var __tmp__ = go._internal.time.Time__tzsetoffset._tzsetOffset(_s?.__copy__());
                    _dstOffset = @:tmpset0 __tmp__._0;
                    _s = @:tmpset0 __tmp__._1?.__copy__();
                    _ok = @:tmpset0 __tmp__._2;
                };
                _dstOffset = -_dstOffset;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L305"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L306"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : (0i64 : go.GoInt64), _3 : (0i64 : go.GoInt64), _4 : false, _5 : false };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L309"
        if ((_s.length) == ((0 : go.GoInt))) {
            _s = (",M3.2.0,M11.1.0" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L314"
        if (((_s[(0 : go.GoInt)] != (44 : go.GoUInt8)) && (_s[(0 : go.GoInt)] != (59 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L315"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : (0i64 : go.GoInt64), _3 : (0i64 : go.GoInt64), _4 : false, _5 : false };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
        _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        var _startRule:go._internal.time.Time_t_rule.T_rule = ({} : go._internal.time.Time_t_rule.T_rule), _endRule:go._internal.time.Time_t_rule.T_rule = ({} : go._internal.time.Time_t_rule.T_rule);
        {
            var __tmp__ = go._internal.time.Time__tzsetrule._tzsetRule(_s?.__copy__());
            _startRule = @:tmpset0 __tmp__._0?.__copy__();
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L321"
        if (((!_ok || (_s.length) == ((0 : go.GoInt)) : Bool) || (_s[(0 : go.GoInt)] != (44 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L322"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : (0i64 : go.GoInt64), _3 : (0i64 : go.GoInt64), _4 : false, _5 : false };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
        _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        {
            var __tmp__ = go._internal.time.Time__tzsetrule._tzsetRule(_s?.__copy__());
            _endRule = @:tmpset0 __tmp__._0?.__copy__();
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L326"
        if ((!_ok || ((_s.length) > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L327"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : (0i64 : go.GoInt64), _3 : (0i64 : go.GoInt64), _4 : false, _5 : false };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.time.Time__absdate._absDate((((_sec + (62135596800i64 : go.GoInt64) : go.GoInt64) + (9223371966579724800i64 : go.GoInt64) : go.GoInt64) : go.GoUInt64), false), _year:go.GoInt = __tmp__._0, __1:go._internal.time.Time_month.Month = __tmp__._1, __2:go.GoInt = __tmp__._2, _yday:go.GoInt = __tmp__._3;
        var _ysec = (((_yday * (86400 : go.GoInt) : go.GoInt) : go.GoInt64) + (_sec % (86400i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
        var _d = (go._internal.time.Time__dayssinceepoch._daysSinceEpoch(_year) : go.GoUInt64);
        var _abs = ((_d * (86400i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64);
        _abs = (_abs + ((-9223372028715321600i64 : go.GoInt64)) : go.GoInt64);
        var _startSec = (go._internal.time.Time__tzruletime._tzruleTime(_year, _startRule?.__copy__(), _stdOffset) : go.GoInt64);
        var _endSec = (go._internal.time.Time__tzruletime._tzruleTime(_year, _endRule?.__copy__(), _dstOffset) : go.GoInt64);
        var __tv0 = (true : Bool), __tv1 = (false : Bool);
var _stdIsDST = __tv1, _dstIsDST = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L345"
        if ((_endSec < _startSec : Bool)) {
            {
                final __tmp__0 = _endSec;
                final __tmp__1 = _startSec;
                _startSec = @:binopAssign __tmp__0;
                _endSec = @:binopAssign __tmp__1;
            };
            {
                final __tmp__0 = _dstName?.__copy__();
                final __tmp__1 = _stdName?.__copy__();
                _stdName = @:binopAssign __tmp__0;
                _dstName = @:binopAssign __tmp__1;
            };
            {
                final __tmp__0 = _dstOffset;
                final __tmp__1 = _stdOffset;
                _stdOffset = @:binopAssign __tmp__0;
                _dstOffset = @:binopAssign __tmp__1;
            };
            {
                final __tmp__0 = _dstIsDST;
                final __tmp__1 = _stdIsDST;
                _stdIsDST = @:binopAssign __tmp__0;
                _dstIsDST = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L356"
        if ((_ysec < _startSec : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L357"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : _stdName?.__copy__(), _1 : _stdOffset, _2 : _abs, _3 : (_startSec + _abs : go.GoInt64), _4 : _stdIsDST, _5 : true };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        } else if ((_ysec >= _endSec : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L359"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : _stdName?.__copy__(), _1 : _stdOffset, _2 : (_endSec + _abs : go.GoInt64), _3 : (_abs + (31536000i64 : go.GoInt64) : go.GoInt64), _4 : _stdIsDST, _5 : true };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L361"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; var _5 : Bool; } = { _0 : _dstName?.__copy__(), _1 : _dstOffset, _2 : (_startSec + _abs : go.GoInt64), _3 : (_endSec + _abs : go.GoInt64), _4 : _dstIsDST, _5 : true };
                _name = __tmp__._0;
                _offset = __tmp__._1;
                _start = __tmp__._2;
                _end = __tmp__._3;
                _isDST = __tmp__._4;
                _ok = __tmp__._5;
                __tmp__;
            };
        };
    }
