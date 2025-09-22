package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _joinHostPort(_host:go.GoString, _port:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1132"
        if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_host?.__copy__(), (58 : go.GoUInt8)) >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1133"
            return (((("[" : go.GoString) + _host?.__copy__() : go.GoString) + ("]:" : go.GoString)?.__copy__() : go.GoString) + _port?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1135"
        return ((_host + (":" : go.GoString)?.__copy__() : go.GoString) + _port?.__copy__() : go.GoString)?.__copy__();
    }
