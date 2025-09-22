package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.Header_asInterface) class Header_static_extension {
    @:keep
    @:tdfield
    static public function goString( _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header.Header>):go.GoString {
        @:recv var _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header.Header> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L356"
        return (((((((((((((((((((((((("dnsmessage.Header{ID: " : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint16._printUint16((@:checkr _m ?? throw "null pointer dereference").iD)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Response: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbool._printBool((@:checkr _m ?? throw "null pointer dereference").response)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("OpCode: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _m ?? throw "null pointer dereference").opCode.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Authoritative: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbool._printBool((@:checkr _m ?? throw "null pointer dereference").authoritative)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Truncated: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbool._printBool((@:checkr _m ?? throw "null pointer dereference").truncated)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("RecursionDesired: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbool._printBool((@:checkr _m ?? throw "null pointer dereference").recursionDesired)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("RecursionAvailable: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbool._printBool((@:checkr _m ?? throw "null pointer dereference").recursionAvailable)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("RCode: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _m ?? throw "null pointer dereference").rCode.goString()?.__copy__() : go.GoString) + ("}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header.Header>):{ var _0 : go.GoUInt16; var _1 : go.GoUInt16; } {
        @:recv var _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header.Header> = _m;
        var _id = (0 : go.GoUInt16), _bits = (0 : go.GoUInt16);
        _id = (@:checkr _m ?? throw "null pointer dereference").iD;
        _bits = ((((@:checkr _m ?? throw "null pointer dereference").opCode : go.GoUInt16) << (11i64 : go.GoUInt64) : go.GoUInt16) | ((@:checkr _m ?? throw "null pointer dereference").rCode : go.GoUInt16) : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L330"
        if ((@:checkr _m ?? throw "null pointer dereference").recursionAvailable) {
            _bits = (_bits | ((128 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L333"
        if ((@:checkr _m ?? throw "null pointer dereference").recursionDesired) {
            _bits = (_bits | ((256 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L336"
        if ((@:checkr _m ?? throw "null pointer dereference").truncated) {
            _bits = (_bits | ((512 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L339"
        if ((@:checkr _m ?? throw "null pointer dereference").authoritative) {
            _bits = (_bits | ((1024 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L342"
        if ((@:checkr _m ?? throw "null pointer dereference").response) {
            _bits = (_bits | ((32768 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L345"
        if ((@:checkr _m ?? throw "null pointer dereference").authenticData) {
            _bits = (_bits | ((32 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L348"
        if ((@:checkr _m ?? throw "null pointer dereference").checkingDisabled) {
            _bits = (_bits | ((16 : go.GoUInt16)) : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L351"
        return { _0 : _id, _1 : _bits };
    }
}
