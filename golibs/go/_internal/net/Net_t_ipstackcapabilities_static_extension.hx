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
@:keep @:allow(go._internal.net.Net.T_ipStackCapabilities_asInterface) class T_ipStackCapabilities_static_extension {
    @:keep
    @:tdfield
    static public function _probe( _p:go.Ref<go._internal.net.Net_t_ipstackcapabilities.T_ipStackCapabilities>):Void {
        _p._ipv4Enabled = true;
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _doSlow( __self__:go._internal.net.Net_t_ipstackcapabilities.T_ipStackCapabilities, _0:() -> Void):Void return @:_5 __self__._doSlow(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function do_( __self__:go._internal.net.Net_t_ipstackcapabilities.T_ipStackCapabilities, _0:() -> Void):Void return @:_5 __self__.do_(_0);
}
