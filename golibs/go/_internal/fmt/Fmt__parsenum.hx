package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
function _parsenum(_s:go.GoString, _start:go.GoInt, _end:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoInt; } {
        var _num = (0 : go.GoInt), _isnum = false, _newi = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L358"
        if ((_start >= _end : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L359"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoInt; } = { _0 : (0 : go.GoInt), _1 : false, _2 : _end };
                _num = __tmp__._0;
                _isnum = __tmp__._1;
                _newi = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L361"
        {
            _newi = _start;
            while ((((_newi < _end : Bool) && ((48 : go.GoUInt8) <= _s[(_newi : go.GoInt)] : Bool) : Bool) && (_s[(_newi : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L362"
                if (go._internal.fmt.Fmt__toolarge._tooLarge(_num)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L363"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoInt; } = { _0 : (0 : go.GoInt), _1 : false, _2 : _end };
                        _num = __tmp__._0;
                        _isnum = __tmp__._1;
                        _newi = __tmp__._2;
                        __tmp__;
                    };
                };
_num = ((_num * (10 : go.GoInt) : go.GoInt) + ((_s[(_newi : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt) : go.GoInt);
_isnum = true;
                _newi++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L368"
        return { _0 : _num, _1 : _isnum, _2 : _newi };
    }
