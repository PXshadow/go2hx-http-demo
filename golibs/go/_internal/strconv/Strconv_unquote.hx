package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function unquote(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        var __tmp__ = go._internal.strconv.Strconv__unquote._unquote(_s?.__copy__(), true), _out:go.GoString = __tmp__._0, _rem:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L387"
        if (((_rem.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L388"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.strconv.Strconv_errsyntax.errSyntax };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L390"
        return { _0 : _out?.__copy__(), _1 : _err };
    }
