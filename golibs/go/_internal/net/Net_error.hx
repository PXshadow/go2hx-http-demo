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
@:interface typedef Error = go.StructType & {
    /**
        
        
        * Is the error a timeout?
    **/
    @:interfacetypeffun
    public dynamic function timeout():Bool;
    /**
        * Deprecated: Temporary errors are not well-defined.
        * Most "temporary" errors are timeouts, and the few exceptions are surprising.
        * Do not use this method.
        
        
    **/
    @:interfacetypeffun
    public dynamic function temporary():Bool;
    public dynamic function error():go.GoString;
};
