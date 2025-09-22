package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function split(_path:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _dir = ("" : go.GoString), _file = ("" : go.GoString);
        var _i = (go._internal.path.Path__lastslash._lastSlash(_path?.__copy__()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L154"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (_path.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), _1 : (_path.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() };
            _dir = __tmp__._0;
            _file = __tmp__._1;
            __tmp__;
        };
    }
