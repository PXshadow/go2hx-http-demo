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
@:keep @:allow(go._internal.net.Net.T__struct_25_asInterface) class T__struct_25_static_extension {
    @:embedded
    @:localembedfields
    public static function _doSlow( __self__:go._internal.net.Net_t__struct_25.T__struct_25, _0:() -> Void):Void return @:check32 __self__.once._doSlow(_0);
    @:embedded
    @:localembedfields
    public static function do_( __self__:go._internal.net.Net_t__struct_25.T__struct_25, _0:() -> Void):Void return @:check32 __self__.once.do_(_0);
}
