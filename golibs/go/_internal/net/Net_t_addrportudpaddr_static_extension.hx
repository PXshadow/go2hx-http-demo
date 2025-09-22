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
@:keep @:allow(go._internal.net.Net.T_addrPortUDPAddr_asInterface) class T_addrPortUDPAddr_static_extension {
    @:keep
    @:tdfield
    static public function network( _:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):go.GoString {
        @:recv var _:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L118"
        return ("udp" : go.GoString);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function unmarshalText( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr, _0:go.Slice<go.GoUInt8>):go.Error return @:_5 __self__.unmarshalText(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function unmarshalBinary( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr, _0:go.Slice<go.GoUInt8>):go.Error return @:_5 __self__.unmarshalBinary(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function string( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):go.GoString return @:_5 __self__.string();
    @:embedded
    @:embeddededffieldsffun
    public static function port( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):go.GoUInt16 return @:_5 __self__.port();
    @:embedded
    @:embeddededffieldsffun
    public static function marshalText( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__.marshalText();
    @:embedded
    @:embeddededffieldsffun
    public static function marshalBinary( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__.marshalBinary();
    @:embedded
    @:embeddededffieldsffun
    public static function isValid( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):Bool return @:_5 __self__.isValid();
    @:embedded
    @:embeddededffieldsffun
    public static function appendTo( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr, _0:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_5 __self__.appendTo(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function addr( __self__:go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr):go._internal.net.netip.Netip_addr.Addr return @:_5 __self__.addr();
}
