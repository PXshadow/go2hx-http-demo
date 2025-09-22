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
var _zoneCache : go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache = ({ _toIndex : (({
        final x = new go.GoMap.GoStringMap<go.GoInt>();
        x.__defaultValue__ = () -> (0 : go.GoInt);
        {};
        x;
    } : go.GoMap<go.GoString, go.GoInt>) : go.GoMap<go.GoString, go.GoInt>), _toName : (({
        final x = new go.GoMap.GoIntMap<go.GoString>();
        x.__defaultValue__ = () -> ("" : go.GoString);
        {};
        x;
    } : go.GoMap<go.GoInt, go.GoString>) : go.GoMap<go.GoInt, go.GoString>) } : go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache);
