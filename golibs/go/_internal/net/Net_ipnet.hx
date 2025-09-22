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
@:structInit @:using(go._internal.net.Net_ipnet_static_extension.IPNet_static_extension) @:using(go._internal.net.Net_ipnet_static_extension.IPNet_static_extension) class IPNet {
    public var iP : go._internal.net.Net_ip.IP = (new go._internal.net.Net_ip.IP(0, 0) : go._internal.net.Net_ip.IP);
    public var mask : go._internal.net.Net_ipmask.IPMask = (new go._internal.net.Net_ipmask.IPMask(0, 0) : go._internal.net.Net_ipmask.IPMask);
    public function new(?iP:go._internal.net.Net_ip.IP, ?mask:go._internal.net.Net_ipmask.IPMask) {
        if (iP != null) this.iP = iP;
        if (mask != null) this.mask = mask;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "iP", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP }, optional : false }, { name : "mask", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipmaskdotipmask.__type__godot_internaldotnetdotNet_ipmaskdotIPMask }, optional : false }])));
    public function __copy__() {
        return new IPNet(iP, mask);
    }
}
