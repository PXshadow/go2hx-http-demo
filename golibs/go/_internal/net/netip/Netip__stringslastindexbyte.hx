package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _stringsLastIndexByte(_s:go.GoString, _b:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/leaf_alts.go#L11"
        {
            var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/leaf_alts.go#L12"
                if (_s[(_i : go.GoInt)] == (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/leaf_alts.go#L13"
                    return _i;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/leaf_alts.go#L16"
        return (-1 : go.GoInt);
    }
