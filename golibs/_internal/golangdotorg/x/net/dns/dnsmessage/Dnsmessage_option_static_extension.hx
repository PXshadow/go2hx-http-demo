package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.Option_asInterface) class Option_static_extension {
    @:keep
    @:tdfield
    static public function goString( _o:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option>):go.GoString {
        @:recv var _o:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2607"
        return (((((("dnsmessage.Option{Code: " : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint16._printUint16((@:checkr _o ?? throw "null pointer dereference").code)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Data: []byte{" : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbyteslice._printByteSlice((@:checkr _o ?? throw "null pointer dereference").data)?.__copy__() : go.GoString) + ("}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
