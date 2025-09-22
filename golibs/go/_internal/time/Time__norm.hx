package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _norm(_hi:go.GoInt, _lo:go.GoInt, _base:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        var _nhi = (0 : go.GoInt), _nlo = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1436"
        if ((_lo < (0 : go.GoInt) : Bool)) {
            var _n = ((((-_lo - (1 : go.GoInt) : go.GoInt)) / _base : go.GoInt) + (1 : go.GoInt) : go.GoInt);
            _hi = (_hi - (_n) : go.GoInt);
            _lo = (_lo + ((_n * _base : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1441"
        if ((_lo >= _base : Bool)) {
            var _n = (_lo / _base : go.GoInt);
            _hi = (_hi + (_n) : go.GoInt);
            _lo = (_lo - ((_n * _base : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1446"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; } = { _0 : _hi, _1 : _lo };
            _nhi = __tmp__._0;
            _nlo = __tmp__._1;
            __tmp__;
        };
    }
