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
@:interface typedef Addr = go.StructType & {
    /**
        
        
        * name of the network (for example, "tcp", "udp")
    **/
    @:interfacetypeffun
    public dynamic function network():go.GoString;
    /**
        
        
        * string form of address (for example, "192.0.2.1:25", "[2001:db8::1]:80")
    **/
    @:interfacetypeffun
    public dynamic function string():go.GoString;
};
