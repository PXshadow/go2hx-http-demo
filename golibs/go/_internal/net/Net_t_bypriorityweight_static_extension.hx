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
@:keep @:allow(go._internal.net.Net.T_byPriorityWeight_asInterface) class T_byPriorityWeight_static_extension {
    @:keep
    @:tdfield
    static public function _sort( _addrs:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight):Void {
        @:recv var _addrs:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight = _addrs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L192"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_addrs, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_bypriorityweightdott_bypriorityweight.__type__godot_internaldotnetdotNet_t_bypriorityweightdotT_byPriorityWeight));
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L194"
        {
            var _j = (1 : go.GoInt);
            while ((_j < (_addrs.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L195"
                if ((@:checkr _addrs[(_i : go.GoInt)] ?? throw "null pointer dereference").priority != ((@:checkr _addrs[(_j : go.GoInt)] ?? throw "null pointer dereference").priority)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L196"
                    (_addrs.__slice__(_i, _j) : go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight)._shuffleByWeight();
                    _i = _j;
                };
                _j++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L200"
        (_addrs.__slice__(_i) : go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight)._shuffleByWeight();
    }
    @:keep
    @:tdfield
    static public function _shuffleByWeight( _addrs:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight):Void {
        @:recv var _addrs:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight = _addrs;
        var _sum = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L170"
        if (_addrs != null) for (__3 => _addr in _addrs) {
            _sum = (_sum + (((@:checkr _addr ?? throw "null pointer dereference").weight : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L173"
        while (((_sum > (0 : go.GoInt) : Bool) && ((_addrs.length) > (1 : go.GoInt) : Bool) : Bool)) {
            var _s = (0 : go.GoInt);
            var _n = (go._internal.net.Net__randintn._randIntn(_sum) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L176"
            if (_addrs != null) for (_i => _ in _addrs) {
                _s = (_s + (((@:checkr _addrs[(_i : go.GoInt)] ?? throw "null pointer dereference").weight : go.GoInt)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L178"
                if ((_s > _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L179"
                    if ((_i > (0 : go.GoInt) : Bool)) {
                        {
                            final __tmp__0 = _addrs[(_i : go.GoInt)];
                            final __tmp__1 = _addrs[(0 : go.GoInt)];
                            final __tmp__2 = _addrs;
                            final __tmp__3 = (0 : go.GoInt);
                            final __tmp__4 = _addrs;
                            final __tmp__5 = (_i : go.GoInt);
                            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L182"
                    break;
                };
            };
            _sum = (_sum - (((@:checkr _addrs[(0 : go.GoInt)] ?? throw "null pointer dereference").weight : go.GoInt)) : go.GoInt);
            _addrs = (_addrs.__slice__((1 : go.GoInt)) : go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight);
        };
    }
    @:keep
    @:tdfield
    static public function swap( _s:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _s:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight = _s;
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
    static public function less( _s:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _s:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L162"
        return (((@:checkr _s[(_i : go.GoInt)] ?? throw "null pointer dereference").priority < (@:checkr _s[(_j : go.GoInt)] ?? throw "null pointer dereference").priority : Bool) || ((((@:checkr _s[(_i : go.GoInt)] ?? throw "null pointer dereference").priority == (@:checkr _s[(_j : go.GoInt)] ?? throw "null pointer dereference").priority) && ((@:checkr _s[(_i : go.GoInt)] ?? throw "null pointer dereference").weight < (@:checkr _s[(_j : go.GoInt)] ?? throw "null pointer dereference").weight : Bool) : Bool)) : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _s:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight):go.GoInt {
        @:recv var _s:go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L160"
        return (_s.length);
    }
}
