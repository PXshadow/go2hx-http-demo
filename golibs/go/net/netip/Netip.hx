package go.net.netip;
/**
    * Addr represents an IPv4 or IPv6 address (with or without a scoped
    * addressing zone), similar to [net.IP] or [net.IPAddr].
    * 
    * Unlike [net.IP] or [net.IPAddr], Addr is a comparable value
    * type (it supports == and can be a map key) and is immutable.
    * 
    * The zero Addr is not a valid IP address.
    * Addr{} is distinct from both 0.0.0.0 and ::.
    
    
    * @see https://pkg.go.dev/net/netip/#Addr
**/
@:eager typedef Addr = go._internal.net.netip.Netip_addr.Addr;
/**
    * AddrPort is an IP and a port number.
    
    
    * @see https://pkg.go.dev/net/netip/#AddrPort
**/
@:eager typedef AddrPort = go._internal.net.netip.Netip_addrport.AddrPort;
/**
    * Prefix is an IP address prefix (CIDR) representing an IP network.
    * 
    * The first Bits() of Addr() are specified. The remaining bits match any address.
    * The range of Bits() is [0,32] for IPv4 or [0,128] for IPv6.
    
    
    * @see https://pkg.go.dev/net/netip/#Prefix
**/
@:eager typedef Prefix = go._internal.net.netip.Netip_prefix.Prefix;
@:eager typedef Addr_asInterface = go._internal.net.netip.Netip_addr_asinterface.Addr_asInterface;
@:eager typedef AddrPointer = go._internal.net.netip.Netip_addrpointer.AddrPointer;
@:eager typedef AddrPort_asInterface = go._internal.net.netip.Netip_addrport_asinterface.AddrPort_asInterface;
@:eager typedef AddrPortPointer = go._internal.net.netip.Netip_addrportpointer.AddrPortPointer;
@:eager typedef Prefix_asInterface = go._internal.net.netip.Netip_prefix_asinterface.Prefix_asInterface;
@:eager typedef PrefixPointer = go._internal.net.netip.Netip_prefixpointer.PrefixPointer;
@:eager typedef AddrPointer_asInterface = go._internal.net.netip.Netip_addrpointer_asinterface.AddrPointer_asInterface;
@:eager typedef AddrPointerPointer = go._internal.net.netip.Netip_addrpointerpointer.AddrPointerPointer;
@:eager typedef AddrPortPointer_asInterface = go._internal.net.netip.Netip_addrportpointer_asinterface.AddrPortPointer_asInterface;
@:eager typedef AddrPortPointerPointer = go._internal.net.netip.Netip_addrportpointerpointer.AddrPortPointerPointer;
@:eager typedef PrefixPointer_asInterface = go._internal.net.netip.Netip_prefixpointer_asinterface.PrefixPointer_asInterface;
@:eager typedef PrefixPointerPointer = go._internal.net.netip.Netip_prefixpointerpointer.PrefixPointerPointer;
/**
    * Package netip defines an IP address type that's a small value type.
    * Building on that [Addr] type, the package also defines [AddrPort] (an
    * IP address and a port) and [Prefix] (an IP address and a bit length
    * prefix).
    * 
    * Compared to the [net.IP] type, [Addr] type takes less memory, is immutable,
    * and is comparable (supports == and being a map key).
**/
class Netip {
    /**
        * IPv6LinkLocalAllNodes returns the IPv6 link-local all nodes multicast
        * address ff02::1.
        * @see https://pkg.go.dev/net/netip/#IPv6LinkLocalAllNodes
    **/
    static public inline function iPv6LinkLocalAllNodes():go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_ipv6linklocalallnodes.iPv6LinkLocalAllNodes();
    /**
        * IPv6LinkLocalAllRouters returns the IPv6 link-local all routers multicast
        * address ff02::2.
        * @see https://pkg.go.dev/net/netip/#IPv6LinkLocalAllRouters
    **/
    static public inline function iPv6LinkLocalAllRouters():go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_ipv6linklocalallrouters.iPv6LinkLocalAllRouters();
    /**
        * IPv6Loopback returns the IPv6 loopback address ::1.
        * @see https://pkg.go.dev/net/netip/#IPv6Loopback
    **/
    static public inline function iPv6Loopback():go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_ipv6loopback.iPv6Loopback();
    /**
        * IPv6Unspecified returns the IPv6 unspecified address "::".
        * @see https://pkg.go.dev/net/netip/#IPv6Unspecified
    **/
    static public inline function iPv6Unspecified():go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_ipv6unspecified.iPv6Unspecified();
    /**
        * IPv4Unspecified returns the IPv4 unspecified address "0.0.0.0".
        * @see https://pkg.go.dev/net/netip/#IPv4Unspecified
    **/
    static public inline function iPv4Unspecified():go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_ipv4unspecified.iPv4Unspecified();
    /**
        * AddrFrom4 returns the address of the IPv4 address given by the bytes in addr.
        * @see https://pkg.go.dev/net/netip/#AddrFrom4
    **/
    static public inline function addrFrom4(_addr:go.GoArray<go.GoUInt8>):go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_addrfrom4.addrFrom4(_addr);
    /**
        * AddrFrom16 returns the IPv6 address given by the bytes in addr.
        * An IPv4-mapped IPv6 address is left as an IPv6 address.
        * (Use Unmap to convert them if needed.)
        * @see https://pkg.go.dev/net/netip/#AddrFrom16
    **/
    static public inline function addrFrom16(_addr:go.GoArray<go.GoUInt8>):go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_addrfrom16.addrFrom16(_addr);
    /**
        * ParseAddr parses s as an IP address, returning the result. The string
        * s can be in dotted decimal ("192.0.2.1"), IPv6 ("2001:db8::68"),
        * or IPv6 with a scoped addressing zone ("fe80::1cc0:3e8c:119f:c2e1%ens18").
        * @see https://pkg.go.dev/net/netip/#ParseAddr
    **/
    static public inline function parseAddr(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } return go._internal.net.netip.Netip_parseaddr.parseAddr(_s);
    /**
        * MustParseAddr calls ParseAddr(s) and panics on error.
        * It is intended for use in tests with hard-coded strings.
        * @see https://pkg.go.dev/net/netip/#MustParseAddr
    **/
    static public inline function mustParseAddr(_s:go.GoString):go._internal.net.netip.Netip_addr.Addr return go._internal.net.netip.Netip_mustparseaddr.mustParseAddr(_s);
    /**
        * AddrFromSlice parses the 4- or 16-byte byte slice as an IPv4 or IPv6 address.
        * Note that a net.IP can be passed directly as the []byte argument.
        * If slice's length is not 4 or 16, AddrFromSlice returns Addr{}, false.
        * @see https://pkg.go.dev/net/netip/#AddrFromSlice
    **/
    static public inline function addrFromSlice(_slice:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : Bool; } return go._internal.net.netip.Netip_addrfromslice.addrFromSlice(_slice);
    /**
        * AddrPortFrom returns an AddrPort with the provided IP and port.
        * It does not allocate.
        * @see https://pkg.go.dev/net/netip/#AddrPortFrom
    **/
    static public inline function addrPortFrom(_ip:Addr, _port:go.GoUInt16):go._internal.net.netip.Netip_addrport.AddrPort return go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_ip, _port);
    /**
        * ParseAddrPort parses s as an AddrPort.
        * 
        * It doesn't do any name resolution: both the address and the port
        * must be numeric.
        * @see https://pkg.go.dev/net/netip/#ParseAddrPort
    **/
    static public inline function parseAddrPort(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_addrport.AddrPort; var _1 : go.Error; } return go._internal.net.netip.Netip_parseaddrport.parseAddrPort(_s);
    /**
        * MustParseAddrPort calls ParseAddrPort(s) and panics on error.
        * It is intended for use in tests with hard-coded strings.
        * @see https://pkg.go.dev/net/netip/#MustParseAddrPort
    **/
    static public inline function mustParseAddrPort(_s:go.GoString):go._internal.net.netip.Netip_addrport.AddrPort return go._internal.net.netip.Netip_mustparseaddrport.mustParseAddrPort(_s);
    /**
        * PrefixFrom returns a Prefix with the provided IP address and bit
        * prefix length.
        * 
        * It does not allocate. Unlike Addr.Prefix, PrefixFrom does not mask
        * off the host bits of ip.
        * 
        * If bits is less than zero or greater than ip.BitLen, Prefix.Bits
        * will return an invalid value -1.
        * @see https://pkg.go.dev/net/netip/#PrefixFrom
    **/
    static public inline function prefixFrom(_ip:Addr, _bits:go.GoInt):go._internal.net.netip.Netip_prefix.Prefix return go._internal.net.netip.Netip_prefixfrom.prefixFrom(_ip, _bits);
    /**
        * ParsePrefix parses s as an IP address prefix.
        * The string can be in the form "192.168.1.0/24" or "2001:db8::/32",
        * the CIDR notation defined in RFC 4632 and RFC 4291.
        * IPv6 zones are not permitted in prefixes, and an error will be returned if a
        * zone is present.
        * 
        * Note that masked address bits are not zeroed. Use Masked for that.
        * @see https://pkg.go.dev/net/netip/#ParsePrefix
    **/
    static public inline function parsePrefix(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_prefix.Prefix; var _1 : go.Error; } return go._internal.net.netip.Netip_parseprefix.parsePrefix(_s);
    /**
        * MustParsePrefix calls ParsePrefix(s) and panics on error.
        * It is intended for use in tests with hard-coded strings.
        * @see https://pkg.go.dev/net/netip/#MustParsePrefix
    **/
    static public inline function mustParsePrefix(_s:go.GoString):go._internal.net.netip.Netip_prefix.Prefix return go._internal.net.netip.Netip_mustparseprefix.mustParsePrefix(_s);
}
