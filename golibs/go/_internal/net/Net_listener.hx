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
@:interface typedef Listener = go.StructType & {
    /**
        * Accept waits for and returns the next connection to the listener.
        
        
    **/
    @:interfacetypeffun
    public dynamic function accept():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; };
    /**
        * Close closes the listener.
        * Any blocked Accept operations will be unblocked and return errors.
        
        
    **/
    @:interfacetypeffun
    public dynamic function close():go.Error;
    /**
        * Addr returns the listener's network address.
        
        
    **/
    @:interfacetypeffun
    public dynamic function addr():go._internal.net.Net_addr.Addr;
};
