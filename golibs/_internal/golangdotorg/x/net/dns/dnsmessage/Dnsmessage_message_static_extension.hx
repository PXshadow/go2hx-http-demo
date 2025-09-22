package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.Message_asInterface) class Message_static_extension {
    @:keep
    @:tdfield
    static public function goString( _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message>):go.GoString {
        @:recv var _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message> = _m;
        var _s = ((((("dnsmessage.Message{Header: " : go.GoString) + (@:checkr _m ?? throw "null pointer dereference").header.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Questions: []dnsmessage.Question{" : go.GoString)?.__copy__() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1159"
        if ((((@:checkr _m ?? throw "null pointer dereference").questions.length) > (0 : go.GoInt) : Bool)) {
            _s = (_s + ((@:checkr _m ?? throw "null pointer dereference").questions[(0 : go.GoInt)].goString())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1161"
            if (((@:checkr _m ?? throw "null pointer dereference").questions.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question>) != null) for (__0 => _q in ((@:checkr _m ?? throw "null pointer dereference").questions.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question>)) {
                _s = (_s + (((", " : go.GoString) + _q.goString()?.__copy__() : go.GoString))?.__copy__() : go.GoString);
            };
        };
        _s = (_s + (("}, Answers: []dnsmessage.Resource{" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1166"
        if ((((@:checkr _m ?? throw "null pointer dereference").answers.length) > (0 : go.GoInt) : Bool)) {
            _s = (_s + ((@:checkr _m ?? throw "null pointer dereference").answers[(0 : go.GoInt)].goString())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1168"
            if (((@:checkr _m ?? throw "null pointer dereference").answers.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>) != null) for (__0 => _a in ((@:checkr _m ?? throw "null pointer dereference").answers.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>)) {
                _s = (_s + (((", " : go.GoString) + _a.goString()?.__copy__() : go.GoString))?.__copy__() : go.GoString);
            };
        };
        _s = (_s + (("}, Authorities: []dnsmessage.Resource{" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1173"
        if ((((@:checkr _m ?? throw "null pointer dereference").authorities.length) > (0 : go.GoInt) : Bool)) {
            _s = (_s + ((@:checkr _m ?? throw "null pointer dereference").authorities[(0 : go.GoInt)].goString())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1175"
            if (((@:checkr _m ?? throw "null pointer dereference").authorities.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>) != null) for (__0 => _a in ((@:checkr _m ?? throw "null pointer dereference").authorities.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>)) {
                _s = (_s + (((", " : go.GoString) + _a.goString()?.__copy__() : go.GoString))?.__copy__() : go.GoString);
            };
        };
        _s = (_s + (("}, Additionals: []dnsmessage.Resource{" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1180"
        if ((((@:checkr _m ?? throw "null pointer dereference").additionals.length) > (0 : go.GoInt) : Bool)) {
            _s = (_s + ((@:checkr _m ?? throw "null pointer dereference").additionals[(0 : go.GoInt)].goString())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1182"
            if (((@:checkr _m ?? throw "null pointer dereference").additionals.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>) != null) for (__0 => _a in ((@:checkr _m ?? throw "null pointer dereference").additionals.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource>)) {
                _s = (_s + (((", " : go.GoString) + _a.goString()?.__copy__() : go.GoString))?.__copy__() : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1186"
        return (_s + ("}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function appendPack( _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1093"
        if ((((@:checkr _m ?? throw "null pointer dereference").questions.length) > ((65535 : go.GoUInt16) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1094"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errtoomanyquestions._errTooManyQuestions };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1096"
        if ((((@:checkr _m ?? throw "null pointer dereference").answers.length) > ((65535 : go.GoUInt16) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1097"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errtoomanyanswers._errTooManyAnswers };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1099"
        if ((((@:checkr _m ?? throw "null pointer dereference").authorities.length) > ((65535 : go.GoUInt16) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1100"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errtoomanyauthorities._errTooManyAuthorities };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1102"
        if ((((@:checkr _m ?? throw "null pointer dereference").additionals.length) > ((65535 : go.GoUInt16) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1103"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errtoomanyadditionals._errTooManyAdditionals };
        };
        var _h:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_header.T_header = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_header.T_header);
        {
            var __tmp__ = (@:checkr _m ?? throw "null pointer dereference").header._pack();
            _h._id = @:tmpset0 __tmp__._0;
            _h._bits = @:tmpset0 __tmp__._1;
        };
        _h._questions = ((@:checkr _m ?? throw "null pointer dereference").questions.length : go.GoUInt16);
        _h._answers = ((@:checkr _m ?? throw "null pointer dereference").answers.length : go.GoUInt16);
        _h._authorities = ((@:checkr _m ?? throw "null pointer dereference").authorities.length : go.GoUInt16);
        _h._additionals = ((@:checkr _m ?? throw "null pointer dereference").additionals.length : go.GoUInt16);
        var _compressionOff = (_b.length : go.GoInt);
        var _msg = _h._pack(_b);
        var _compression = ({
            final x = new go.GoMap.GoStringMap<go.GoInt>();
            x.__defaultValue__ = () -> (0 : go.GoInt);
            {};
            x;
        } : go.GoMap<go.GoString, go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1127"
        if ((@:checkr _m ?? throw "null pointer dereference").questions != null) for (_i => _ in (@:checkr _m ?? throw "null pointer dereference").questions) {
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1129"
            {
                {
                    var __tmp__ = (@:checkr _m ?? throw "null pointer dereference").questions[(_i : go.GoInt)]._pack(_msg, _compression, _compressionOff);
                    _msg = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1130"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("packing Question" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1133"
        if ((@:checkr _m ?? throw "null pointer dereference").answers != null) for (_i => _ in (@:checkr _m ?? throw "null pointer dereference").answers) {
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1135"
            {
                {
                    var __tmp__ = (@:checkr _m ?? throw "null pointer dereference").answers[(_i : go.GoInt)]._pack(_msg, _compression, _compressionOff);
                    _msg = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1136"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("packing Answer" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1139"
        if ((@:checkr _m ?? throw "null pointer dereference").authorities != null) for (_i => _ in (@:checkr _m ?? throw "null pointer dereference").authorities) {
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1141"
            {
                {
                    var __tmp__ = (@:checkr _m ?? throw "null pointer dereference").authorities[(_i : go.GoInt)]._pack(_msg, _compression, _compressionOff);
                    _msg = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1142"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("packing Authority" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1145"
        if ((@:checkr _m ?? throw "null pointer dereference").additionals != null) for (_i => _ in (@:checkr _m ?? throw "null pointer dereference").additionals) {
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1147"
            {
                {
                    var __tmp__ = (@:checkr _m ?? throw "null pointer dereference").additionals[(_i : go.GoInt)]._pack(_msg, _compression, _compressionOff);
                    _msg = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1148"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("packing Additional" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1152"
        return { _0 : _msg, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function pack( _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1084"
        return _m.appendPack((new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (512 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function unpack( _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message>, _msg:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _m:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message> = _m;
        var _p:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1064"
        {
            {
                var __tmp__ = _p.start(_msg);
                (@:checkr _m ?? throw "null pointer dereference").header = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1065"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1067"
        {
            {
                var __tmp__ = _p.allQuestions();
                (@:checkr _m ?? throw "null pointer dereference").questions = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1068"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1070"
        {
            {
                var __tmp__ = _p.allAnswers();
                (@:checkr _m ?? throw "null pointer dereference").answers = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1071"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1073"
        {
            {
                var __tmp__ = _p.allAuthorities();
                (@:checkr _m ?? throw "null pointer dereference").authorities = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1074"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1076"
        {
            {
                var __tmp__ = _p.allAdditionals();
                (@:checkr _m ?? throw "null pointer dereference").additionals = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1077"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1079"
        return (null : go.Error);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _pack( __self__:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message):{ var _0 : go.GoUInt16; var _1 : go.GoUInt16; } return @:_5 __self__._pack();
}
