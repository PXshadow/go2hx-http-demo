package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.Question_asInterface) class Question_static_extension {
    @:keep
    @:tdfield
    static public function goString( _q:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question>):go.GoString {
        @:recv var _q:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2147"
        return ((((((((("dnsmessage.Question{Name: " : go.GoString) + (@:checkr _q ?? throw "null pointer dereference").name.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Type: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _q ?? throw "null pointer dereference").type.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Class: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _q ?? throw "null pointer dereference").class_.goString()?.__copy__() : go.GoString) + ("}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _q:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _q:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question> = _q;
        var __tmp__ = (@:checkr _q ?? throw "null pointer dereference").name._pack(_msg, _compression, _compressionOff), _msg:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2138"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2139"
            return { _0 : _msg, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Name" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
        };
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packtype._packType(_msg, (@:checkr _q ?? throw "null pointer dereference").type);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2142"
        return { _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packclass._packClass(_msg, (@:checkr _q ?? throw "null pointer dereference").class_), _1 : (null : go.Error) };
    }
}
