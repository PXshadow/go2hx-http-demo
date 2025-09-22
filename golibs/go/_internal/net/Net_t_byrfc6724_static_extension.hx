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
@:keep @:allow(go._internal.net.Net.T_byRFC6724_asInterface) class T_byRFC6724_static_extension {
    @:keep
    @:tdfield
    static public function less( _s:go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724>, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _s:go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724> = _s;
        var dA = ((@:checkr _s ?? throw "null pointer dereference")._addrs[(_i : go.GoInt)].iP : go._internal.net.Net_ip.IP);
        var dB = ((@:checkr _s ?? throw "null pointer dereference")._addrs[(_j : go.GoInt)].iP : go._internal.net.Net_ip.IP);
        var sourceDA = ((@:checkr _s ?? throw "null pointer dereference")._srcs[(_i : go.GoInt)] : go._internal.net.netip.Netip_addr.Addr);
        var sourceDB = ((@:checkr _s ?? throw "null pointer dereference")._srcs[(_j : go.GoInt)] : go._internal.net.netip.Netip_addr.Addr);
        var _attrDA = (go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._addrAttr[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_ipattrdott_ipattr.__type__godot_internaldotnetdotNet_t_ipattrdotT_ipAttr })) : go.Ref<go._internal.net.Net_t_ipattr.T_ipAttr>);
        var _attrDB = (go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._addrAttr[(_j : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_ipattrdott_ipattr.__type__godot_internaldotnetdotNet_t_ipattrdotT_ipAttr })) : go.Ref<go._internal.net.Net_t_ipattr.T_ipAttr>);
        var _attrSourceDA = (go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._srcAttr[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_ipattrdott_ipattr.__type__godot_internaldotnetdotNet_t_ipattrdotT_ipAttr })) : go.Ref<go._internal.net.Net_t_ipattr.T_ipAttr>);
        var _attrSourceDB = (go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._srcAttr[(_j : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_ipattrdott_ipattr.__type__godot_internaldotnetdotNet_t_ipattrdotT_ipAttr })) : go.Ref<go._internal.net.Net_t_ipattr.T_ipAttr>);
        {};
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L115"
        if ((!sourceDA.isValid() && !sourceDB.isValid() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L116"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L118"
        if (!sourceDB.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L119"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L121"
        if (!sourceDA.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L122"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L129"
        if ((((@:checkr _attrDA ?? throw "null pointer dereference").scope == (@:checkr _attrSourceDA ?? throw "null pointer dereference").scope) && ((@:checkr _attrDB ?? throw "null pointer dereference").scope != (@:checkr _attrSourceDB ?? throw "null pointer dereference").scope) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L130"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L132"
        if ((((@:checkr _attrDA ?? throw "null pointer dereference").scope != (@:checkr _attrSourceDA ?? throw "null pointer dereference").scope) && ((@:checkr _attrDB ?? throw "null pointer dereference").scope == (@:checkr _attrSourceDB ?? throw "null pointer dereference").scope) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L133"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L155"
        if ((((@:checkr _attrSourceDA ?? throw "null pointer dereference").label == (@:checkr _attrDA ?? throw "null pointer dereference").label) && ((@:checkr _attrSourceDB ?? throw "null pointer dereference").label != (@:checkr _attrDB ?? throw "null pointer dereference").label) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L157"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L159"
        if ((((@:checkr _attrSourceDA ?? throw "null pointer dereference").label != (@:checkr _attrDA ?? throw "null pointer dereference").label) && ((@:checkr _attrSourceDB ?? throw "null pointer dereference").label == (@:checkr _attrDB ?? throw "null pointer dereference").label) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L161"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L167"
        if (((@:checkr _attrDA ?? throw "null pointer dereference").precedence > (@:checkr _attrDB ?? throw "null pointer dereference").precedence : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L168"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L170"
        if (((@:checkr _attrDA ?? throw "null pointer dereference").precedence < (@:checkr _attrDB ?? throw "null pointer dereference").precedence : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L171"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L184"
        if (((@:checkr _attrDA ?? throw "null pointer dereference").scope < (@:checkr _attrDB ?? throw "null pointer dereference").scope : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L185"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L187"
        if (((@:checkr _attrDA ?? throw "null pointer dereference").scope > (@:checkr _attrDB ?? throw "null pointer dereference").scope : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L188"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L200"
        if (((dA.to4() == null) && (dB.to4() == null) : Bool)) {
            var _commonA = (go._internal.net.Net__commonprefixlen._commonPrefixLen(sourceDA?.__copy__(), dA) : go.GoInt);
            var _commonB = (go._internal.net.Net__commonprefixlen._commonPrefixLen(sourceDB?.__copy__(), dB) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L204"
            if ((_commonA > _commonB : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L205"
                return true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L207"
            if ((_commonA < _commonB : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L208"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L215"
        return false;
    }
    @:keep
    @:tdfield
    static public function swap( _s:go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724>, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _s:go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724> = _s;
        {
            final __tmp__0 = (@:checkr _s ?? throw "null pointer dereference")._addrs[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._addrs[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _s ?? throw "null pointer dereference")._addrs;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _s ?? throw "null pointer dereference")._addrs;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
        {
            final __tmp__0 = (@:checkr _s ?? throw "null pointer dereference")._srcs[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._srcs[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _s ?? throw "null pointer dereference")._srcs;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _s ?? throw "null pointer dereference")._srcs;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
        {
            final __tmp__0 = (@:checkr _s ?? throw "null pointer dereference")._addrAttr[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._addrAttr[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _s ?? throw "null pointer dereference")._addrAttr;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _s ?? throw "null pointer dereference")._addrAttr;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
        {
            final __tmp__0 = (@:checkr _s ?? throw "null pointer dereference")._srcAttr[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._srcAttr[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _s ?? throw "null pointer dereference")._srcAttr;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _s ?? throw "null pointer dereference")._srcAttr;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function len( _s:go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724>):go.GoInt {
        @:recv var _s:go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L85"
        return ((@:checkr _s ?? throw "null pointer dereference")._addrs.length);
    }
}
