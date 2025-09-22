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
@:keep @:allow(go._internal.net.Net.T_timeoutError_asInterface) class T_timeoutError_static_extension {
    @:keep
    @:tdfield
    static public function is_( _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError>, _err:go.Error):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L601"
        return ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.context.Context_deadlineexceeded.deadlineExceeded;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }));
    }
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L598"
        return true;
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L597"
        return true;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.Net_t_timeouterror.T_timeoutError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L596"
        return ("i/o timeout" : go.GoString);
    }
}
