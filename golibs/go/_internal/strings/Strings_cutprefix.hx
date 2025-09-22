package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function cutPrefix(_s:go.GoString, _prefix:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } {
        var _after = ("" : go.GoString), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1290"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_s?.__copy__(), _prefix?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1291"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : _s?.__copy__(), _1 : false };
                _after = __tmp__._0;
                _found = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1293"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (_s.__slice__((_prefix.length)) : go.GoString)?.__copy__(), _1 : true };
            _after = __tmp__._0;
            _found = __tmp__._1;
            __tmp__;
        };
    }
