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
@:structInit @:using(go._internal.net.Net_dnserror_static_extension.DNSError_static_extension) @:using(go._internal.net.Net_dnserror_static_extension.DNSError_static_extension) class DNSError {
    public var err : go.GoString = "";
    public var name : go.GoString = "";
    public var server : go.GoString = "";
    public var isTimeout : Bool = false;
    public var isTemporary : Bool = false;
    public var isNotFound : Bool = false;
    public function new(?err:go.GoString, ?name:go.GoString, ?server:go.GoString, ?isTimeout:Bool, ?isTemporary:Bool, ?isNotFound:Bool) {
        if (err != null) this.err = err;
        if (name != null) this.name = name;
        if (server != null) this.server = server;
        if (isTimeout != null) this.isTimeout = isTimeout;
        if (isTemporary != null) this.isTemporary = isTemporary;
        if (isNotFound != null) this.isNotFound = isNotFound;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "err", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "server", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "isTimeout", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "isTemporary", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "isNotFound", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new DNSError(err, name, server, isTimeout, isTemporary, isNotFound);
    }
}
