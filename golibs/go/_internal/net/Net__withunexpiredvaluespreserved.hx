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
function _withUnexpiredValuesPreserved(_lookupCtx:go._internal.context.Context_context.Context):go._internal.context.Context_context.Context {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L289"
        return go.Go.asInterface((go.Go.setRef(({ context : go._internal.context.Context_background.background(), _lookupValues : _lookupCtx } : go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_onlyvaluesctxdott_onlyvaluesctx.__type__godot_internaldotnetdotNet_t_onlyvaluesctxdotT_onlyValuesCtx })) : go.Ref<go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_onlyvaluesctxdott_onlyvaluesctx.__type__godot_internaldotnetdotNet_t_onlyvaluesctxdotT_onlyValuesCtx }));
    }
