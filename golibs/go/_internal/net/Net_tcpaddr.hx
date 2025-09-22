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
@:structInit @:using(go._internal.net.Net_tcpaddr_static_extension.TCPAddr_static_extension) @:using(go._internal.net.Net_tcpaddr_static_extension.TCPAddr_static_extension) class TCPAddr {
    public var iP : go._internal.net.Net_ip.IP = (new go._internal.net.Net_ip.IP(0, 0) : go._internal.net.Net_ip.IP);
    public var port : go.GoInt = 0;
    public var zone : go.GoString = "";
    public function new(?iP:go._internal.net.Net_ip.IP, ?port:go.GoInt, ?zone:go.GoString) {
        if (iP != null) this.iP = iP;
        if (port != null) this.port = port;
        if (zone != null) this.zone = zone;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "iP", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP }, optional : false }, { name : "port", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "zone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new TCPAddr(iP, port, zone);
    }
}
