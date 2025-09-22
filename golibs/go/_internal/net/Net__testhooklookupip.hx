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
var _testHookLookupIP : (go._internal.context.Context_context.Context, (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; }, go.GoString, go.GoString) -> { var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } = function(_ctx:go._internal.context.Context_context.Context, _fn:(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; }, _network:go.GoString, _host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hook.go#L23"
        return _fn(_ctx, _network?.__copy__(), _host?.__copy__());
    };
