package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.net.netip.Netip.T_parseAddrError_asInterface) class T_parseAddrError_static_extension {
    @:keep
    @:tdfield
    static public function error( _err:go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError):go.GoString {
        @:recv var _err:go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError = _err?.__copy__();
        var _q = (go._internal.strconv.Strconv_quote.quote : go.GoString -> go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L148"
        if (_err._at != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L149"
            return ((((((("ParseAddr(" : go.GoString) + _q(_err._in?.__copy__())?.__copy__() : go.GoString) + ("): " : go.GoString)?.__copy__() : go.GoString) + _err._msg?.__copy__() : go.GoString) + (" (at " : go.GoString)?.__copy__() : go.GoString) + _q(_err._at?.__copy__())?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L151"
        return (((("ParseAddr(" : go.GoString) + _q(_err._in?.__copy__())?.__copy__() : go.GoString) + ("): " : go.GoString)?.__copy__() : go.GoString) + _err._msg?.__copy__() : go.GoString)?.__copy__();
    }
}
