package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function cutSuffix(_s:go.GoString, _suffix:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } {
        var _before = ("" : go.GoString), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1301"
        if (!go._internal.strings.Strings_hassuffix.hasSuffix(_s?.__copy__(), _suffix?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1302"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : _s?.__copy__(), _1 : false };
                _before = __tmp__._0;
                _found = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1304"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (_s.__slice__(0, ((_s.length) - (_suffix.length) : go.GoInt)) : go.GoString)?.__copy__(), _1 : true };
            _before = __tmp__._0;
            _found = __tmp__._1;
            __tmp__;
        };
    }
