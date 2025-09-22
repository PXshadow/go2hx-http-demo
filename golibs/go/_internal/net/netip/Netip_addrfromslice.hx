package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function addrFromSlice(_slice:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : Bool; } {
        var _ip = ({} : go._internal.net.netip.Netip_addr.Addr), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L340"
        {
            final __value__ = (_slice.length);
            if (__value__ == ((4 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L342"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : Bool; } = { _0 : go._internal.net.netip.Netip_addrfrom4.addrFrom4((_slice : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), _1 : true };
                    _ip = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            } else if (__value__ == ((16 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L344"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : Bool; } = { _0 : go._internal.net.netip.Netip_addrfrom16.addrFrom16((_slice : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), _1 : true };
                    _ip = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L346"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : Bool; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : false };
            _ip = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
