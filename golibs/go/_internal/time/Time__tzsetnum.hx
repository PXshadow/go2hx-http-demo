package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _tzsetNum(_s:go.GoString, _min:go.GoInt, _max:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } {
        var _num = (0 : go.GoInt), _rest = ("" : go.GoString), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L534"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L535"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _num = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        _num = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L538"
        if (_s != null) for (_i => _r in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L539"
            if (((_r < (48 : go.GoInt32) : Bool) || (_r > (57 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L540"
                if (((_i == (0 : go.GoInt)) || (_num < _min : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L541"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                        _num = __tmp__._0;
                        _rest = __tmp__._1;
                        _ok = __tmp__._2;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L543"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : _num, _1 : (_s.__slice__(_i) : go.GoString)?.__copy__(), _2 : true };
                    _num = __tmp__._0;
                    _rest = __tmp__._1;
                    _ok = __tmp__._2;
                    __tmp__;
                };
            };
            _num = (_num * ((10 : go.GoInt)) : go.GoInt);
            _num = (_num + (((_r : go.GoInt) - (48 : go.GoInt) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L547"
            if ((_num > _max : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L548"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                    _num = __tmp__._0;
                    _rest = __tmp__._1;
                    _ok = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L551"
        if ((_num < _min : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L552"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _num = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L554"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : _num, _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : true };
            _num = __tmp__._0;
            _rest = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }
