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
@:keep @:allow(go._internal.net.Net.IPMask_asInterface) class IPMask_static_extension {
    @:keep
    @:tdfield
    static public function string( _m:go._internal.net.Net_ipmask.IPMask):go.GoString {
        @:recv var _m:go._internal.net.Net_ipmask.IPMask = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L418"
        if ((_m.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L419"
            return ("<nil>" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L421"
        return go._internal.net.Net__hexstring._hexString(_m)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function size( _m:go._internal.net.Net_ipmask.IPMask):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        @:recv var _m:go._internal.net.Net_ipmask.IPMask = _m;
        var _ones = (0 : go.GoInt), _bits = (0 : go.GoInt);
        {
            final __tmp__0 = go._internal.net.Net__simplemasklength._simpleMaskLength(_m);
            final __tmp__1 = ((_m.length) * (8 : go.GoInt) : go.GoInt);
            _ones = @:binopAssign __tmp__0;
            _bits = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L410"
        if (_ones == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L411"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt) };
                _ones = __tmp__._0;
                _bits = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L413"
        return { _0 : _ones, _1 : _bits };
    }
}
