package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackOPTResource(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt, _length:go.GoUInt16):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource; var _1 : go.Error; } {
        var _opts:go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option> = (null : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2641"
        {
            var _oldOff = (_off : go.GoInt);
            while ((_off < (_oldOff + (_length : go.GoInt) : go.GoInt) : Bool)) {
                var _err:go.Error = (null : go.Error);
                var _o:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option);
                {
                    var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackuint16._unpackUint16(_msg, _off);
                    _o.code = @:tmpset0 __tmp__._0;
                    _off = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2645"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2646"
                    return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Code" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
                var _l:go.GoUInt16 = (0 : go.GoUInt16);
                {
                    var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackuint16._unpackUint16(_msg, _off);
                    _l = @:tmpset0 __tmp__._0;
                    _off = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2650"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2651"
                    return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Data" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
                _o.data = (new go.Slice<go.GoUInt8>((_l : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2654"
                if (_o.data.__copyTo__((_msg.__slice__(_off) : go.Slice<go.GoUInt8>)) != ((_l : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2655"
                    return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("Data" : go.GoString), _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errcalclen._errCalcLen) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                };
                _off = (_off + ((_l : go.GoInt)) : go.GoInt);
                _opts = (_opts.__append__(_o?.__copy__()) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2660"
        return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource(_opts) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource), _1 : (null : go.Error) };
    }
