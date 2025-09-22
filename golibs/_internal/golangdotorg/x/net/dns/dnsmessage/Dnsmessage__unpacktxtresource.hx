package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackTXTResource(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt, _length:go.GoUInt16):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource; var _1 : go.Error; } {
        var _txts = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), (1 : go.GoInt)).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2462"
        {
            var _n = ((0 : go.GoUInt16) : go.GoUInt16);
            while ((_n < _length : Bool)) {
                var _t:go.GoString = ("" : go.GoString);
                var _err:go.Error = (null : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2465"
                {
                    {
                        var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpacktext._unpackText(_msg, _off);
                        _t = @:tmpset0 __tmp__._0?.__copy__();
                        _off = @:tmpset0 __tmp__._1;
                        _err = @:tmpset0 __tmp__._2;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2466"
                        return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource), _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("text" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2469"
                if (((_length - _n : go.GoUInt16) < ((_t.length : go.GoUInt16) + (1 : go.GoUInt16) : go.GoUInt16) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2470"
                    return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errcalclen._errCalcLen };
                };
                _n = (_n + (((_t.length : go.GoUInt16) + (1 : go.GoUInt16) : go.GoUInt16)) : go.GoUInt16);
                _txts = (_txts.__append__(_t?.__copy__()) : go.Slice<go.GoString>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2475"
        return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource(_txts) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource), _1 : (null : go.Error) };
    }
