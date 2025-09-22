package go.net;
/**
    
    
    * interface is administratively up
**/
var flagUp : Flags = 1i64;
/**
    
    
    * interface supports broadcast access capability
**/
var flagBroadcast : Flags = 2i64;
/**
    
    
    * interface is a loopback interface
**/
var flagLoopback : Flags = 4i64;
/**
    
    
    * interface belongs to a point-to-point link
**/
var flagPointToPoint : Flags = 8i64;
/**
    
    
    * interface supports multicast access capability
**/
var flagMulticast : Flags = 16i64;
/**
    
    
    * interface is in running state
**/
var flagRunning : Flags = 32i64;
/**
    * IP address lengths (bytes).
    
    
**/
var iPv4len : go.GoUInt64 = 4i64;
/**
    * IP address lengths (bytes).
    
    
**/
var iPv6len : go.GoUInt64 = 16i64;
/**
    * Well-known IPv4 addresses
    
    * limited broadcast
**/
var iPv4bcast(get, set) : IP;
private function get_iPv4bcast():IP return go._internal.net.Net_ipv4bcast.iPv4bcast;
private function set_iPv4bcast(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv4bcast.iPv4bcast = v;
    return v;
}
/**
    * Well-known IPv4 addresses
    
    * all systems
**/
var iPv4allsys(get, set) : IP;
private function get_iPv4allsys():IP return go._internal.net.Net_ipv4allsys.iPv4allsys;
private function set_iPv4allsys(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv4allsys.iPv4allsys = v;
    return v;
}
/**
    * Well-known IPv4 addresses
    
    * all routers
**/
var iPv4allrouter(get, set) : IP;
private function get_iPv4allrouter():IP return go._internal.net.Net_ipv4allrouter.iPv4allrouter;
private function set_iPv4allrouter(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv4allrouter.iPv4allrouter = v;
    return v;
}
/**
    * Well-known IPv4 addresses
    
    * all zeros
**/
var iPv4zero(get, set) : IP;
private function get_iPv4zero():IP return go._internal.net.Net_ipv4zero.iPv4zero;
private function set_iPv4zero(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv4zero.iPv4zero = v;
    return v;
}
/**
    * Well-known IPv6 addresses
    
    
**/
var iPv6zero(get, set) : IP;
private function get_iPv6zero():IP return go._internal.net.Net_ipv6zero.iPv6zero;
private function set_iPv6zero(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv6zero.iPv6zero = v;
    return v;
}
/**
    * Well-known IPv6 addresses
    
    
**/
var iPv6unspecified(get, set) : IP;
private function get_iPv6unspecified():IP return go._internal.net.Net_ipv6unspecified.iPv6unspecified;
private function set_iPv6unspecified(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv6unspecified.iPv6unspecified = v;
    return v;
}
/**
    * Well-known IPv6 addresses
    
    
**/
var iPv6loopback(get, set) : IP;
private function get_iPv6loopback():IP return go._internal.net.Net_ipv6loopback.iPv6loopback;
private function set_iPv6loopback(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv6loopback.iPv6loopback = v;
    return v;
}
/**
    * Well-known IPv6 addresses
    
    
**/
var iPv6interfacelocalallnodes(get, set) : IP;
private function get_iPv6interfacelocalallnodes():IP return go._internal.net.Net_ipv6interfacelocalallnodes.iPv6interfacelocalallnodes;
private function set_iPv6interfacelocalallnodes(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv6interfacelocalallnodes.iPv6interfacelocalallnodes = v;
    return v;
}
/**
    * Well-known IPv6 addresses
    
    
**/
var iPv6linklocalallnodes(get, set) : IP;
private function get_iPv6linklocalallnodes():IP return go._internal.net.Net_ipv6linklocalallnodes.iPv6linklocalallnodes;
private function set_iPv6linklocalallnodes(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv6linklocalallnodes.iPv6linklocalallnodes = v;
    return v;
}
/**
    * Well-known IPv6 addresses
    
    
**/
var iPv6linklocalallrouters(get, set) : IP;
private function get_iPv6linklocalallrouters():IP return go._internal.net.Net_ipv6linklocalallrouters.iPv6linklocalallrouters;
private function set_iPv6linklocalallrouters(v:IP):go._internal.net.Net_ip.IP {
    go._internal.net.Net_ipv6linklocalallrouters.iPv6linklocalallrouters = v;
    return v;
}
/**
    * DefaultResolver is the resolver used by the package-level Lookup
    * functions and by Dialers without a specified Resolver.
    
    
**/
var defaultResolver(get, set) : go.Ref<go._internal.net.Net_resolver.Resolver>;
private function get_defaultResolver():go.Ref<go._internal.net.Net_resolver.Resolver> return go._internal.net.Net_defaultresolver.defaultResolver;
private function set_defaultResolver(v:go.Ref<go._internal.net.Net_resolver.Resolver>):go.Ref<go._internal.net.Net_resolver.Resolver> {
    go._internal.net.Net_defaultresolver.defaultResolver = v;
    return v;
}
/**
    * Various errors contained in OpError.
    
    
**/
var errWriteToConnected(get, set) : go.Error;
private function get_errWriteToConnected():go.Error return go._internal.net.Net_errwritetoconnected.errWriteToConnected;
private function set_errWriteToConnected(v:go.Error):go.Error {
    go._internal.net.Net_errwritetoconnected.errWriteToConnected = v;
    return v;
}
/**
    * ErrClosed is the error returned by an I/O call on a network
    * connection that has already been closed, or that is closed by
    * another goroutine before the I/O is completed. This may be wrapped
    * in another error, and should normally be tested using
    * errors.Is(err, net.ErrClosed).
    
    
**/
var errClosed(get, set) : go.Error;
private function get_errClosed():go.Error return go._internal.net.Net_errclosed.errClosed;
private function set_errClosed(v:go.Error):go.Error {
    go._internal.net.Net_errclosed.errClosed = v;
    return v;
}
/**
    * Addr represents a network end point address.
    * 
    * The two methods Network and String conventionally return strings
    * that can be passed as the arguments to Dial, but the exact form
    * and meaning of the strings is up to the implementation.
    
    
    * @see https://pkg.go.dev/net/#Addr
**/
@:eager typedef Addr = go._internal.net.Net_addr.Addr;
/**
    * Conn is a generic stream-oriented network connection.
    * 
    * Multiple goroutines may invoke methods on a Conn simultaneously.
    
    
    * @see https://pkg.go.dev/net/#Conn
**/
@:eager typedef Conn = go._internal.net.Net_conn.Conn;
/**
    * PacketConn is a generic packet-oriented network connection.
    * 
    * Multiple goroutines may invoke methods on a PacketConn simultaneously.
    
    
    * @see https://pkg.go.dev/net/#PacketConn
**/
@:eager typedef PacketConn = go._internal.net.Net_packetconn.PacketConn;
/**
    * A Listener is a generic network listener for stream-oriented protocols.
    * 
    * Multiple goroutines may invoke methods on a Listener simultaneously.
    
    
    * @see https://pkg.go.dev/net/#Listener
**/
@:eager typedef Listener = go._internal.net.Net_listener.Listener;
/**
    * An Error represents a network error.
    
    
    * @see https://pkg.go.dev/net/#Error
**/
@:eager typedef Error = go._internal.net.Net_error.Error;
/**
    * A Dialer contains options for connecting to an address.
    * 
    * The zero value for each field is equivalent to dialing
    * without that option. Dialing with the zero value of Dialer
    * is therefore equivalent to just calling the Dial function.
    * 
    * It is safe to call Dialer's methods concurrently.
    
    
    * @see https://pkg.go.dev/net/#Dialer
**/
@:eager typedef Dialer = go._internal.net.Net_dialer.Dialer;
/**
    * ListenConfig contains options for listening to an address.
    
    
    * @see https://pkg.go.dev/net/#ListenConfig
**/
@:eager typedef ListenConfig = go._internal.net.Net_listenconfig.ListenConfig;
/**
    * An SRV represents a single DNS SRV record.
    
    
    * @see https://pkg.go.dev/net/#SRV
**/
@:eager typedef SRV = go._internal.net.Net_srv.SRV;
/**
    * An MX represents a single DNS MX record.
    
    
    * @see https://pkg.go.dev/net/#MX
**/
@:eager typedef MX = go._internal.net.Net_mx.MX;
/**
    * An NS represents a single DNS NS record.
    
    
    * @see https://pkg.go.dev/net/#NS
**/
@:eager typedef NS = go._internal.net.Net_ns.NS;
/**
    * Interface represents a mapping between network interface name
    * and index. It also represents network interface facility
    * information.
    
    
    * @see https://pkg.go.dev/net/#Interface
**/
@:eager typedef Interface = go._internal.net.Net_interface.Interface;
/**
    * An IPNet represents an IP network.
    
    
    * @see https://pkg.go.dev/net/#IPNet
**/
@:eager typedef IPNet = go._internal.net.Net_ipnet.IPNet;
/**
    * IPAddr represents the address of an IP end point.
    
    
    * @see https://pkg.go.dev/net/#IPAddr
**/
@:eager typedef IPAddr = go._internal.net.Net_ipaddr.IPAddr;
/**
    * IPConn is the implementation of the Conn and PacketConn interfaces
    * for IP network connections.
    
    
    * @see https://pkg.go.dev/net/#IPConn
**/
@:eager typedef IPConn = go._internal.net.Net_ipconn.IPConn;
/**
    * A Resolver looks up names and numbers.
    * 
    * A nil *Resolver is equivalent to a zero Resolver.
    
    
    * @see https://pkg.go.dev/net/#Resolver
**/
@:eager typedef Resolver = go._internal.net.Net_resolver.Resolver;
/**
    * OpError is the error type usually returned by functions in the net
    * package. It describes the operation, network type, and address of
    * an error.
    
    
    * @see https://pkg.go.dev/net/#OpError
**/
@:eager typedef OpError = go._internal.net.Net_operror.OpError;
/**
    * A ParseError is the error type of literal network address parsers.
    
    
    * @see https://pkg.go.dev/net/#ParseError
**/
@:eager typedef ParseError = go._internal.net.Net_parseerror.ParseError;
/**
    
    
    
    * @see https://pkg.go.dev/net/#AddrError
**/
@:eager typedef AddrError = go._internal.net.Net_addrerror.AddrError;
/**
    * DNSConfigError represents an error reading the machine's DNS configuration.
    * (No longer used; kept for compatibility.)
    
    
    * @see https://pkg.go.dev/net/#DNSConfigError
**/
@:eager typedef DNSConfigError = go._internal.net.Net_dnsconfigerror.DNSConfigError;
/**
    * DNSError represents a DNS lookup error.
    
    
    * @see https://pkg.go.dev/net/#DNSError
**/
@:eager typedef DNSError = go._internal.net.Net_dnserror.DNSError;
/**
    * TCPAddr represents the address of a TCP end point.
    
    
    * @see https://pkg.go.dev/net/#TCPAddr
**/
@:eager typedef TCPAddr = go._internal.net.Net_tcpaddr.TCPAddr;
/**
    * TCPConn is an implementation of the Conn interface for TCP network
    * connections.
    
    
    * @see https://pkg.go.dev/net/#TCPConn
**/
@:eager typedef TCPConn = go._internal.net.Net_tcpconn.TCPConn;
/**
    * TCPListener is a TCP network listener. Clients should typically
    * use variables of type Listener instead of assuming TCP.
    
    
    * @see https://pkg.go.dev/net/#TCPListener
**/
@:eager typedef TCPListener = go._internal.net.Net_tcplistener.TCPListener;
/**
    * UDPAddr represents the address of a UDP end point.
    
    
    * @see https://pkg.go.dev/net/#UDPAddr
**/
@:eager typedef UDPAddr = go._internal.net.Net_udpaddr.UDPAddr;
/**
    * UDPConn is the implementation of the Conn and PacketConn interfaces
    * for UDP network connections.
    
    
    * @see https://pkg.go.dev/net/#UDPConn
**/
@:eager typedef UDPConn = go._internal.net.Net_udpconn.UDPConn;
/**
    * UnixAddr represents the address of a Unix domain socket end point.
    
    
    * @see https://pkg.go.dev/net/#UnixAddr
**/
@:eager typedef UnixAddr = go._internal.net.Net_unixaddr.UnixAddr;
/**
    * UnixConn is an implementation of the Conn interface for connections
    * to Unix domain sockets.
    
    
    * @see https://pkg.go.dev/net/#UnixConn
**/
@:eager typedef UnixConn = go._internal.net.Net_unixconn.UnixConn;
/**
    * UnixListener is a Unix domain socket listener. Clients should
    * typically use variables of type Listener instead of assuming Unix
    * domain sockets.
    
    
    * @see https://pkg.go.dev/net/#UnixListener
**/
@:eager typedef UnixListener = go._internal.net.Net_unixlistener.UnixListener;
/**
    
    * @see https://pkg.go.dev/net/#Flags
**/
@:eager typedef Flags = go._internal.net.Net_flags.Flags;
/**
    * An IP is a single IP address, a slice of bytes.
    * Functions in this package accept either 4-byte (IPv4)
    * or 16-byte (IPv6) slices as input.
    * 
    * Note that in this documentation, referring to an
    * IP address as an IPv4 address or an IPv6 address
    * is a semantic property of the address, not just the
    * length of the byte slice: a 16-byte slice can still
    * be an IPv4 address.
    * @see https://pkg.go.dev/net/#IP
**/
@:eager typedef IP = go._internal.net.Net_ip.IP;
/**
    * An IPMask is a bitmask that can be used to manipulate
    * IP addresses for IP addressing and routing.
    * 
    * See type IPNet and func ParseCIDR for details.
    * @see https://pkg.go.dev/net/#IPMask
**/
@:eager typedef IPMask = go._internal.net.Net_ipmask.IPMask;
/**
    * A HardwareAddr represents a physical hardware address.
    * @see https://pkg.go.dev/net/#HardwareAddr
**/
@:eager typedef HardwareAddr = go._internal.net.Net_hardwareaddr.HardwareAddr;
/**
    
    * @see https://pkg.go.dev/net/#UnknownNetworkError
**/
@:eager typedef UnknownNetworkError = go._internal.net.Net_unknownnetworkerror.UnknownNetworkError;
/**
    
    * @see https://pkg.go.dev/net/#InvalidAddrError
**/
@:eager typedef InvalidAddrError = go._internal.net.Net_invalidaddrerror.InvalidAddrError;
/**
    * Buffers contains zero or more runs of bytes to write.
    * 
    * On certain machines, for certain types of connections, this is
    * optimized into an OS-specific batch write operation (such as
    * "writev").
    * @see https://pkg.go.dev/net/#Buffers
**/
@:eager typedef Buffers = go._internal.net.Net_buffers.Buffers;
@:eager typedef HaxeAddr = go._internal.net.Net_haxeaddr.HaxeAddr;
@:eager typedef HaxeConn = go._internal.net.Net_haxeconn.HaxeConn;
@:eager typedef HaxeListener = go._internal.net.Net_haxelistener.HaxeListener;
@:eager typedef Dialer_asInterface = go._internal.net.Net_dialer_asinterface.Dialer_asInterface;
@:eager typedef DialerPointer = go._internal.net.Net_dialerpointer.DialerPointer;
@:eager typedef ListenConfig_asInterface = go._internal.net.Net_listenconfig_asinterface.ListenConfig_asInterface;
@:eager typedef ListenConfigPointer = go._internal.net.Net_listenconfigpointer.ListenConfigPointer;
@:eager typedef SRV_asInterface = go._internal.net.Net_srv_asinterface.SRV_asInterface;
@:eager typedef SRVPointer = go._internal.net.Net_srvpointer.SRVPointer;
@:eager typedef MX_asInterface = go._internal.net.Net_mx_asinterface.MX_asInterface;
@:eager typedef MXPointer = go._internal.net.Net_mxpointer.MXPointer;
@:eager typedef NS_asInterface = go._internal.net.Net_ns_asinterface.NS_asInterface;
@:eager typedef NSPointer = go._internal.net.Net_nspointer.NSPointer;
@:eager typedef Interface_asInterface = go._internal.net.Net_interface_asinterface.Interface_asInterface;
@:eager typedef InterfacePointer = go._internal.net.Net_interfacepointer.InterfacePointer;
@:eager typedef IPNet_asInterface = go._internal.net.Net_ipnet_asinterface.IPNet_asInterface;
@:eager typedef IPNetPointer = go._internal.net.Net_ipnetpointer.IPNetPointer;
@:eager typedef IPAddr_asInterface = go._internal.net.Net_ipaddr_asinterface.IPAddr_asInterface;
@:eager typedef IPAddrPointer = go._internal.net.Net_ipaddrpointer.IPAddrPointer;
@:eager typedef IPConn_asInterface = go._internal.net.Net_ipconn_asinterface.IPConn_asInterface;
@:eager typedef IPConnPointer = go._internal.net.Net_ipconnpointer.IPConnPointer;
@:eager typedef Resolver_asInterface = go._internal.net.Net_resolver_asinterface.Resolver_asInterface;
@:eager typedef ResolverPointer = go._internal.net.Net_resolverpointer.ResolverPointer;
@:eager typedef OpError_asInterface = go._internal.net.Net_operror_asinterface.OpError_asInterface;
@:eager typedef OpErrorPointer = go._internal.net.Net_operrorpointer.OpErrorPointer;
@:eager typedef ParseError_asInterface = go._internal.net.Net_parseerror_asinterface.ParseError_asInterface;
@:eager typedef ParseErrorPointer = go._internal.net.Net_parseerrorpointer.ParseErrorPointer;
@:eager typedef AddrError_asInterface = go._internal.net.Net_addrerror_asinterface.AddrError_asInterface;
@:eager typedef AddrErrorPointer = go._internal.net.Net_addrerrorpointer.AddrErrorPointer;
@:eager typedef DNSConfigError_asInterface = go._internal.net.Net_dnsconfigerror_asinterface.DNSConfigError_asInterface;
@:eager typedef DNSConfigErrorPointer = go._internal.net.Net_dnsconfigerrorpointer.DNSConfigErrorPointer;
@:eager typedef DNSError_asInterface = go._internal.net.Net_dnserror_asinterface.DNSError_asInterface;
@:eager typedef DNSErrorPointer = go._internal.net.Net_dnserrorpointer.DNSErrorPointer;
@:eager typedef TCPAddr_asInterface = go._internal.net.Net_tcpaddr_asinterface.TCPAddr_asInterface;
@:eager typedef TCPAddrPointer = go._internal.net.Net_tcpaddrpointer.TCPAddrPointer;
@:eager typedef TCPConn_asInterface = go._internal.net.Net_tcpconn_asinterface.TCPConn_asInterface;
@:eager typedef TCPConnPointer = go._internal.net.Net_tcpconnpointer.TCPConnPointer;
@:eager typedef TCPListener_asInterface = go._internal.net.Net_tcplistener_asinterface.TCPListener_asInterface;
@:eager typedef TCPListenerPointer = go._internal.net.Net_tcplistenerpointer.TCPListenerPointer;
@:eager typedef UDPAddr_asInterface = go._internal.net.Net_udpaddr_asinterface.UDPAddr_asInterface;
@:eager typedef UDPAddrPointer = go._internal.net.Net_udpaddrpointer.UDPAddrPointer;
@:eager typedef UDPConn_asInterface = go._internal.net.Net_udpconn_asinterface.UDPConn_asInterface;
@:eager typedef UDPConnPointer = go._internal.net.Net_udpconnpointer.UDPConnPointer;
@:eager typedef UnixAddr_asInterface = go._internal.net.Net_unixaddr_asinterface.UnixAddr_asInterface;
@:eager typedef UnixAddrPointer = go._internal.net.Net_unixaddrpointer.UnixAddrPointer;
@:eager typedef UnixConn_asInterface = go._internal.net.Net_unixconn_asinterface.UnixConn_asInterface;
@:eager typedef UnixConnPointer = go._internal.net.Net_unixconnpointer.UnixConnPointer;
@:eager typedef UnixListener_asInterface = go._internal.net.Net_unixlistener_asinterface.UnixListener_asInterface;
@:eager typedef UnixListenerPointer = go._internal.net.Net_unixlistenerpointer.UnixListenerPointer;
@:eager typedef Flags_asInterface = go._internal.net.Net_flags_asinterface.Flags_asInterface;
@:eager typedef FlagsPointer = go._internal.net.Net_flagspointer.FlagsPointer;
@:eager typedef IP_asInterface = go._internal.net.Net_ip_asinterface.IP_asInterface;
@:eager typedef IPPointer = go._internal.net.Net_ippointer.IPPointer;
@:eager typedef IPMask_asInterface = go._internal.net.Net_ipmask_asinterface.IPMask_asInterface;
@:eager typedef IPMaskPointer = go._internal.net.Net_ipmaskpointer.IPMaskPointer;
@:eager typedef HardwareAddr_asInterface = go._internal.net.Net_hardwareaddr_asinterface.HardwareAddr_asInterface;
@:eager typedef HardwareAddrPointer = go._internal.net.Net_hardwareaddrpointer.HardwareAddrPointer;
@:eager typedef UnknownNetworkError_asInterface = go._internal.net.Net_unknownnetworkerror_asinterface.UnknownNetworkError_asInterface;
@:eager typedef UnknownNetworkErrorPointer = go._internal.net.Net_unknownnetworkerrorpointer.UnknownNetworkErrorPointer;
@:eager typedef InvalidAddrError_asInterface = go._internal.net.Net_invalidaddrerror_asinterface.InvalidAddrError_asInterface;
@:eager typedef InvalidAddrErrorPointer = go._internal.net.Net_invalidaddrerrorpointer.InvalidAddrErrorPointer;
@:eager typedef Buffers_asInterface = go._internal.net.Net_buffers_asinterface.Buffers_asInterface;
@:eager typedef BuffersPointer = go._internal.net.Net_bufferspointer.BuffersPointer;
@:eager typedef HaxeAddr_asInterface = go._internal.net.Net_haxeaddr_asinterface.HaxeAddr_asInterface;
@:eager typedef HaxeAddrPointer = go._internal.net.Net_haxeaddrpointer.HaxeAddrPointer;
@:eager typedef HaxeConn_asInterface = go._internal.net.Net_haxeconn_asinterface.HaxeConn_asInterface;
@:eager typedef HaxeConnPointer = go._internal.net.Net_haxeconnpointer.HaxeConnPointer;
@:eager typedef HaxeListener_asInterface = go._internal.net.Net_haxelistener_asinterface.HaxeListener_asInterface;
@:eager typedef HaxeListenerPointer = go._internal.net.Net_haxelistenerpointer.HaxeListenerPointer;
@:eager typedef DialerPointer_asInterface = go._internal.net.Net_dialerpointer_asinterface.DialerPointer_asInterface;
@:eager typedef DialerPointerPointer = go._internal.net.Net_dialerpointerpointer.DialerPointerPointer;
@:eager typedef ListenConfigPointer_asInterface = go._internal.net.Net_listenconfigpointer_asinterface.ListenConfigPointer_asInterface;
@:eager typedef ListenConfigPointerPointer = go._internal.net.Net_listenconfigpointerpointer.ListenConfigPointerPointer;
@:eager typedef SRVPointer_asInterface = go._internal.net.Net_srvpointer_asinterface.SRVPointer_asInterface;
@:eager typedef SRVPointerPointer = go._internal.net.Net_srvpointerpointer.SRVPointerPointer;
@:eager typedef MXPointer_asInterface = go._internal.net.Net_mxpointer_asinterface.MXPointer_asInterface;
@:eager typedef MXPointerPointer = go._internal.net.Net_mxpointerpointer.MXPointerPointer;
@:eager typedef NSPointer_asInterface = go._internal.net.Net_nspointer_asinterface.NSPointer_asInterface;
@:eager typedef NSPointerPointer = go._internal.net.Net_nspointerpointer.NSPointerPointer;
@:eager typedef InterfacePointer_asInterface = go._internal.net.Net_interfacepointer_asinterface.InterfacePointer_asInterface;
@:eager typedef InterfacePointerPointer = go._internal.net.Net_interfacepointerpointer.InterfacePointerPointer;
@:eager typedef IPNetPointer_asInterface = go._internal.net.Net_ipnetpointer_asinterface.IPNetPointer_asInterface;
@:eager typedef IPNetPointerPointer = go._internal.net.Net_ipnetpointerpointer.IPNetPointerPointer;
@:eager typedef IPAddrPointer_asInterface = go._internal.net.Net_ipaddrpointer_asinterface.IPAddrPointer_asInterface;
@:eager typedef IPAddrPointerPointer = go._internal.net.Net_ipaddrpointerpointer.IPAddrPointerPointer;
@:eager typedef IPConnPointer_asInterface = go._internal.net.Net_ipconnpointer_asinterface.IPConnPointer_asInterface;
@:eager typedef IPConnPointerPointer = go._internal.net.Net_ipconnpointerpointer.IPConnPointerPointer;
@:eager typedef ResolverPointer_asInterface = go._internal.net.Net_resolverpointer_asinterface.ResolverPointer_asInterface;
@:eager typedef ResolverPointerPointer = go._internal.net.Net_resolverpointerpointer.ResolverPointerPointer;
@:eager typedef OpErrorPointer_asInterface = go._internal.net.Net_operrorpointer_asinterface.OpErrorPointer_asInterface;
@:eager typedef OpErrorPointerPointer = go._internal.net.Net_operrorpointerpointer.OpErrorPointerPointer;
@:eager typedef ParseErrorPointer_asInterface = go._internal.net.Net_parseerrorpointer_asinterface.ParseErrorPointer_asInterface;
@:eager typedef ParseErrorPointerPointer = go._internal.net.Net_parseerrorpointerpointer.ParseErrorPointerPointer;
@:eager typedef AddrErrorPointer_asInterface = go._internal.net.Net_addrerrorpointer_asinterface.AddrErrorPointer_asInterface;
@:eager typedef AddrErrorPointerPointer = go._internal.net.Net_addrerrorpointerpointer.AddrErrorPointerPointer;
@:eager typedef DNSConfigErrorPointer_asInterface = go._internal.net.Net_dnsconfigerrorpointer_asinterface.DNSConfigErrorPointer_asInterface;
@:eager typedef DNSConfigErrorPointerPointer = go._internal.net.Net_dnsconfigerrorpointerpointer.DNSConfigErrorPointerPointer;
@:eager typedef DNSErrorPointer_asInterface = go._internal.net.Net_dnserrorpointer_asinterface.DNSErrorPointer_asInterface;
@:eager typedef DNSErrorPointerPointer = go._internal.net.Net_dnserrorpointerpointer.DNSErrorPointerPointer;
@:eager typedef TCPAddrPointer_asInterface = go._internal.net.Net_tcpaddrpointer_asinterface.TCPAddrPointer_asInterface;
@:eager typedef TCPAddrPointerPointer = go._internal.net.Net_tcpaddrpointerpointer.TCPAddrPointerPointer;
@:eager typedef TCPConnPointer_asInterface = go._internal.net.Net_tcpconnpointer_asinterface.TCPConnPointer_asInterface;
@:eager typedef TCPConnPointerPointer = go._internal.net.Net_tcpconnpointerpointer.TCPConnPointerPointer;
@:eager typedef TCPListenerPointer_asInterface = go._internal.net.Net_tcplistenerpointer_asinterface.TCPListenerPointer_asInterface;
@:eager typedef TCPListenerPointerPointer = go._internal.net.Net_tcplistenerpointerpointer.TCPListenerPointerPointer;
@:eager typedef UDPAddrPointer_asInterface = go._internal.net.Net_udpaddrpointer_asinterface.UDPAddrPointer_asInterface;
@:eager typedef UDPAddrPointerPointer = go._internal.net.Net_udpaddrpointerpointer.UDPAddrPointerPointer;
@:eager typedef UDPConnPointer_asInterface = go._internal.net.Net_udpconnpointer_asinterface.UDPConnPointer_asInterface;
@:eager typedef UDPConnPointerPointer = go._internal.net.Net_udpconnpointerpointer.UDPConnPointerPointer;
@:eager typedef UnixAddrPointer_asInterface = go._internal.net.Net_unixaddrpointer_asinterface.UnixAddrPointer_asInterface;
@:eager typedef UnixAddrPointerPointer = go._internal.net.Net_unixaddrpointerpointer.UnixAddrPointerPointer;
@:eager typedef UnixConnPointer_asInterface = go._internal.net.Net_unixconnpointer_asinterface.UnixConnPointer_asInterface;
@:eager typedef UnixConnPointerPointer = go._internal.net.Net_unixconnpointerpointer.UnixConnPointerPointer;
@:eager typedef UnixListenerPointer_asInterface = go._internal.net.Net_unixlistenerpointer_asinterface.UnixListenerPointer_asInterface;
@:eager typedef UnixListenerPointerPointer = go._internal.net.Net_unixlistenerpointerpointer.UnixListenerPointerPointer;
@:eager typedef FlagsPointer_asInterface = go._internal.net.Net_flagspointer_asinterface.FlagsPointer_asInterface;
@:eager typedef FlagsPointerPointer = go._internal.net.Net_flagspointerpointer.FlagsPointerPointer;
@:eager typedef IPPointer_asInterface = go._internal.net.Net_ippointer_asinterface.IPPointer_asInterface;
@:eager typedef IPPointerPointer = go._internal.net.Net_ippointerpointer.IPPointerPointer;
@:eager typedef IPMaskPointer_asInterface = go._internal.net.Net_ipmaskpointer_asinterface.IPMaskPointer_asInterface;
@:eager typedef IPMaskPointerPointer = go._internal.net.Net_ipmaskpointerpointer.IPMaskPointerPointer;
@:eager typedef HardwareAddrPointer_asInterface = go._internal.net.Net_hardwareaddrpointer_asinterface.HardwareAddrPointer_asInterface;
@:eager typedef HardwareAddrPointerPointer = go._internal.net.Net_hardwareaddrpointerpointer.HardwareAddrPointerPointer;
@:eager typedef UnknownNetworkErrorPointer_asInterface = go._internal.net.Net_unknownnetworkerrorpointer_asinterface.UnknownNetworkErrorPointer_asInterface;
@:eager typedef UnknownNetworkErrorPointerPointer = go._internal.net.Net_unknownnetworkerrorpointerpointer.UnknownNetworkErrorPointerPointer;
@:eager typedef InvalidAddrErrorPointer_asInterface = go._internal.net.Net_invalidaddrerrorpointer_asinterface.InvalidAddrErrorPointer_asInterface;
@:eager typedef InvalidAddrErrorPointerPointer = go._internal.net.Net_invalidaddrerrorpointerpointer.InvalidAddrErrorPointerPointer;
@:eager typedef BuffersPointer_asInterface = go._internal.net.Net_bufferspointer_asinterface.BuffersPointer_asInterface;
@:eager typedef BuffersPointerPointer = go._internal.net.Net_bufferspointerpointer.BuffersPointerPointer;
@:eager typedef HaxeAddrPointer_asInterface = go._internal.net.Net_haxeaddrpointer_asinterface.HaxeAddrPointer_asInterface;
@:eager typedef HaxeAddrPointerPointer = go._internal.net.Net_haxeaddrpointerpointer.HaxeAddrPointerPointer;
@:eager typedef HaxeConnPointer_asInterface = go._internal.net.Net_haxeconnpointer_asinterface.HaxeConnPointer_asInterface;
@:eager typedef HaxeConnPointerPointer = go._internal.net.Net_haxeconnpointerpointer.HaxeConnPointerPointer;
@:eager typedef HaxeListenerPointer_asInterface = go._internal.net.Net_haxelistenerpointer_asinterface.HaxeListenerPointer_asInterface;
@:eager typedef HaxeListenerPointerPointer = go._internal.net.Net_haxelistenerpointerpointer.HaxeListenerPointerPointer;
/**
    * 
    * Package net provides a portable interface for network I/O, including
    * TCP/IP, UDP, domain name resolution, and Unix domain sockets.
    * 
    * Although the package provides access to low-level networking
    * primitives, most clients will need only the basic interface provided
    * by the Dial, Listen, and Accept functions and the associated
    * Conn and Listener interfaces. The crypto/tls package uses
    * the same interfaces and similar Dial and Listen functions.
    * 
    * The Dial function connects to a server:
    * 
    * 	conn, err := net.Dial("tcp", "golang.org:80")
    * 	if err != nil {
    * 		// handle error
    * 	}
    * 	fmt.Fprintf(conn, "GET / HTTP/1.0\r\n\r\n")
    * 	status, err := bufio.NewReader(conn).ReadString('\n')
    * 	// ...
    * 
    * The Listen function creates servers:
    * 
    * 	ln, err := net.Listen("tcp", ":8080")
    * 	if err != nil {
    * 		// handle error
    * 	}
    * 	for {
    * 		conn, err := ln.Accept()
    * 		if err != nil {
    * 			// handle error
    * 		}
    * 		go handleConnection(conn)
    * 	}
    * 
    * # Name Resolution
    * 
    * The method for resolving domain names, whether indirectly with functions like Dial
    * or directly with functions like LookupHost and LookupAddr, varies by operating system.
    * 
    * On Unix systems, the resolver has two options for resolving names.
    * It can use a pure Go resolver that sends DNS requests directly to the servers
    * listed in /etc/resolv.conf, or it can use a cgo-based resolver that calls C
    * library routines such as getaddrinfo and getnameinfo.
    * 
    * By default the pure Go resolver is used, because a blocked DNS request consumes
    * only a goroutine, while a blocked C call consumes an operating system thread.
    * When cgo is available, the cgo-based resolver is used instead under a variety of
    * conditions: on systems that do not let programs make direct DNS requests (OS X),
    * when the LOCALDOMAIN environment variable is present (even if empty),
    * when the RES_OPTIONS or HOSTALIASES environment variable is non-empty,
    * when the ASR_CONFIG environment variable is non-empty (OpenBSD only),
    * when /etc/resolv.conf or /etc/nsswitch.conf specify the use of features that the
    * Go resolver does not implement, and when the name being looked up ends in .local
    * or is an mDNS name.
    * 
    * The resolver decision can be overridden by setting the netdns value of the
    * GODEBUG environment variable (see package runtime) to go or cgo, as in:
    * 
    * 	export GODEBUG=netdns=go    # force pure Go resolver
    * 	export GODEBUG=netdns=cgo   # force native resolver (cgo, win32)
    * 
    * The decision can also be forced while building the Go source tree
    * by setting the netgo or netcgo build tag.
    * 
    * A numeric netdns setting, as in GODEBUG=netdns=1, causes the resolver
    * to print debugging information about its decisions.
    * To force a particular resolver while also printing debugging information,
    * join the two settings by a plus sign, as in GODEBUG=netdns=go+1.
    * 
    * On macOS, if Go code that uses the net package is built with
    * -buildmode=c-archive, linking the resulting archive into a C program
    * requires passing -lresolv when linking the C code.
    * 
    * On Plan 9, the resolver always accesses /net/cs and /net/dns.
    * 
    * On Windows, in Go 1.18.x and earlier, the resolver always used C
    * library functions, such as GetAddrInfo and DnsQuery.
    * 
**/
class Net {
    /**
        * Dial connects to the address on the named network.
        * 
        * Known networks are "tcp", "tcp4" (IPv4-only), "tcp6" (IPv6-only),
        * "udp", "udp4" (IPv4-only), "udp6" (IPv6-only), "ip", "ip4"
        * (IPv4-only), "ip6" (IPv6-only), "unix", "unixgram" and
        * "unixpacket".
        * 
        * For TCP and UDP networks, the address has the form "host:port".
        * The host must be a literal IP address, or a host name that can be
        * resolved to IP addresses.
        * The port must be a literal port number or a service name.
        * If the host is a literal IPv6 address it must be enclosed in square
        * brackets, as in "[2001:db8::1]:80" or "[fe80::1%zone]:80".
        * The zone specifies the scope of the literal IPv6 address as defined
        * in RFC 4007.
        * The functions JoinHostPort and SplitHostPort manipulate a pair of
        * host and port in this form.
        * When using TCP, and the host resolves to multiple IP addresses,
        * Dial will try each IP address in order until one succeeds.
        * 
        * Examples:
        * 
        * 	Dial("tcp", "golang.org:http")
        * 	Dial("tcp", "192.0.2.1:http")
        * 	Dial("tcp", "198.51.100.1:80")
        * 	Dial("udp", "[2001:db8::1]:domain")
        * 	Dial("udp", "[fe80::1%lo0]:53")
        * 	Dial("tcp", ":80")
        * 
        * For IP networks, the network must be "ip", "ip4" or "ip6" followed
        * by a colon and a literal protocol number or a protocol name, and
        * the address has the form "host". The host must be a literal IP
        * address or a literal IPv6 address with zone.
        * It depends on each operating system how the operating system
        * behaves with a non-well known protocol number such as "0" or "255".
        * 
        * Examples:
        * 
        * 	Dial("ip4:1", "192.0.2.1")
        * 	Dial("ip6:ipv6-icmp", "2001:db8::1")
        * 	Dial("ip6:58", "fe80::1%lo0")
        * 
        * For TCP, UDP and IP networks, if the host is empty or a literal
        * unspecified IP address, as in ":80", "0.0.0.0:80" or "[::]:80" for
        * TCP and UDP, "", "0.0.0.0" or "::" for IP, the local system is
        * assumed.
        * 
        * For Unix networks, the address must be a file system path.
        * @see https://pkg.go.dev/net/#Dial
    **/
    static public inline function dial(_network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return go._internal.net.Net_dial.dial(_network, _address);
    /**
        * DialTimeout acts like Dial but takes a timeout.
        * 
        * The timeout includes name resolution, if required.
        * When using TCP, and the host in the address parameter resolves to
        * multiple IP addresses, the timeout is spread over each consecutive
        * dial, such that each is given an appropriate fraction of the time
        * to connect.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * @see https://pkg.go.dev/net/#DialTimeout
    **/
    static public inline function dialTimeout(_network:go.GoString, _address:go.GoString, _timeout:go._internal.time.Time_duration.Duration):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return go._internal.net.Net_dialtimeout.dialTimeout(_network, _address, _timeout);
    /**
        * Listen announces on the local network address.
        * 
        * The network must be "tcp", "tcp4", "tcp6", "unix" or "unixpacket".
        * 
        * For TCP networks, if the host in the address parameter is empty or
        * a literal unspecified IP address, Listen listens on all available
        * unicast and anycast IP addresses of the local system.
        * To only use IPv4, use network "tcp4".
        * The address can use a host name, but this is not recommended,
        * because it will create a listener for at most one of the host's IP
        * addresses.
        * If the port in the address parameter is empty or "0", as in
        * "127.0.0.1:" or "[::1]:0", a port number is automatically chosen.
        * The Addr method of Listener can be used to discover the chosen
        * port.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * 
        * Listen uses context.Background internally; to specify the context, use
        * ListenConfig.Listen.
        * @see https://pkg.go.dev/net/#Listen
    **/
    static public inline function listen(_network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } return go._internal.net.Net_listen.listen(_network, _address);
    /**
        * ListenPacket announces on the local network address.
        * 
        * The network must be "udp", "udp4", "udp6", "unixgram", or an IP
        * transport. The IP transports are "ip", "ip4", or "ip6" followed by
        * a colon and a literal protocol number or a protocol name, as in
        * "ip:1" or "ip:icmp".
        * 
        * For UDP and IP networks, if the host in the address parameter is
        * empty or a literal unspecified IP address, ListenPacket listens on
        * all available IP addresses of the local system except multicast IP
        * addresses.
        * To only use IPv4, use network "udp4" or "ip4:proto".
        * The address can use a host name, but this is not recommended,
        * because it will create a listener for at most one of the host's IP
        * addresses.
        * If the port in the address parameter is empty or "0", as in
        * "127.0.0.1:" or "[::1]:0", a port number is automatically chosen.
        * The LocalAddr method of PacketConn can be used to discover the
        * chosen port.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * 
        * ListenPacket uses context.Background internally; to specify the context, use
        * ListenConfig.ListenPacket.
        * @see https://pkg.go.dev/net/#ListenPacket
    **/
    static public inline function listenPacket(_network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } return go._internal.net.Net_listenpacket.listenPacket(_network, _address);
    /**
        * FileConn returns a copy of the network connection corresponding to
        * the open file f.
        * It is the caller's responsibility to close f when finished.
        * Closing c does not affect f, and closing f does not affect c.
        * @see https://pkg.go.dev/net/#FileConn
    **/
    static public inline function fileConn(_f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return go._internal.net.Net_fileconn.fileConn(_f);
    /**
        * FileListener returns a copy of the network listener corresponding
        * to the open file f.
        * It is the caller's responsibility to close ln when finished.
        * Closing ln does not affect f, and closing f does not affect ln.
        * @see https://pkg.go.dev/net/#FileListener
    **/
    static public inline function fileListener(_f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } return go._internal.net.Net_filelistener.fileListener(_f);
    /**
        * FilePacketConn returns a copy of the packet network connection
        * corresponding to the open file f.
        * It is the caller's responsibility to close f when finished.
        * Closing c does not affect f, and closing f does not affect c.
        * @see https://pkg.go.dev/net/#FilePacketConn
    **/
    static public inline function filePacketConn(_f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } return go._internal.net.Net_filepacketconn.filePacketConn(_f);
    /**
        * Interfaces returns a list of the system's network interfaces.
        * @see https://pkg.go.dev/net/#Interfaces
    **/
    static public inline function interfaces():{ var _0 : go.Slice<go._internal.net.Net_interface.Interface>; var _1 : go.Error; } return go._internal.net.Net_interfaces.interfaces();
    /**
        * InterfaceAddrs returns a list of the system's unicast interface
        * addresses.
        * 
        * The returned list does not identify the associated interface; use
        * Interfaces and Interface.Addrs for more detail.
        * @see https://pkg.go.dev/net/#InterfaceAddrs
    **/
    static public inline function interfaceAddrs():{ var _0 : go.Slice<go._internal.net.Net_addr.Addr>; var _1 : go.Error; } return go._internal.net.Net_interfaceaddrs.interfaceAddrs();
    /**
        * InterfaceByIndex returns the interface specified by index.
        * 
        * On Solaris, it returns one of the logical network interfaces
        * sharing the logical data link; for more precision use
        * InterfaceByName.
        * @see https://pkg.go.dev/net/#InterfaceByIndex
    **/
    static public inline function interfaceByIndex(_index:go.GoInt):{ var _0 : go.Ref<go._internal.net.Net_interface.Interface>; var _1 : go.Error; } return go._internal.net.Net_interfacebyindex.interfaceByIndex(_index);
    /**
        * InterfaceByName returns the interface specified by name.
        * @see https://pkg.go.dev/net/#InterfaceByName
    **/
    static public inline function interfaceByName(_name:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_interface.Interface>; var _1 : go.Error; } return go._internal.net.Net_interfacebyname.interfaceByName(_name);
    /**
        * IPv4 returns the IP address (in 16-byte form) of the
        * IPv4 address a.b.c.d.
        * @see https://pkg.go.dev/net/#IPv4
    **/
    static public inline function iPv4(_a:go.GoUInt8, _b:go.GoUInt8, _c:go.GoUInt8, _d:go.GoUInt8):go._internal.net.Net_ip.IP return go._internal.net.Net_ipv4.iPv4(_a, _b, _c, _d);
    /**
        * IPv4Mask returns the IP mask (in 4-byte form) of the
        * IPv4 mask a.b.c.d.
        * @see https://pkg.go.dev/net/#IPv4Mask
    **/
    static public inline function iPv4Mask(_a:go.GoUInt8, _b:go.GoUInt8, _c:go.GoUInt8, _d:go.GoUInt8):go._internal.net.Net_ipmask.IPMask return go._internal.net.Net_ipv4mask.iPv4Mask(_a, _b, _c, _d);
    /**
        * CIDRMask returns an IPMask consisting of 'ones' 1 bits
        * followed by 0s up to a total length of 'bits' bits.
        * For a mask of this form, CIDRMask is the inverse of IPMask.Size.
        * @see https://pkg.go.dev/net/#CIDRMask
    **/
    static public inline function cIDRMask(_ones:go.GoInt, _bits:go.GoInt):go._internal.net.Net_ipmask.IPMask return go._internal.net.Net_cidrmask.cIDRMask(_ones, _bits);
    /**
        * ParseIP parses s as an IP address, returning the result.
        * The string s can be in IPv4 dotted decimal ("192.0.2.1"), IPv6
        * ("2001:db8::68"), or IPv4-mapped IPv6 ("::ffff:192.0.2.1") form.
        * If s is not a valid textual representation of an IP address,
        * ParseIP returns nil.
        * @see https://pkg.go.dev/net/#ParseIP
    **/
    static public inline function parseIP(_s:go.GoString):go._internal.net.Net_ip.IP return go._internal.net.Net_parseip.parseIP(_s);
    /**
        * ParseCIDR parses s as a CIDR notation IP address and prefix length,
        * like "192.0.2.0/24" or "2001:db8::/32", as defined in
        * RFC 4632 and RFC 4291.
        * 
        * It returns the IP address and the network implied by the IP and
        * prefix length.
        * For example, ParseCIDR("192.0.2.1/24") returns the IP address
        * 192.0.2.1 and the network 192.0.2.0/24.
        * @see https://pkg.go.dev/net/#ParseCIDR
    **/
    static public inline function parseCIDR(_s:go.GoString):{ var _0 : go._internal.net.Net_ip.IP; var _1 : go.Ref<go._internal.net.Net_ipnet.IPNet>; var _2 : go.Error; } return go._internal.net.Net_parsecidr.parseCIDR(_s);
    /**
        * ResolveIPAddr returns an address of IP end point.
        * 
        * The network must be an IP network name.
        * 
        * If the host in the address parameter is not a literal IP address,
        * ResolveIPAddr resolves the address to an address of IP end point.
        * Otherwise, it parses the address as a literal IP address.
        * The address parameter can use a host name, but this is not
        * recommended, because it will return at most one of the host name's
        * IP addresses.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * @see https://pkg.go.dev/net/#ResolveIPAddr
    **/
    static public inline function resolveIPAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } return go._internal.net.Net_resolveipaddr.resolveIPAddr(_network, _address);
    /**
        * DialIP acts like Dial for IP networks.
        * 
        * The network must be an IP network name; see func Dial for details.
        * 
        * If laddr is nil, a local address is automatically chosen.
        * If the IP field of raddr is nil or an unspecified IP address, the
        * local system is assumed.
        * @see https://pkg.go.dev/net/#DialIP
    **/
    static public inline function dialIP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>, _raddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.Ref<go._internal.net.Net_ipconn.IPConn>; var _1 : go.Error; } return go._internal.net.Net_dialip.dialIP(_network, _laddr, _raddr);
    /**
        * ListenIP acts like ListenPacket for IP networks.
        * 
        * The network must be an IP network name; see func Dial for details.
        * 
        * If the IP field of laddr is nil or an unspecified IP address,
        * ListenIP listens on all available IP addresses of the local system
        * except multicast IP addresses.
        * @see https://pkg.go.dev/net/#ListenIP
    **/
    static public inline function listenIP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.Ref<go._internal.net.Net_ipconn.IPConn>; var _1 : go.Error; } return go._internal.net.Net_listenip.listenIP(_network, _laddr);
    /**
        * SplitHostPort splits a network address of the form "host:port",
        * "host%zone:port", "[host]:port" or "[host%zone]:port" into host or
        * host%zone and port.
        * 
        * A literal IPv6 address in hostport must be enclosed in square
        * brackets, as in "[::1]:80", "[::1%lo0]:80".
        * 
        * See func Dial for a description of the hostport parameter, and host
        * and port results.
        * @see https://pkg.go.dev/net/#SplitHostPort
    **/
    static public inline function splitHostPort(_hostport:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } return go._internal.net.Net_splithostport.splitHostPort(_hostport);
    /**
        * JoinHostPort combines host and port into a network address of the
        * form "host:port". If host contains a colon, as found in literal
        * IPv6 addresses, then JoinHostPort returns "[host]:port".
        * 
        * See func Dial for a description of the host and port parameters.
        * @see https://pkg.go.dev/net/#JoinHostPort
    **/
    static public inline function joinHostPort(_host:go.GoString, _port:go.GoString):go.GoString return go._internal.net.Net_joinhostport.joinHostPort(_host, _port);
    /**
        * LookupHost looks up the given host using the local resolver.
        * It returns a slice of that host's addresses.
        * 
        * LookupHost uses context.Background internally; to specify the context, use
        * Resolver.LookupHost.
        * @see https://pkg.go.dev/net/#LookupHost
    **/
    static public inline function lookupHost(_host:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return go._internal.net.Net_lookuphost.lookupHost(_host);
    /**
        * LookupIP looks up host using the local resolver.
        * It returns a slice of that host's IPv4 and IPv6 addresses.
        * @see https://pkg.go.dev/net/#LookupIP
    **/
    static public inline function lookupIP(_host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ip.IP>; var _1 : go.Error; } return go._internal.net.Net_lookupip.lookupIP(_host);
    /**
        * LookupPort looks up the port for the given network and service.
        * 
        * LookupPort uses context.Background internally; to specify the context, use
        * Resolver.LookupPort.
        * @see https://pkg.go.dev/net/#LookupPort
    **/
    static public inline function lookupPort(_network:go.GoString, _service:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.net.Net_lookupport.lookupPort(_network, _service);
    /**
        * LookupCNAME returns the canonical name for the given host.
        * Callers that do not care about the canonical name can call
        * LookupHost or LookupIP directly; both take care of resolving
        * the canonical name as part of the lookup.
        * 
        * A canonical name is the final name after following zero
        * or more CNAME records.
        * LookupCNAME does not return an error if host does not
        * contain DNS "CNAME" records, as long as host resolves to
        * address records.
        * 
        * The returned canonical name is validated to be a properly
        * formatted presentation-format domain name.
        * 
        * LookupCNAME uses context.Background internally; to specify the context, use
        * Resolver.LookupCNAME.
        * @see https://pkg.go.dev/net/#LookupCNAME
    **/
    static public inline function lookupCNAME(_host:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.net.Net_lookupcname.lookupCNAME(_host);
    /**
        * LookupSRV tries to resolve an SRV query of the given service,
        * protocol, and domain name. The proto is "tcp" or "udp".
        * The returned records are sorted by priority and randomized
        * by weight within a priority.
        * 
        * LookupSRV constructs the DNS name to look up following RFC 2782.
        * That is, it looks up _service._proto.name. To accommodate services
        * publishing SRV records under non-standard names, if both service
        * and proto are empty strings, LookupSRV looks up name directly.
        * 
        * The returned service names are validated to be properly
        * formatted presentation-format domain names. If the response contains
        * invalid names, those records are filtered out and an error
        * will be returned alongside the remaining results, if any.
        * @see https://pkg.go.dev/net/#LookupSRV
    **/
    static public inline function lookupSRV(_service:go.GoString, _proto:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } return go._internal.net.Net_lookupsrv.lookupSRV(_service, _proto, _name);
    /**
        * LookupMX returns the DNS MX records for the given domain name sorted by preference.
        * 
        * The returned mail server names are validated to be properly
        * formatted presentation-format domain names. If the response contains
        * invalid names, those records are filtered out and an error
        * will be returned alongside the remaining results, if any.
        * 
        * LookupMX uses context.Background internally; to specify the context, use
        * Resolver.LookupMX.
        * @see https://pkg.go.dev/net/#LookupMX
    **/
    static public inline function lookupMX(_name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>; var _1 : go.Error; } return go._internal.net.Net_lookupmx.lookupMX(_name);
    /**
        * LookupNS returns the DNS NS records for the given domain name.
        * 
        * The returned name server names are validated to be properly
        * formatted presentation-format domain names. If the response contains
        * invalid names, those records are filtered out and an error
        * will be returned alongside the remaining results, if any.
        * 
        * LookupNS uses context.Background internally; to specify the context, use
        * Resolver.LookupNS.
        * @see https://pkg.go.dev/net/#LookupNS
    **/
    static public inline function lookupNS(_name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>; var _1 : go.Error; } return go._internal.net.Net_lookupns.lookupNS(_name);
    /**
        * LookupTXT returns the DNS TXT records for the given domain name.
        * 
        * LookupTXT uses context.Background internally; to specify the context, use
        * Resolver.LookupTXT.
        * @see https://pkg.go.dev/net/#LookupTXT
    **/
    static public inline function lookupTXT(_name:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return go._internal.net.Net_lookuptxt.lookupTXT(_name);
    /**
        * LookupAddr performs a reverse lookup for the given address, returning a list
        * of names mapping to that address.
        * 
        * The returned names are validated to be properly formatted presentation-format
        * domain names. If the response contains invalid names, those records are filtered
        * out and an error will be returned alongside the remaining results, if any.
        * 
        * When using the host C library resolver, at most one result will be
        * returned. To bypass the host resolver, use a custom Resolver.
        * 
        * LookupAddr uses context.Background internally; to specify the context, use
        * Resolver.LookupAddr.
        * @see https://pkg.go.dev/net/#LookupAddr
    **/
    static public inline function lookupAddr(_addr:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return go._internal.net.Net_lookupaddr.lookupAddr(_addr);
    /**
        * ParseMAC parses s as an IEEE 802 MAC-48, EUI-48, EUI-64, or a 20-octet
        * IP over InfiniBand link-layer address using one of the following formats:
        * 
        * 	00:00:5e:00:53:01
        * 	02:00:5e:10:00:00:00:01
        * 	00:00:00:00:fe:80:00:00:00:00:00:00:02:00:5e:10:00:00:00:01
        * 	00-00-5e-00-53-01
        * 	02-00-5e-10-00-00-00-01
        * 	00-00-00-00-fe-80-00-00-00-00-00-00-02-00-5e-10-00-00-00-01
        * 	0000.5e00.5301
        * 	0200.5e10.0000.0001
        * 	0000.0000.fe80.0000.0000.0000.0200.5e10.0000.0001
        * @see https://pkg.go.dev/net/#ParseMAC
    **/
    static public inline function parseMAC(_s:go.GoString):{ var _0 : go._internal.net.Net_hardwareaddr.HardwareAddr; var _1 : go.Error; } return go._internal.net.Net_parsemac.parseMAC(_s);
    /**
        * Pipe creates a synchronous, in-memory, full duplex
        * network connection; both ends implement the Conn interface.
        * Reads on one end are matched with writes on the other,
        * copying data directly between the two; there is no internal
        * buffering.
        * @see https://pkg.go.dev/net/#Pipe
    **/
    static public inline function pipe():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go._internal.net.Net_conn.Conn; } return go._internal.net.Net_pipe.pipe();
    /**
        * ResolveTCPAddr returns an address of TCP end point.
        * 
        * The network must be a TCP network name.
        * 
        * If the host in the address parameter is not a literal IP address or
        * the port is not a literal port number, ResolveTCPAddr resolves the
        * address to an address of TCP end point.
        * Otherwise, it parses the address as a pair of literal IP address
        * and port number.
        * The address parameter can use a host name, but this is not
        * recommended, because it will return at most one of the host name's
        * IP addresses.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * @see https://pkg.go.dev/net/#ResolveTCPAddr
    **/
    static public inline function resolveTCPAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>; var _1 : go.Error; } return go._internal.net.Net_resolvetcpaddr.resolveTCPAddr(_network, _address);
    /**
        * TCPAddrFromAddrPort returns addr as a TCPAddr. If addr.IsValid() is false,
        * then the returned TCPAddr will contain a nil IP field, indicating an
        * address family-agnostic unspecified address.
        * @see https://pkg.go.dev/net/#TCPAddrFromAddrPort
    **/
    static public inline function tCPAddrFromAddrPort(_addr:go._internal.net.netip.Netip_addrport.AddrPort):go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> return go._internal.net.Net_tcpaddrfromaddrport.tCPAddrFromAddrPort(_addr);
    /**
        * DialTCP acts like Dial for TCP networks.
        * 
        * The network must be a TCP network name; see func Dial for details.
        * 
        * If laddr is nil, a local address is automatically chosen.
        * If the IP field of raddr is nil or an unspecified IP address, the
        * local system is assumed.
        * @see https://pkg.go.dev/net/#DialTCP
    **/
    static public inline function dialTCP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _raddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } return go._internal.net.Net_dialtcp.dialTCP(_network, _laddr, _raddr);
    /**
        * ListenTCP acts like Listen for TCP networks.
        * 
        * The network must be a TCP network name; see func Dial for details.
        * 
        * If the IP field of laddr is nil or an unspecified IP address,
        * ListenTCP listens on all available unicast and anycast IP addresses
        * of the local system.
        * If the Port field of laddr is 0, a port number is automatically
        * chosen.
        * @see https://pkg.go.dev/net/#ListenTCP
    **/
    static public inline function listenTCP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } return go._internal.net.Net_listentcp.listenTCP(_network, _laddr);
    /**
        * ResolveUDPAddr returns an address of UDP end point.
        * 
        * The network must be a UDP network name.
        * 
        * If the host in the address parameter is not a literal IP address or
        * the port is not a literal port number, ResolveUDPAddr resolves the
        * address to an address of UDP end point.
        * Otherwise, it parses the address as a pair of literal IP address
        * and port number.
        * The address parameter can use a host name, but this is not
        * recommended, because it will return at most one of the host name's
        * IP addresses.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * @see https://pkg.go.dev/net/#ResolveUDPAddr
    **/
    static public inline function resolveUDPAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>; var _1 : go.Error; } return go._internal.net.Net_resolveudpaddr.resolveUDPAddr(_network, _address);
    /**
        * UDPAddrFromAddrPort returns addr as a UDPAddr. If addr.IsValid() is false,
        * then the returned UDPAddr will contain a nil IP field, indicating an
        * address family-agnostic unspecified address.
        * @see https://pkg.go.dev/net/#UDPAddrFromAddrPort
    **/
    static public inline function uDPAddrFromAddrPort(_addr:go._internal.net.netip.Netip_addrport.AddrPort):go.Ref<go._internal.net.Net_udpaddr.UDPAddr> return go._internal.net.Net_udpaddrfromaddrport.uDPAddrFromAddrPort(_addr);
    /**
        * DialUDP acts like Dial for UDP networks.
        * 
        * The network must be a UDP network name; see func Dial for details.
        * 
        * If laddr is nil, a local address is automatically chosen.
        * If the IP field of raddr is nil or an unspecified IP address, the
        * local system is assumed.
        * @see https://pkg.go.dev/net/#DialUDP
    **/
    static public inline function dialUDP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>, _raddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } return go._internal.net.Net_dialudp.dialUDP(_network, _laddr, _raddr);
    /**
        * ListenUDP acts like ListenPacket for UDP networks.
        * 
        * The network must be a UDP network name; see func Dial for details.
        * 
        * If the IP field of laddr is nil or an unspecified IP address,
        * ListenUDP listens on all available IP addresses of the local system
        * except multicast IP addresses.
        * If the Port field of laddr is 0, a port number is automatically
        * chosen.
        * @see https://pkg.go.dev/net/#ListenUDP
    **/
    static public inline function listenUDP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } return go._internal.net.Net_listenudp.listenUDP(_network, _laddr);
    /**
        * ListenMulticastUDP acts like ListenPacket for UDP networks but
        * takes a group address on a specific network interface.
        * 
        * The network must be a UDP network name; see func Dial for details.
        * 
        * ListenMulticastUDP listens on all available IP addresses of the
        * local system including the group, multicast IP address.
        * If ifi is nil, ListenMulticastUDP uses the system-assigned
        * multicast interface, although this is not recommended because the
        * assignment depends on platforms and sometimes it might require
        * routing configuration.
        * If the Port field of gaddr is 0, a port number is automatically
        * chosen.
        * 
        * ListenMulticastUDP is just for convenience of simple, small
        * applications. There are golang.org/x/net/ipv4 and
        * golang.org/x/net/ipv6 packages for general purpose uses.
        * 
        * Note that ListenMulticastUDP will set the IP_MULTICAST_LOOP socket option
        * to 0 under IPPROTO_IP, to disable loopback of multicast packets.
        * @see https://pkg.go.dev/net/#ListenMulticastUDP
    **/
    static public inline function listenMulticastUDP(_network:go.GoString, _ifi:go.Ref<go._internal.net.Net_interface.Interface>, _gaddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } return go._internal.net.Net_listenmulticastudp.listenMulticastUDP(_network, _ifi, _gaddr);
    /**
        * ResolveUnixAddr returns an address of Unix domain socket end point.
        * 
        * The network must be a Unix network name.
        * 
        * See func Dial for a description of the network and address
        * parameters.
        * @see https://pkg.go.dev/net/#ResolveUnixAddr
    **/
    static public inline function resolveUnixAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _1 : go.Error; } return go._internal.net.Net_resolveunixaddr.resolveUnixAddr(_network, _address);
    /**
        * DialUnix acts like Dial for Unix networks.
        * 
        * The network must be a Unix network name; see func Dial for details.
        * 
        * If laddr is non-nil, it is used as the local address for the
        * connection.
        * @see https://pkg.go.dev/net/#DialUnix
    **/
    static public inline function dialUnix(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>, _raddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } return go._internal.net.Net_dialunix.dialUnix(_network, _laddr, _raddr);
    /**
        * ListenUnix acts like Listen for Unix networks.
        * 
        * The network must be "unix" or "unixpacket".
        * @see https://pkg.go.dev/net/#ListenUnix
    **/
    static public inline function listenUnix(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixlistener.UnixListener>; var _1 : go.Error; } return go._internal.net.Net_listenunix.listenUnix(_network, _laddr);
    /**
        * ListenUnixgram acts like ListenPacket for Unix networks.
        * 
        * The network must be "unixgram".
        * @see https://pkg.go.dev/net/#ListenUnixgram
    **/
    static public inline function listenUnixgram(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } return go._internal.net.Net_listenunixgram.listenUnixgram(_network, _laddr);
}
