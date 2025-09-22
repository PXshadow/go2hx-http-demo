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
@:structInit @:using(go._internal.net.Net_operror_static_extension.OpError_static_extension) @:using(go._internal.net.Net_operror_static_extension.OpError_static_extension) class OpError {
    public var op : go.GoString = "";
    public var net : go.GoString = "";
    public var source : go._internal.net.Net_addr.Addr = (null : go._internal.net.Net_addr.Addr);
    public var addr : go._internal.net.Net_addr.Addr = (null : go._internal.net.Net_addr.Addr);
    public var err : go.Error = (null : go.Error);
    public function new(?op:go.GoString, ?net:go.GoString, ?source:go._internal.net.Net_addr.Addr, ?addr:go._internal.net.Net_addr.Addr, ?err:go.Error) {
        if (op != null) this.op = op;
        if (net != null) this.net = net;
        if (source != null) this.source = source;
        if (addr != null) this.addr = addr;
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "op", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "net", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "source", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr }, optional : false }, { name : "addr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new OpError(op, net, source, addr, err);
    }
}
