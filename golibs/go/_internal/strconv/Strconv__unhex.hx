package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _unhex(_b:go.GoUInt8):{ var _0 : go.GoInt32; var _1 : Bool; } {
        var _v = (0 : go.GoInt32), _ok = false;
        var _c = (_b : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L237"
        if ((((48 : go.GoInt32) <= _c : Bool) && (_c <= (57 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L239"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : (_c - (48 : go.GoInt32) : go.GoInt32), _1 : true };
                _v = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if ((((97 : go.GoInt32) <= _c : Bool) && (_c <= (102 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L241"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : ((_c - (97 : go.GoInt32) : go.GoInt32) + (10 : go.GoInt32) : go.GoInt32), _1 : true };
                _v = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if ((((65 : go.GoInt32) <= _c : Bool) && (_c <= (70 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L243"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : ((_c - (65 : go.GoInt32) : go.GoInt32) + (10 : go.GoInt32) : go.GoInt32), _1 : true };
                _v = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L245"
        return { _0 : _v, _1 : _ok };
    }
