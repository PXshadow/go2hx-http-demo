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
@:keep @:allow(go._internal.net.Net.OpError_asInterface) class OpError_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.net.Net_operror.OpError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_operror.OpError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L523"
        if ((((@:checkr _e ?? throw "null pointer dereference").op == ("accept" : go.GoString)) && go._internal.net.Net__isconnerror._isConnError((@:checkr _e ?? throw "null pointer dereference").err) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L524"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L527"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_syscallerrordotsyscallerror.__type__godot_internaldotosdotOs_syscallerrordotSyscallError })) : go.Ref<go._internal.os.Os_syscallerror.SyscallError>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.os.Os_syscallerror.SyscallError>), _1 : false };
            }, _ne = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = (@:checkr _ne ?? throw "null pointer dereference").err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_temporarydott_temporary.__type__godot_internaldotnetdotNet_t_temporarydotT_temporary) : go._internal.net.Net_t_temporary.T_temporary), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.net.Net_t_temporary.T_temporary), _1 : false };
                }, _t = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L529"
                return (_ok && _t.temporary() : Bool);
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_temporarydott_temporary.__type__godot_internaldotnetdotNet_t_temporarydotT_temporary) : go._internal.net.Net_t_temporary.T_temporary), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.net.Net_t_temporary.T_temporary), _1 : false };
        }, _t = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L532"
        return (_ok && _t.temporary() : Bool);
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.net.Net_operror.OpError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_operror.OpError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L508"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_syscallerrordotsyscallerror.__type__godot_internaldotosdotOs_syscallerrordotSyscallError })) : go.Ref<go._internal.os.Os_syscallerror.SyscallError>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.os.Os_syscallerror.SyscallError>), _1 : false };
            }, _ne = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = (@:checkr _ne ?? throw "null pointer dereference").err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_timeoutdott_timeout.__type__godot_internaldotnetdotNet_t_timeoutdotT_timeout) : go._internal.net.Net_t_timeout.T_timeout), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.net.Net_t_timeout.T_timeout), _1 : false };
                }, _t = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L510"
                return (_ok && _t.timeout() : Bool);
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_timeoutdott_timeout.__type__godot_internaldotnetdotNet_t_timeoutdotT_timeout) : go._internal.net.Net_t_timeout.T_timeout), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.net.Net_t_timeout.T_timeout), _1 : false };
        }, _t = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L513"
        return (_ok && _t.timeout() : Bool);
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.Net_operror.OpError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.Net_operror.OpError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L470"
        if (({
            final value = _e;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L471"
            return ("<nil>" : go.GoString);
        };
        var _s = ((@:checkr _e ?? throw "null pointer dereference").op?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L474"
        if ((@:checkr _e ?? throw "null pointer dereference").net != ((go.Go.str() : go.GoString))) {
            _s = (_s + (((" " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").net?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L477"
        if ((@:checkr _e ?? throw "null pointer dereference").source != null) {
            _s = (_s + (((" " : go.GoString) + ((@:checkr _e ?? throw "null pointer dereference").source.string() : go.GoString)?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L480"
        if ((@:checkr _e ?? throw "null pointer dereference").addr != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L481"
            if ((@:checkr _e ?? throw "null pointer dereference").source != null) {
                _s = (_s + (("->" : go.GoString))?.__copy__() : go.GoString);
            } else {
                _s = (_s + ((" " : go.GoString))?.__copy__() : go.GoString);
            };
            _s = (_s + (((@:checkr _e ?? throw "null pointer dereference").addr.string() : go.GoString))?.__copy__() : go.GoString);
        };
        _s = (_s + (((": " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").err.error()?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L489"
        return _s?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.net.Net_operror.OpError>):go.Error {
        @:recv var _e:go.Ref<go._internal.net.Net_operror.OpError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L467"
        return (@:checkr _e ?? throw "null pointer dereference").err;
    }
}
