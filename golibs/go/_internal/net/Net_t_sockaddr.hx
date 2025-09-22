package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:interface typedef T_sockaddr = go.StructType & {
    /**
        * family returns the platform-dependent address family
        * identifier.
        
        
    **/
    @:interfacetypeffun
    public dynamic function _family():go.GoInt;
    /**
        * isWildcard reports whether the address is a wildcard
        * address.
        
        
    **/
    @:interfacetypeffun
    public dynamic function _isWildcard():Bool;
    /**
        * sockaddr returns the address converted into a syscall
        * sockaddr type that implements syscall.Sockaddr
        * interface. It returns a nil interface when the address is
        * nil.
        
        
    **/
    @:interfacetypeffun
    public dynamic function _sockaddr(_family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; };
    /**
        * toLocal maps the zero address to a local system address (127.0.0.1 or ::1)
        
        
    **/
    @:interfacetypeffun
    public dynamic function _toLocal(_net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr;
    public dynamic function network():go.GoString;
    public dynamic function string():go.GoString;
};
