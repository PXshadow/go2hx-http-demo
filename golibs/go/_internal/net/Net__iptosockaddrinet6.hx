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
function _ipToSockaddrInet6(_ip:go._internal.net.Net_ip.IP, _port:go.GoInt, _zone:go.GoString):{ var _0 : go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L169"
        if (((_ip.length == (0 : go.GoInt)) || _ip.equal(go._internal.net.Net_ipv4zero.iPv4zero) : Bool)) {
            _ip = go._internal.net.Net_ipv6zero.iPv6zero;
        };
        var _ip6 = (_ip.to16() : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L175"
        if (_ip6 == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L176"
            return { _0 : (new go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6() : go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("non-IPv6 address" : go.GoString), addr : (_ip.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
        };
        var _sa = ({ port : _port, zoneId : (go._internal.net.Net__zonecache._zoneCache._index(_zone?.__copy__()) : go.GoUInt32) } : go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L179"
        (_sa.addr.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_ip6);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L180"
        return { _0 : _sa?.__copy__(), _1 : (null : go.Error) };
    }
