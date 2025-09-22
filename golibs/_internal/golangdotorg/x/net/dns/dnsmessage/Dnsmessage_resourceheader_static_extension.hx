package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.ResourceHeader_asInterface) class ResourceHeader_static_extension {
    @:keep
    @:tdfield
    static public function extendedRCode( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>, _rcode:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1754"
        if (((@:checkr _h ?? throw "null pointer dereference").tTL & (16711680u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1755"
            return (((((@:checkr _h ?? throw "null pointer dereference").tTL >> (24i64 : go.GoUInt64) : go.GoUInt32) << (4i64 : go.GoUInt64) : go.GoUInt32) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode) | _rcode : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1757"
        return _rcode;
    }
    @:keep
    @:tdfield
    static public function dNSSECAllowed( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>):Bool {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1747"
        return ((@:checkr _h ?? throw "null pointer dereference").tTL & (16744448u32 : go.GoUInt32) : go.GoUInt32) == ((32768u32 : go.GoUInt32));
    }
    @:keep
    @:tdfield
    static public function setEDNS0( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>, _udpPayloadLen:go.GoInt, _extRCode:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode, _dnssecOK:Bool):go.Error {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        (@:checkr _h ?? throw "null pointer dereference").name = ({ data : (new go.GoArray<go.GoUInt8>(255, 255, ...[(46 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__(), length_ : (1 : go.GoUInt8) } : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name);
        (@:checkr _h ?? throw "null pointer dereference").type = (41 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
        (@:checkr _h ?? throw "null pointer dereference").class_ = (_udpPayloadLen : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_);
        (@:checkr _h ?? throw "null pointer dereference").tTL = (((_extRCode : go.GoUInt32) >> (4i64 : go.GoUInt64) : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1739"
        if (_dnssecOK) {
            (@:checkr _h ?? throw "null pointer dereference").tTL = ((@:checkr _h ?? throw "null pointer dereference").tTL | ((32768u32 : go.GoUInt32)) : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1742"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _fixLen( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>, _msg:go.Slice<go.GoUInt8>, _lenOff:go.GoInt, _preLen:go.GoInt):go.Error {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        var _conLen = ((_msg.length) - _preLen : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1711"
        if ((_conLen > ((65535 : go.GoUInt16) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1712"
            return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errrestoolong._errResTooLong;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1716"
        _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint16._packUint16((_msg.__slice__(_lenOff, _lenOff) : go.Slice<go.GoUInt8>), (_conLen : go.GoUInt16));
        (@:checkr _h ?? throw "null pointer dereference").length_ = (_conLen : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1719"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _unpack( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>, _msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        var _newOff = (_off : go.GoInt);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1685"
        {
            {
                var __tmp__ = (@:checkr _h ?? throw "null pointer dereference").name._unpack(_msg, _newOff);
                _newOff = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1686"
                return { _0 : _off, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Name" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1688"
        {
            {
                var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpacktype._unpackType(_msg, _newOff);
                (@:checkr _h ?? throw "null pointer dereference").type = @:tmpset0 __tmp__._0;
                _newOff = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1689"
                return { _0 : _off, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Type" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1691"
        {
            {
                var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackclass._unpackClass(_msg, _newOff);
                (@:checkr _h ?? throw "null pointer dereference").class_ = @:tmpset0 __tmp__._0;
                _newOff = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1692"
                return { _0 : _off, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Class" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1694"
        {
            {
                var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackuint32._unpackUint32(_msg, _newOff);
                (@:checkr _h ?? throw "null pointer dereference").tTL = @:tmpset0 __tmp__._0;
                _newOff = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1695"
                return { _0 : _off, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("TTL" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1697"
        {
            {
                var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackuint16._unpackUint16(_msg, _newOff);
                (@:checkr _h ?? throw "null pointer dereference").length_ = @:tmpset0 __tmp__._0;
                _newOff = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1698"
                return { _0 : _off, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Length" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1700"
        return { _0 : _newOff, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _pack( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>, _oldMsg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        var _msg = (null : go.Slice<go.GoUInt8>), _lenOff = (0 : go.GoInt), _err = (null : go.Error);
        _msg = _oldMsg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1671"
        {
            {
                var __tmp__ = (@:checkr _h ?? throw "null pointer dereference").name._pack(_msg, _compression, _compressionOff);
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1672"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _oldMsg, _1 : (0 : go.GoInt), _2 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Name" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                    _msg = __tmp__._0;
                    _lenOff = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packtype._packType(_msg, (@:checkr _h ?? throw "null pointer dereference").type);
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packclass._packClass(_msg, (@:checkr _h ?? throw "null pointer dereference").class_);
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint32._packUint32(_msg, (@:checkr _h ?? throw "null pointer dereference").tTL);
        _lenOff = (_msg.length);
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint16._packUint16(_msg, (@:checkr _h ?? throw "null pointer dereference").length_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1679"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _msg, _1 : _lenOff, _2 : (null : go.Error) };
            _msg = __tmp__._0;
            _lenOff = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function goString( _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader>):go.GoString {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1658"
        return ((((((((((((((("dnsmessage.ResourceHeader{Name: " : go.GoString) + (@:checkr _h ?? throw "null pointer dereference").name.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Type: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _h ?? throw "null pointer dereference").type.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Class: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _h ?? throw "null pointer dereference").class_.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("TTL: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint32._printUint32((@:checkr _h ?? throw "null pointer dereference").tTL)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Length: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint16._printUint16((@:checkr _h ?? throw "null pointer dereference").length_)?.__copy__() : go.GoString) + ("}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
