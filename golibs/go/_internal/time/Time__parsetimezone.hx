package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _parseTimeZone(_value:go.GoString):{ var _0 : go.GoInt; var _1 : Bool; } {
        var _length = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1412"
        if (((_value.length) < (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1413"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (0 : go.GoInt), _1 : false };
                _length = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1416"
        if ((((_value.length) >= (4 : go.GoInt) : Bool) && ((((_value.__slice__(0, (4 : go.GoInt)) : go.GoString) == ("ChST" : go.GoString)) || ((_value.__slice__(0, (4 : go.GoInt)) : go.GoString) == ("MeST" : go.GoString)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1417"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (4 : go.GoInt), _1 : true };
                _length = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1420"
        if ((_value.__slice__(0, (3 : go.GoInt)) : go.GoString) == (("GMT" : go.GoString))) {
            _length = go._internal.time.Time__parsegmt._parseGMT(_value?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1422"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _length, _1 : true };
                _length = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1425"
        if (((_value[(0 : go.GoInt)] == (43 : go.GoUInt8)) || (_value[(0 : go.GoInt)] == (45 : go.GoUInt8)) : Bool)) {
            _length = go._internal.time.Time__parsesignedoffset._parseSignedOffset(_value?.__copy__());
            var _ok = (_length > (0 : go.GoInt) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1428"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _length, _1 : _ok };
                _length = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        var _nUpper:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1432"
        {
            _nUpper = (0 : go.GoInt);
            while ((_nUpper < (6 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1433"
                if ((_nUpper >= (_value.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1434"
                    break;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1436"
                {
                    var _c = (_value[(_nUpper : go.GoInt)] : go.GoUInt8);
                    if (((_c < (65 : go.GoUInt8) : Bool) || ((90 : go.GoUInt8) < _c : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1437"
                        break;
                    };
                };
                _nUpper++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1440"
        {
            final __value__ = _nUpper;
            if (__value__ == ((0 : go.GoInt)) || __value__ == ((1 : go.GoInt)) || __value__ == ((2 : go.GoInt)) || __value__ == ((6 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1442"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (0 : go.GoInt), _1 : false };
                    _length = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            } else if (__value__ == ((5 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1444"
                if (_value[(4 : go.GoInt)] == ((84 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1445"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (5 : go.GoInt), _1 : true };
                        _length = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                };
            } else if (__value__ == ((4 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1449"
                if (((_value[(3 : go.GoInt)] == (84 : go.GoUInt8)) || ((_value.__slice__(0, (4 : go.GoInt)) : go.GoString) == ("WITA" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1450"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (4 : go.GoInt), _1 : true };
                        _length = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                };
            } else if (__value__ == ((3 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1453"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (3 : go.GoInt), _1 : true };
                    _length = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1455"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (0 : go.GoInt), _1 : false };
            _length = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
