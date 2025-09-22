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
function _fakeTCPAddr(_addr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> {
        var _ip:go._internal.net.Net_ip.IP = (new go._internal.net.Net_ip.IP(0, 0) : go._internal.net.Net_ip.IP);
        var _port:go.GoInt = (0 : go.GoInt);
        var _zone:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L72"
        if (({
            final value = _addr;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            {
                final __tmp__0 = (@:checkr _addr ?? throw "null pointer dereference").iP;
                final __tmp__1 = (@:checkr _addr ?? throw "null pointer dereference").port;
                final __tmp__2 = (@:checkr _addr ?? throw "null pointer dereference").zone?.__copy__();
                _ip = @:binopAssign __tmp__0;
                _port = @:binopAssign __tmp__1;
                _zone = @:binopAssign __tmp__2;
            };
        };
        {
            var __tmp__ = go._internal.net.Net__fakeipandport._fakeIPAndPort(_ip, _port);
            _ip = @:tmpset0 __tmp__._0;
            _port = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L76"
        return (go.Go.setRef(({ iP : _ip, port : _port, zone : _zone?.__copy__() } : go._internal.net.Net_tcpaddr.TCPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>);
    }
