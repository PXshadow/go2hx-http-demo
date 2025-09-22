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
function _parseArgNumber(_format:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } {
        var _index = (0 : go.GoInt), _wid = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L976"
        if (((_format.length) < (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L977"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (1 : go.GoInt), _2 : false };
                _index = __tmp__._0;
                _wid = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L981"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (_format.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L982"
                if (_format[(_i : go.GoInt)] == ((93 : go.GoUInt8))) {
                    var __tmp__ = go._internal.fmt.Fmt__parsenum._parsenum(_format.__copy__(), (1 : go.GoInt), _i), _width:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1, _newi:go.GoInt = __tmp__._2;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L984"
                    if ((!_ok || (_newi != _i) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L985"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (_i + (1 : go.GoInt) : go.GoInt), _2 : false };
                            _index = __tmp__._0;
                            _wid = __tmp__._1;
                            _ok = __tmp__._2;
                            __tmp__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L987"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (_width - (1 : go.GoInt) : go.GoInt), _1 : (_i + (1 : go.GoInt) : go.GoInt), _2 : true };
                        _index = __tmp__._0;
                        _wid = __tmp__._1;
                        _ok = __tmp__._2;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L990"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (1 : go.GoInt), _2 : false };
            _index = __tmp__._0;
            _wid = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }
