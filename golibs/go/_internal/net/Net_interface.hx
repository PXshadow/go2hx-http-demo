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
@:structInit @:using(go._internal.net.Net_interface_static_extension.Interface_static_extension) @:using(go._internal.net.Net_interface_static_extension.Interface_static_extension) class Interface {
    public var index : go.GoInt = 0;
    public var mTU : go.GoInt = 0;
    public var name : go.GoString = "";
    public var hardwareAddr : go._internal.net.Net_hardwareaddr.HardwareAddr = (new go._internal.net.Net_hardwareaddr.HardwareAddr(0, 0) : go._internal.net.Net_hardwareaddr.HardwareAddr);
    public var flags : go._internal.net.Net_flags.Flags = ((0 : go.GoUInt) : go._internal.net.Net_flags.Flags);
    public function new(?index:go.GoInt, ?mTU:go.GoInt, ?name:go.GoString, ?hardwareAddr:go._internal.net.Net_hardwareaddr.HardwareAddr, ?flags:go._internal.net.Net_flags.Flags) {
        if (index != null) this.index = index;
        if (mTU != null) this.mTU = mTU;
        if (name != null) this.name = name;
        if (hardwareAddr != null) this.hardwareAddr = hardwareAddr;
        if (flags != null) this.flags = flags;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "index", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "mTU", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "hardwareAddr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_hardwareaddrdothardwareaddr.__type__godot_internaldotnetdotNet_hardwareaddrdotHardwareAddr }, optional : false }, { name : "flags", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_flagsdotflags.__type__godot_internaldotnetdotNet_flagsdotFlags }, optional : false }])));
    public function __copy__() {
        return new Interface(index, mTU, name, hardwareAddr, flags);
    }
}
