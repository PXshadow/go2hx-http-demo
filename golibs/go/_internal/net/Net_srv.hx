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
@:structInit @:using(go._internal.net.Net_srv_static_extension.SRV_static_extension) @:using(go._internal.net.Net_srv_static_extension.SRV_static_extension) class SRV {
    public var target : go.GoString = "";
    public var port : go.GoUInt16 = 0;
    public var priority : go.GoUInt16 = 0;
    public var weight : go.GoUInt16 = 0;
    public function new(?target:go.GoString, ?port:go.GoUInt16, ?priority:go.GoUInt16, ?weight:go.GoUInt16) {
        if (target != null) this.target = target;
        if (port != null) this.port = port;
        if (priority != null) this.priority = priority;
        if (weight != null) this.weight = weight;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "target", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "port", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "priority", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "weight", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }])));
    public function __copy__() {
        return new SRV(target, port, priority, weight);
    }
}
