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
function listen(_network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } {
        #if sys {
            final network:String = _network;
            var address:String = _address;
            final colonIndex = address.lastIndexOf(":");
            if (colonIndex == -1) throw "invalid address formatting: " + address;
            final portString = address.substr(colonIndex + 1);
            address = address.substr(0, colonIndex);
            if (address == "") address = "0.0.0.0";
            final host = new sys.net.Host(address);
            final port = Std.parseInt(portString);
            final addr = new go._internal.net.Net_haxeaddr.HaxeAddr(network, host.toString(), port);
            switch network {
                case "tcp", "tcp4", "tcp6":
                    final l = new sys.net.Socket();
l.bind(host, port);
l.listen(0);
if (port == 0) @:privateAccess addr._port = l.host().port;
return { _0 : new go._internal.net.Net_haxelistener.HaxeListener(addr, l), _1 : null };
                case "udp", "udp4", "udp6":
                    throw "unimplemented network: " + network;
                case "ip", "ip4", "ip6":
                    throw "unimplemented network: " + network;
                case "unix", "unixgram", "unixpacket":
                    throw "unimplemented network: " + network;
                default:
                    throw "unimplemented network: " + network;
            };
        } #else throw "net.Listen only implemented on sys targets" #end;
    }
