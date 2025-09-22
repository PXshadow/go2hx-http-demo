package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.T_nestedError_asInterface) class T_nestedError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>):go.GoString {
        @:recv var _e:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L310"
        return (((@:checkr _e ?? throw "null pointer dereference")._s + (": " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference")._err.error()?.__copy__() : go.GoString)?.__copy__();
    }
}
