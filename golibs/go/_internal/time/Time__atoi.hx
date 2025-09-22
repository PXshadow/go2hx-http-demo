package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
private function _atoi__tp__0(_s:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _x = (0 : go.GoInt), _err = (null : go.Error);
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L454"
        if ((((_s.length) > (0 : go.GoInt) : Bool) && (((_s[(0 : go.GoInt)] == (45 : go.GoUInt8)) || (_s[(0 : go.GoInt)] == (43 : go.GoUInt8)) : Bool)) : Bool)) {
            _neg = _s[(0 : go.GoInt)] == ((45 : go.GoUInt8));
            _s = (_s.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        var __tmp__ = (go._internal.time.Time__leadingint._leadingInt(_s) : { var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; }), _q:go.GoUInt64 = __tmp__._0, _rem:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        _x = (_q : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L460"
        if (((_err != null) || ((_rem.length) > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L461"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.time.Time__erratoi._errAtoi };
                _x = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L463"
        if (_neg) {
            _x = -_x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L466"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _x, _1 : (null : go.Error) };
            _x = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
overload inline extern function _atoi(_s:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return _atoi__tp__0(_s);
private function _atoi__tp__1(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _x = (0 : go.GoInt), _err = (null : go.Error);
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L454"
        if ((((_s.length) > (0 : go.GoInt) : Bool) && (((_s[(0 : go.GoInt)] == (45 : go.GoUInt8)) || (_s[(0 : go.GoInt)] == (43 : go.GoUInt8)) : Bool)) : Bool)) {
            _neg = _s[(0 : go.GoInt)] == ((45 : go.GoUInt8));
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var __tmp__ = (go._internal.time.Time__leadingint._leadingInt(_s?.__copy__()) : { var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; }), _q:go.GoUInt64 = __tmp__._0, _rem:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        _x = (_q : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L460"
        if (((_err != null) || ((_rem.length) > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L461"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.time.Time__erratoi._errAtoi };
                _x = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L463"
        if (_neg) {
            _x = -_x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L466"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _x, _1 : (null : go.Error) };
            _x = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
overload inline extern function _atoi(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return _atoi__tp__1(_s);
