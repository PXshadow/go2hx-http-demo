package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _madd(_a:go.GoInt32, _b:go.GoInt32, _c:go.GoInt32):{ var _0 : go.GoInt32; var _1 : Bool; } {
        var _next = (0 : go.GoInt32), _overflow = false;
        var _p = ((_b : go.GoInt64) * (_c : go.GoInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L175"
        if ((_p > ((2147483647i64 : go.GoInt64) - (_a : go.GoInt64) : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L176"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : (0 : go.GoInt32), _1 : true };
                _next = __tmp__._0;
                _overflow = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L178"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : (_a + (_p : go.GoInt32) : go.GoInt32), _1 : false };
            _next = __tmp__._0;
            _overflow = __tmp__._1;
            __tmp__;
        };
    }
