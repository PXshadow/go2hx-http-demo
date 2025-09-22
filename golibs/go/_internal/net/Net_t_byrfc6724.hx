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
@:structInit @:using(go._internal.net.Net_t_byrfc6724_static_extension.T_byRFC6724_static_extension) @:using(go._internal.net.Net_t_byrfc6724_static_extension.T_byRFC6724_static_extension) class T_byRFC6724 {
    public var _addrs : go.Slice<go._internal.net.Net_ipaddr.IPAddr> = (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>);
    public var _addrAttr : go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr> = (null : go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>);
    public var _srcs : go.Slice<go._internal.net.netip.Netip_addr.Addr> = (null : go.Slice<go._internal.net.netip.Netip_addr.Addr>);
    public var _srcAttr : go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr> = (null : go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>);
    public function new(?_addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr>, ?_addrAttr:go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>, ?_srcs:go.Slice<go._internal.net.netip.Netip_addr.Addr>, ?_srcAttr:go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>) {
        if (_addrs != null) this._addrs = _addrs;
        if (_addrAttr != null) this._addrAttr = _addrAttr;
        if (_srcs != null) this._srcs = _srcs;
        if (_srcAttr != null) this._srcAttr = _srcAttr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_addrs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }) }, optional : false }, { name : "_addrAttr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_ipattrdott_ipattr.__type__godot_internaldotnetdotNet_t_ipattrdotT_ipAttr }) }, optional : false }, { name : "_srcs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr }) }, optional : false }, { name : "_srcAttr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_ipattrdott_ipattr.__type__godot_internaldotnetdotNet_t_ipattrdotT_ipAttr }) }, optional : false }])));
    public function __copy__() {
        return new T_byRFC6724(_addrs, _addrAttr, _srcs, _srcAttr);
    }
}
