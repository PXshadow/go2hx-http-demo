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
@:keep @:allow(go._internal.net.Net.T_byPref_asInterface) class T_byPref_static_extension {
    @:keep
    @:tdfield
    static public function _sort( _s:go._internal.net.Net_t_bypref.T_byPref):Void {
        @:recv var _s:go._internal.net.Net_t_bypref.T_byPref = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L218"
        if (_s != null) for (_i => _ in _s) {
            var _j = (go._internal.net.Net__randintn._randIntn((_i + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
            {
                final __tmp__0 = _s[(_j : go.GoInt)];
                final __tmp__1 = _s[(_i : go.GoInt)];
                final __tmp__2 = _s;
                final __tmp__3 = (_i : go.GoInt);
                final __tmp__4 = _s;
                final __tmp__5 = (_j : go.GoInt);
                __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L222"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_s, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_byprefdott_bypref.__type__godot_internaldotnetdotNet_t_byprefdotT_byPref));
    }
    @:keep
    @:tdfield
    static public function swap( _s:go._internal.net.Net_t_bypref.T_byPref, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _s:go._internal.net.Net_t_bypref.T_byPref = _s;
        {
            final __tmp__0 = _s[(_j : go.GoInt)];
            final __tmp__1 = _s[(_i : go.GoInt)];
            final __tmp__2 = _s;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = _s;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function less( _s:go._internal.net.Net_t_bypref.T_byPref, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _s:go._internal.net.Net_t_bypref.T_byPref = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L213"
        return ((@:checkr _s[(_i : go.GoInt)] ?? throw "null pointer dereference").pref < (@:checkr _s[(_j : go.GoInt)] ?? throw "null pointer dereference").pref : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _s:go._internal.net.Net_t_bypref.T_byPref):go.GoInt {
        @:recv var _s:go._internal.net.Net_t_bypref.T_byPref = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L212"
        return (_s.length);
    }
}
