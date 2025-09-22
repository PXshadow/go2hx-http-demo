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
@:local @:using(go._internal.net.Net_t__struct_14_static_extension.T__struct_14_static_extension) @:using(go._internal.net.Net_t__struct_14_static_extension.T__struct_14_static_extension) @:using(go._internal.net.Net_t__struct_14_static_extension.T__struct_14_static_extension) typedef T__struct_14 = {
    @:embedded
    public var mutex : go._internal.sync.Sync_mutex.Mutex;
    /**
        * Key for the list of literal IP addresses must be a host
        * name. It would be part of DNS labels, a FQDN or an absolute
        * FQDN.
        * For now the key is converted to lower case for convenience.
    **/
    public var _byName : go.GoMap<go.GoString, go._internal.net.Net_t_byname.T_byName>;
    /**
        * Key for the list of host names must be a literal IP address
        * including IPv6 address with zone identifier.
        * We don't support old-classful IP address notation.
    **/
    public var _byAddr : go.GoMap<go.GoString, go.Slice<go.GoString>>;
    public var _expire : go._internal.time.Time_time.Time;
    public var _path : go.GoString;
    public var _mtime : go._internal.time.Time_time.Time;
    public var _size : go.GoInt64;
};
