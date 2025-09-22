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
@:keep @:allow(go._internal.net.Net.T_onlyValuesCtx_asInterface) class T_onlyValuesCtx_static_extension {
    @:keep
    @:tdfield
    static public function value( _ovc:go.Ref<go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx>, _key:go.AnyInterface):go.AnyInterface {
        @:recv var _ovc:go.Ref<go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx> = _ovc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L276"
        {
            {
                var __select__ = true;
                var __c__0 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _ovc ?? throw "null pointer dereference")._lookupValues.done();
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L278"
                                return (null : go.AnyInterface);
                            };
                        };
                    } else {
                        __select__ = false;
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L280"
                            return (@:checkr _ovc ?? throw "null pointer dereference")._lookupValues.value(_key);
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
            };
            return (null : go.AnyInterface);
        };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx):go.Chan<{ }> return @:_5 __self__.done();
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.net.Net_t_onlyvaluesctx.T_onlyValuesCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
