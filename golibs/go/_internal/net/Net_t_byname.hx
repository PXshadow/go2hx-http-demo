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
@:structInit @:using(go._internal.net.Net_t_byname_static_extension.T_byName_static_extension) @:using(go._internal.net.Net_t_byname_static_extension.T_byName_static_extension) class T_byName {
    public var _addrs : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _canonicalName : go.GoString = "";
    public function new(?_addrs:go.Slice<go.GoString>, ?_canonicalName:go.GoString) {
        if (_addrs != null) this._addrs = _addrs;
        if (_canonicalName != null) this._canonicalName = _canonicalName;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_addrs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "_canonicalName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_byName(_addrs, _canonicalName);
    }
}
