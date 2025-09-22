package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _decodeDigit(_x:go.GoUInt8):{ var _0 : go.GoInt32; var _1 : Bool; } {
        var _digit = (0 : go.GoInt32), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L182"
        if ((((48 : go.GoUInt8) <= _x : Bool) && (_x <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L184"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : ((_x - (22 : go.GoUInt8) : go.GoUInt8) : go.GoInt32), _1 : true };
                _digit = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if ((((65 : go.GoUInt8) <= _x : Bool) && (_x <= (90 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L186"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : ((_x - (65 : go.GoUInt8) : go.GoUInt8) : go.GoInt32), _1 : true };
                _digit = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if ((((97 : go.GoUInt8) <= _x : Bool) && (_x <= (122 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L188"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : ((_x - (97 : go.GoUInt8) : go.GoUInt8) : go.GoInt32), _1 : true };
                _digit = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L190"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : (0 : go.GoInt32), _1 : false };
            _digit = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
