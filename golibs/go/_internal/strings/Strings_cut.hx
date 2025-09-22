package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function cut(_s:go.GoString, _sep:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } {
        var _before = ("" : go.GoString), _after = ("" : go.GoString), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1279"
        {
            var _i = (go._internal.strings.Strings_index.index(_s?.__copy__(), _sep?.__copy__()) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1280"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : (_s.__slice__(0, _i) : go.GoString)?.__copy__(), _1 : (_s.__slice__((_i + (_sep.length) : go.GoInt)) : go.GoString)?.__copy__(), _2 : true };
                    _before = __tmp__._0;
                    _after = __tmp__._1;
                    _found = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1282"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : _s?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            _before = __tmp__._0;
            _after = __tmp__._1;
            _found = __tmp__._2;
            __tmp__;
        };
    }
