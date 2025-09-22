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
@:structInit @:using(go._internal.net.Net_t_policytableentry_static_extension.T_policyTableEntry_static_extension) @:using(go._internal.net.Net_t_policytableentry_static_extension.T_policyTableEntry_static_extension) class T_policyTableEntry {
    public var prefix : go._internal.net.netip.Netip_prefix.Prefix = ({} : go._internal.net.netip.Netip_prefix.Prefix);
    public var precedence : go.GoUInt8 = 0;
    public var label : go.GoUInt8 = 0;
    public function new(?prefix:go._internal.net.netip.Netip_prefix.Prefix, ?precedence:go.GoUInt8, ?label:go.GoUInt8) {
        if (prefix != null) this.prefix = prefix;
        if (precedence != null) this.precedence = precedence;
        if (label != null) this.label = label;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "prefix", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_prefixdotprefix.__type__godot_internaldotnetdotnetipdotNetip_prefixdotPrefix }, optional : false }, { name : "precedence", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "label", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new T_policyTableEntry(prefix, precedence, label);
    }
}
