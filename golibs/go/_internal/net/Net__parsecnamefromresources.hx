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
function _parseCNAMEFromResources(_resources:go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L900"
        if ((_resources.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L901"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("no CNAME record received" : go.GoString)) };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _resources[(0 : go.GoInt)].body;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_resourcebodydotresourcebody.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_resourcebodydotResourceBody)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_cnameresourcedotcnameresource.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_cnameresourcedotCNAMEResource })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource>), _1 : false };
        }, _c = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L904"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L905"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("could not parse CNAME record" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L907"
        return { _0 : ((@:checkr _c ?? throw "null pointer dereference").cNAME.string() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
