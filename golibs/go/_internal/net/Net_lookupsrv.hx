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
function lookupSRV(_service:go.GoString, _proto:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } {
        var _cname = ("" : go.GoString), _addrs = (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L497"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net_defaultresolver.defaultResolver.lookupSRV(go._internal.context.Context_background.background(), _service?.__copy__(), _proto?.__copy__(), _name?.__copy__());
            { _0 : __tmp__._0, _1 : __tmp__._1, _2 : __tmp__._2 };
        });
    }
