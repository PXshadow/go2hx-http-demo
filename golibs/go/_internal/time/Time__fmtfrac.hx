package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _fmtFrac(_buf:go.Slice<go.GoUInt8>, _v:go.GoUInt64, _prec:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoUInt64; } {
        var _nw = (0 : go.GoInt), _nv = (0 : go.GoUInt64);
        var _w = (_buf.length : go.GoInt);
        var _print = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L725"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _prec : Bool)) {
                var _digit = (_v % (10i64 : go.GoUInt64) : go.GoUInt64);
_print = (_print || (_digit != (0i64 : go.GoUInt64)) : Bool);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L728"
                if (_print) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L729"
                    _w--;
                    _buf[(_w : go.GoInt)] = ((_digit : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8);
                };
_v = (_v / ((10i64 : go.GoUInt64)) : go.GoUInt64);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L734"
        if (_print) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L735"
            _w--;
            _buf[(_w : go.GoInt)] = (46 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L738"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoUInt64; } = { _0 : _w, _1 : _v };
            _nw = __tmp__._0;
            _nv = __tmp__._1;
            __tmp__;
        };
    }
