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
@:keep @:allow(go._internal.net.Net.Resolver_asInterface) class Resolver_static_extension {
    @:keep
    @:tdfield
    static public function _lookup( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString, _qtype:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_, _conf:go.Ref<go._internal.net.Net_t_dnsconfig.T_dnsConfig>):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser; var _1 : go.GoString; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake_js.go#L35"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function _lookupAddr( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _addr:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _ptrs = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L51"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _ptrs = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupTXT( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _txts = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L47"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _txts = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupNS( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _nss = (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L43"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _nss = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupMX( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _mxs = (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L39"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _mxs = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupSRV( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _service:go.GoString, _proto:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _cname = ("" : go.GoString), _srvs = (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L35"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _cname = __tmp__._0;
            _srvs = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupCNAME( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _cname = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L31"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _cname = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupPort( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _service:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _port = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L27"
        return go._internal.net.Net__golookupport._goLookupPort(_network?.__copy__(), _service?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _lookupIP( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _addrs = (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L23"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _addrs = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupHost( _:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _host:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.net.Net_resolver.Resolver> = _;
        var _addrs = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup_fake.go#L19"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _addrs = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _goLookupTXT( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookup(_ctx, _name?.__copy__(), (16 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_), null), _p:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser = __tmp__._0, _server:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L846"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L847"
            return { _0 : (null : go.Slice<go.GoString>), _1 : _err };
        };
        var _txts:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L850"
        while (true) {
            var __tmp__ = _p.answerHeader(), _h:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L852"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errsectiondone.errSectionDone;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L853"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L855"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L856"
                return { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L862"
            if (_h.type != ((16 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L863"
                {
                    var _err = (_p.skipAnswer() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L864"
                        return { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L870"
                continue;
            };
            var __tmp__ = _p.tXTResource(), _txt:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L873"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L874"
                return { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
            };
            var _n = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L884"
            if (_txt.tXT != null) for (__3 => _s in _txt.tXT) {
                _n = (_n + ((_s.length)) : go.GoInt);
            };
            var _txtJoin = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _n).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L888"
            if (_txt.tXT != null) for (__4 => _s in _txt.tXT) {
                _txtJoin = (_txtJoin.__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L891"
            if ((_txts.length) == ((0 : go.GoInt))) {
                _txts = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), (1 : go.GoInt)).__setString__() : go.Slice<go.GoString>);
            };
            _txts = (_txts.__append__((_txtJoin : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L896"
        return { _0 : _txts, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _goLookupNS( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookup(_ctx, _name?.__copy__(), (2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_), null), _p:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser = __tmp__._0, _server:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L804"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L805"
            return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _1 : _err };
        };
        var _nss:go.Slice<go.Ref<go._internal.net.Net_ns.NS>> = (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L808"
        while (true) {
            var __tmp__ = _p.answerHeader(), _h:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L810"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errsectiondone.errSectionDone;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L811"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L813"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L814"
                return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L820"
            if (_h.type != ((2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L821"
                {
                    var _err = (_p.skipAnswer() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L822"
                        return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L828"
                continue;
            };
            var __tmp__ = _p.nSResource(), _ns:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_nsresource.NSResource = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L831"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L832"
                return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
            };
            _nss = (_nss.__append__((go.Go.setRef(({ host : (_ns.nS.string() : go.GoString)?.__copy__() } : go._internal.net.Net_ns.NS), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_nsdotns.__type__godot_internaldotnetdotNet_nsdotNS })) : go.Ref<go._internal.net.Net_ns.NS>)) : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L840"
        return { _0 : _nss, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _goLookupMX( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookup(_ctx, _name?.__copy__(), (15 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_), null), _p:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser = __tmp__._0, _server:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L760"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L761"
            return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _1 : _err };
        };
        var _mxs:go.Slice<go.Ref<go._internal.net.Net_mx.MX>> = (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L764"
        while (true) {
            var __tmp__ = _p.answerHeader(), _h:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L766"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errsectiondone.errSectionDone;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L767"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L769"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L770"
                return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L776"
            if (_h.type != ((15 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L777"
                {
                    var _err = (_p.skipAnswer() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L778"
                        return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L784"
                continue;
            };
            var __tmp__ = _p.mXResource(), _mx:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L787"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L788"
                return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
            };
            _mxs = (_mxs.__append__((go.Go.setRef(({ host : (_mx.mX.string() : go.GoString)?.__copy__(), pref : _mx.pref } : go._internal.net.Net_mx.MX), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_mxdotmx.__type__godot_internaldotnetdotNet_mxdotMX })) : go.Ref<go._internal.net.Net_mx.MX>)) : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L797"
        (_mxs : go._internal.net.Net_t_bypref.T_byPref)._sort();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L798"
        return { _0 : _mxs, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _goLookupSRV( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _service:go.GoString, _proto:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var _target = ("" : go.GoString), _srvs = (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L708"
        if (((_service == (go.Go.str() : go.GoString)) && (_proto == (go.Go.str() : go.GoString)) : Bool)) {
            _target = _name?.__copy__();
        } else {
            _target = (((((("_" : go.GoString) + _service?.__copy__() : go.GoString) + ("._" : go.GoString)?.__copy__() : go.GoString) + _proto?.__copy__() : go.GoString) + ("." : go.GoString)?.__copy__() : go.GoString) + _name?.__copy__() : go.GoString)?.__copy__();
        };
        var __tmp__ = _r._lookup(_ctx, _target?.__copy__(), (33 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_), null), _p:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser = __tmp__._0, _server:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L714"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L715"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : _err };
                _target = __tmp__._0;
                _srvs = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _cname:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L718"
        while (true) {
            var __tmp__ = _p.answerHeader(), _h:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L720"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errsectiondone.errSectionDone;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L721"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L723"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L724"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                    _target = __tmp__._0;
                    _srvs = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L730"
            if (_h.type != ((33 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L731"
                {
                    var _err = (_p.skipAnswer() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L732"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                            _target = __tmp__._0;
                            _srvs = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L738"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L740"
            if (((_cname.length_ == (0 : go.GoUInt8)) && (_h.name.length_ != (0 : go.GoUInt8)) : Bool)) {
                _cname = _h.name?.__copy__();
            };
            var __tmp__ = _p.sRVResource(), _srv:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_srvresource.SRVResource = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L744"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L745"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : go.Go.asInterface((go.Go.setRef(({ err : ("cannot unmarshal DNS message" : go.GoString), name : _name?.__copy__(), server : _server?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                    _target = __tmp__._0;
                    _srvs = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            _srvs = (_srvs.__append__((go.Go.setRef(({ target : (_srv.target.string() : go.GoString)?.__copy__(), port : _srv.port, priority : _srv.priority, weight : _srv.weight } : go._internal.net.Net_srv.SRV), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_srvdotsrv.__type__godot_internaldotnetdotNet_srvdotSRV })) : go.Ref<go._internal.net.Net_srv.SRV>)) : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L753"
        (_srvs : go._internal.net.Net_t_bypriorityweight.T_byPriorityWeight)._sort();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L754"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } = { _0 : (_cname.string() : go.GoString)?.__copy__(), _1 : _srvs, _2 : (null : go.Error) };
            _target = __tmp__._0;
            _srvs = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _dial( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _server:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var _c:go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L686"
        if ((({
            final value = _r;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _r ?? throw "null pointer dereference").dial != null) : Bool)) {
            {
                var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").dial(_ctx, _network?.__copy__(), _server?.__copy__());
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        } else {
            var _d:go._internal.net.Net_dialer.Dialer = ({} : go._internal.net.Net_dialer.Dialer);
            {
                var __tmp__ = _d.dialContext(_ctx, _network?.__copy__(), _server?.__copy__());
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L692"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L693"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go._internal.net.Net__maperr._mapErr(_err) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L695"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupAddr( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _addr:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookupAddr(_ctx, _addr?.__copy__()), _names:go.Slice<go.GoString> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L655"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L656"
            return { _0 : (null : go.Slice<go.GoString>), _1 : _err };
        };
        var _filteredNames = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), (_names.length)).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L659"
        if (_names != null) for (__3 => _name in _names) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L660"
            if (go._internal.net.Net__isdomainname._isDomainName(_name?.__copy__())) {
                _filteredNames = (_filteredNames.__append__(_name?.__copy__()) : go.Slice<go.GoString>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L664"
        if ((_names.length) != ((_filteredNames.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L665"
            return { _0 : _filteredNames, _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errmalformeddnsrecordsdetail._errMalformedDNSRecordsDetail?.__copy__(), name : _addr?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L667"
        return { _0 : _filteredNames, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupTXT( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L628"
        return _r._lookupTXT(_ctx, _name?.__copy__());
    }
    @:keep
    @:tdfield
    static public function lookupNS( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookupNS(_ctx, _name?.__copy__()), _records:go.Slice<go.Ref<go._internal.net.Net_ns.NS>> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L599"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L600"
            return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>), _1 : _err };
        };
        var _filteredNS = (new go.Slice<go.Ref<go._internal.net.Net_ns.NS>>((0 : go.GoInt).toBasic(), (_records.length)) : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L603"
        if (_records != null) for (__3 => _ns in _records) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L604"
            if (({
                final value = _ns;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L605"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L607"
            if (!go._internal.net.Net__isdomainname._isDomainName((@:checkr _ns ?? throw "null pointer dereference").host?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L608"
                continue;
            };
            _filteredNS = (_filteredNS.__append__(_ns) : go.Slice<go.Ref<go._internal.net.Net_ns.NS>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L612"
        if ((_records.length) != ((_filteredNS.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L613"
            return { _0 : _filteredNS, _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errmalformeddnsrecordsdetail._errMalformedDNSRecordsDetail?.__copy__(), name : _name?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L615"
        return { _0 : _filteredNS, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupMX( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString):{ var _0 : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookupMX(_ctx, _name?.__copy__()), _records:go.Slice<go.Ref<go._internal.net.Net_mx.MX>> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L559"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L560"
            return { _0 : (null : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>), _1 : _err };
        };
        var _filteredMX = (new go.Slice<go.Ref<go._internal.net.Net_mx.MX>>((0 : go.GoInt).toBasic(), (_records.length)) : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L563"
        if (_records != null) for (__3 => _mx in _records) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L564"
            if (({
                final value = _mx;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L565"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L567"
            if (!go._internal.net.Net__isdomainname._isDomainName((@:checkr _mx ?? throw "null pointer dereference").host?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L568"
                continue;
            };
            _filteredMX = (_filteredMX.__append__(_mx) : go.Slice<go.Ref<go._internal.net.Net_mx.MX>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L572"
        if ((_records.length) != ((_filteredMX.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L573"
            return { _0 : _filteredMX, _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errmalformeddnsrecordsdetail._errMalformedDNSRecordsDetail?.__copy__(), name : _name?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L575"
        return { _0 : _filteredMX, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupSRV( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _service:go.GoString, _proto:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookupSRV(_ctx, _service?.__copy__(), _proto?.__copy__(), _name?.__copy__()), _cname:go.GoString = __tmp__._0, _addrs:go.Slice<go.Ref<go._internal.net.Net_srv.SRV>> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L516"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L517"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L519"
        if (((_cname != (go.Go.str() : go.GoString)) && !go._internal.net.Net__isdomainname._isDomainName(_cname?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L520"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>), _2 : go.Go.asInterface((go.Go.setRef(({ err : ("SRV header name is invalid" : go.GoString), name : _name?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        var _filteredAddrs = (new go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>((0 : go.GoInt).toBasic(), (_addrs.length)) : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L523"
        if (_addrs != null) for (__3 => _addr in _addrs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L524"
            if (({
                final value = _addr;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L525"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L527"
            if (!go._internal.net.Net__isdomainname._isDomainName((@:checkr _addr ?? throw "null pointer dereference").target?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L528"
                continue;
            };
            _filteredAddrs = (_filteredAddrs.__append__(_addr) : go.Slice<go.Ref<go._internal.net.Net_srv.SRV>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L532"
        if ((_addrs.length) != ((_filteredAddrs.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L533"
            return { _0 : _cname?.__copy__(), _1 : _filteredAddrs, _2 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errmalformeddnsrecordsdetail._errMalformedDNSRecordsDetail?.__copy__(), name : _name?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L535"
        return { _0 : _cname?.__copy__(), _1 : _filteredAddrs, _2 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupCNAME( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _host:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r._lookupCNAME(_ctx, _host?.__copy__()), _cname:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L473"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L474"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L476"
        if (!go._internal.net.Net__isdomainname._isDomainName(_cname?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L477"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errmalformeddnsrecordsdetail._errMalformedDNSRecordsDetail?.__copy__(), name : _host?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L479"
        return { _0 : _cname?.__copy__(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupPort( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _service:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var _port = (0 : go.GoInt), _err = (null : go.Error);
        var __tmp__ = go._internal.net.Net__parseport._parsePort(_service?.__copy__()), _port:go.GoInt = __tmp__._0, _needsLookup:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L419"
        if (_needsLookup) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L420"
            {
                final __value__ = _network;
                if (__value__ == (("tcp" : go.GoString)) || __value__ == (("tcp4" : go.GoString)) || __value__ == (("tcp6" : go.GoString)) || __value__ == (("udp" : go.GoString)) || __value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {} else if (__value__ == ((go.Go.str() : go.GoString))) {
                    _network = ("ip" : go.GoString);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L425"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("unknown network" : go.GoString), addr : _network?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
                        _port = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            {
                var __tmp__ = _r._lookupPort(_ctx, _network?.__copy__(), _service?.__copy__());
                _port = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L428"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L429"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                    _port = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L432"
        if ((((0 : go.GoInt) > _port : Bool) || (_port > (65535 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L433"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid port" : go.GoString), addr : _service?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
                _port = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L435"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _port, _1 : (null : go.Error) };
            _port = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupIPAddr( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L296"
        if (_host == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L297"
            return { _0 : (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errnosuchhost._errNoSuchHost.error()?.__copy__(), name : _host?.__copy__(), isNotFound : true } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L299"
        {
            var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr(_host?.__copy__()), _ip:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L300"
                return { _0 : (new go.Slice<go._internal.net.Net_ipaddr.IPAddr>(1, 1, ...[({ iP : (_ip.asSlice() : go._internal.net.Net_ip.IP).to16(), zone : _ip.zone()?.__copy__() } : go._internal.net.Net_ipaddr.IPAddr)].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.net.Net_ipaddr.IPAddr)])) : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : (null : go.Error) };
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_ctx.value(new go.AnyInterface(go.Go.asInterface((new go._internal.internal.nettrace.Nettrace_tracekey.TraceKey() : go._internal.internal.nettrace.Nettrace_tracekey.TraceKey), _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracekeydottracekey.__type__godot_internaldotinternaldotnettracedotNettrace_tracekeydotTraceKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracekeydottracekey.__type__godot_internaldotinternaldotnettracedotNettrace_tracekeydotTraceKey))), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracedottrace.__type__godot_internaldotinternaldotnettracedotNettrace_tracedotTrace })) : go.Ref<go._internal.internal.nettrace.Nettrace_trace.Trace>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.internal.nettrace.Nettrace_trace.Trace>), _1 : false };
        }, _trace = __tmp__._0, __3 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L303"
        if ((({
            final value = _trace;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _trace ?? throw "null pointer dereference").dNSStart != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L304"
            (@:checkr _trace ?? throw "null pointer dereference").dNSStart(_host?.__copy__());
        };
        var _resolverFunc = (_r._lookupIP : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L310"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_ctx.value(new go.AnyInterface(go.Go.asInterface((new go._internal.internal.nettrace.Nettrace_lookupipaltresolverkey.LookupIPAltResolverKey() : go._internal.internal.nettrace.Nettrace_lookupipaltresolverkey.LookupIPAltResolverKey), _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_lookupipaltresolverkeydotlookupipaltresolverkey.__type__godot_internaldotinternaldotnettracedotNettrace_lookupipaltresolverkeydotLookupIPAltResolverKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_lookupipaltresolverkeydotlookupipaltresolverkey.__type__godot_internaldotinternaldotnettracedotNettrace_lookupipaltresolverkeydotLookupIPAltResolverKey))), go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType })) : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; }), _1 : true };
            } catch(__exception__) {
                { _0 : null, _1 : false };
            }, _alt = __tmp__._0, __4 = __tmp__._1;
            if (_alt != null) {
                _resolverFunc = _alt;
            };
        };
        var __tmp__ = go._internal.context.Context_withcancel.withCancel(go._internal.net.Net__withunexpiredvaluespreserved._withUnexpiredValuesPreserved(_ctx)), _lookupGroupCtx:go._internal.context.Context_context.Context = __tmp__._0, _lookupGroupCancel:go._internal.context.Context_cancelfunc.CancelFunc = __tmp__._1;
        var _lookupKey = (((_network + (go.Go.str(0) : go.GoString)?.__copy__() : go.GoString) + _host?.__copy__() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L322"
        go._internal.net.Net__dnswaitgroup._dnsWaitGroup.add((1 : go.GoInt));
        var _ch = _r._getLookupGroup().doChan(_lookupKey?.__copy__(), function():{ var _0 : go.AnyInterface; var _1 : go.Error; } {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L324"
            return ({
                @:explicitConversion final __tmp__ = go._internal.net.Net__testhooklookupip._testHookLookupIP(_lookupGroupCtx, _resolverFunc, _network?.__copy__(), _host?.__copy__());
                { _0 : new go.AnyInterface(__tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }))), _1 : __tmp__._1 };
            });
        });
        var _dnsWaitGroupDone = function(_ch:go.Chan<go._internal.internal.singleflight.Singleflight_result.Result>, _cancelFn:go._internal.context.Context_cancelfunc.CancelFunc):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L328"
            _ch.__get__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L329"
            go._internal.net.Net__dnswaitgroup._dnsWaitGroup.done();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L330"
            _cancelFn();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L332"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = _ctx.done();
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L341"
                                if (_r._getLookupGroup().forgetUnshared(_lookupKey?.__copy__())) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L342"
                                    _lookupGroupCancel();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L343"
                                    {
                                        final __tmp__0 = _ch;
final __tmp__1 = function():Void {};
                                        go.Go.routine(() -> _dnsWaitGroupDone(__tmp__0, __tmp__1));
                                    };
                                } else {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L345"
                                    {
                                        final __tmp__0 = _ch;
final __tmp__1 = _lookupGroupCancel;
                                        go.Go.routine(() -> _dnsWaitGroupDone(__tmp__0, __tmp__1));
                                    };
                                };
                                var _ctxErr = (_ctx.err() : go.Error);
                                var _err = (go.Go.setRef(({ err : go._internal.net.Net__maperr._mapErr(_ctxErr).error()?.__copy__(), name : _host?.__copy__(), isTimeout : ({
                                    final __t__ = _ctxErr;
                                    if (__t__ == null) {
                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                    } else {
                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                    };
                                }) == (({
                                    final __t__ = go._internal.context.Context_deadlineexceeded.deadlineExceeded;
                                    if (__t__ == null) {
                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                    } else {
                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                    };
                                })) } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L353"
                                if ((({
                                    final value = _trace;
                                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                }) && ((@:checkr _trace ?? throw "null pointer dereference").dNSDone != null) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L354"
                                    (@:checkr _trace ?? throw "null pointer dereference").dNSDone((null : go.Slice<go.AnyInterface>), false, go.Go.asInterface(_err, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })));
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L356"
                                return { _0 : (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : go.Go.asInterface(_err, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = _ch;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _r = __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L358"
                                go._internal.net.Net__dnswaitgroup._dnsWaitGroup.done();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L359"
                                _lookupGroupCancel();
                                var _err = (_r.err : go.Error);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L361"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L362"
                                    {
                                        var __tmp__ = @:castTranslate try {
                                            { _0 : (go.Go.typeAssert(({
                                                final __t__ = _err;
                                                if (__t__ == null) {
                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                } else {
                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                };
                                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), _1 : true };
                                        } catch(__exception__) {
                                            { _0 : (null : go.Ref<go._internal.net.Net_dnserror.DNSError>), _1 : false };
                                        }, __5 = __tmp__._0, _ok = __tmp__._1;
                                        if (!_ok) {
                                            var _isTimeout = (false : Bool);
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L364"
                                            if (({
                                                final __t__ = _err;
                                                if (__t__ == null) {
                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                } else {
                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                };
                                            }) == (({
                                                final __t__ = go._internal.context.Context_deadlineexceeded.deadlineExceeded;
                                                if (__t__ == null) {
                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                } else {
                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                };
                                            }))) {
                                                _isTimeout = true;
                                            } else {
                                                var __tmp__ = @:castTranslate try {
                                                    { _0 : (go.Go.typeAssert(({
                                                        final __t__ = _err;
                                                        if (__t__ == null) {
                                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                        } else {
                                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                        };
                                                    }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_timeoutdott_timeout.__type__godot_internaldotnetdotNet_t_timeoutdotT_timeout) : go._internal.net.Net_t_timeout.T_timeout), _1 : true };
                                                } catch(__exception__) {
                                                    { _0 : (null : go._internal.net.Net_t_timeout.T_timeout), _1 : false };
                                                }, _terr = __tmp__._0, _ok = __tmp__._1;
                                                if (_ok) {
                                                    _isTimeout = _terr.timeout();
                                                };
                                            };
                                            _err = go.Go.asInterface((go.Go.setRef(({ err : _err.error()?.__copy__(), name : _host?.__copy__(), isTimeout : _isTimeout } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError }));
                                        };
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L376"
                                if ((({
                                    final value = _trace;
                                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                }) && ((@:checkr _trace ?? throw "null pointer dereference").dNSDone != null) : Bool)) {
                                    var __tmp__ = @:castTranslate try {
                                        { _0 : (go.Go.typeAssert(_r.val, go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : true };
                                    } catch(__exception__) {
                                        { _0 : (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : false };
                                    }, _addrs = __tmp__._0, __5 = __tmp__._1;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L378"
                                    (@:checkr _trace ?? throw "null pointer dereference").dNSDone(go._internal.net.Net__ipaddrseface._ipAddrsEface(_addrs), _r.shared, _err);
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L380"
                                return go._internal.net.Net__lookupipreturn._lookupIPReturn(_r.val, _err, _r.shared);
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
            };
            return { _0 : (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : (null : go.Error) };
        };
    }
    @:keep
    @:tdfield
    static public function lookupNetIP( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _host:go.GoString):{ var _0 : go.Slice<go._internal.net.netip.Netip_addr.Addr>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = _r.lookupIP(_ctx, _network?.__copy__(), _host?.__copy__()), _ips:go.Slice<go._internal.net.Net_ip.IP> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L253"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L254"
            return { _0 : (null : go.Slice<go._internal.net.netip.Netip_addr.Addr>), _1 : _err };
        };
        var _ret = (new go.Slice<go._internal.net.netip.Netip_addr.Addr>((0 : go.GoInt).toBasic(), (_ips.length), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > (_ips.length) ? (0 : go.GoInt).toBasic() : (_ips.length) : go.GoInt).toBasic()) ({} : go._internal.net.netip.Netip_addr.Addr)]) : go.Slice<go._internal.net.netip.Netip_addr.Addr>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L257"
        if (_ips != null) for (__3 => _ip in _ips) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L258"
            {
                var __tmp__ = go._internal.net.netip.Netip_addrfromslice.addrFromSlice(_ip), _a:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    _ret = (_ret.__append__(_a?.__copy__()) : go.Slice<go._internal.net.netip.Netip_addr.Addr>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L262"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupIP( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ip.IP>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = go._internal.net.Net__parsenetwork._parseNetwork(_ctx, _network?.__copy__(), false), _afnet:go.GoString = __tmp__._0, __3:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L219"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L220"
            return { _0 : (null : go.Slice<go._internal.net.Net_ip.IP>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L222"
        {
            final __value__ = _afnet;
            if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L225"
                return { _0 : (null : go.Slice<go._internal.net.Net_ip.IP>), _1 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L228"
        if (_host == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L229"
            return { _0 : (null : go.Slice<go._internal.net.Net_ip.IP>), _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errnosuchhost._errNoSuchHost.error()?.__copy__(), name : _host?.__copy__(), isNotFound : true } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
        };
        var __tmp__ = _r._internetAddrList(_ctx, _afnet?.__copy__(), _host?.__copy__()), _addrs:go._internal.net.Net_t_addrlist.T_addrList = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L232"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L233"
            return { _0 : (null : go.Slice<go._internal.net.Net_ip.IP>), _1 : _err };
        };
        var _ips = (new go.Slice<go._internal.net.Net_ip.IP>((0 : go.GoInt).toBasic(), (_addrs.length)) : go.Slice<go._internal.net.Net_ip.IP>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L237"
        if (_addrs != null) for (__4 => _addr in _addrs) {
            _ips = (_ips.__append__((@:checkr (go.Go.typeAssert(({
                final __t__ = _addr;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) ?? throw "null pointer dereference").iP) : go.Slice<go._internal.net.Net_ip.IP>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L240"
        return { _0 : _ips, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function lookupIPAddr( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L210"
        return _r._lookupIPAddr(_ctx, ("ip" : go.GoString), _host?.__copy__());
    }
    @:keep
    @:tdfield
    static public function lookupHost( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _host:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var _addrs = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L184"
        if (_host == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L185"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errnosuchhost._errNoSuchHost.error()?.__copy__(), name : _host?.__copy__(), isNotFound : true } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                _addrs = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L187"
        {
            var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr(_host?.__copy__()), __3:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L188"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (new go.Slice<go.GoString>(1, 1, ...[_host?.__copy__()]).__setString__() : go.Slice<go.GoString>), _1 : (null : go.Error) };
                    _addrs = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L190"
        return _r._lookupHost(_ctx, _host?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _getLookupGroup( _r:go.Ref<go._internal.net.Net_resolver.Resolver>):go.Ref<go._internal.internal.singleflight.Singleflight_group.Group> {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L165"
        if (({
            final value = _r;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L166"
            return (go.Go.setRef((@:checkr go._internal.net.Net_defaultresolver.defaultResolver ?? throw "null pointer dereference")._lookupGroup, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotsingleflightdotsingleflight_groupdotgroup.__type__godot_internaldotinternaldotsingleflightdotSingleflight_groupdotGroup })) : go.Ref<go._internal.internal.singleflight.Singleflight_group.Group>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L168"
        return (go.Go.setRef((@:checkr _r ?? throw "null pointer dereference")._lookupGroup, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotsingleflightdotsingleflight_groupdotgroup.__type__godot_internaldotinternaldotsingleflightdotSingleflight_groupdotGroup })) : go.Ref<go._internal.internal.singleflight.Singleflight_group.Group>);
    }
    @:keep
    @:tdfield
    static public function _strictErrors( _r:go.Ref<go._internal.net.Net_resolver.Resolver>):Bool {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L162"
        return (({
            final value = _r;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr _r ?? throw "null pointer dereference").strictErrors : Bool);
    }
    @:keep
    @:tdfield
    static public function _preferGo( _r:go.Ref<go._internal.net.Net_resolver.Resolver>):Bool {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L161"
        return (({
            final value = _r;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr _r ?? throw "null pointer dereference").preferGo : Bool);
    }
    @:keep
    @:tdfield
    static public function _internetAddrList( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _net:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_t_addrlist.T_addrList; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var _err:go.Error = (null : go.Error), _host:go.GoString = ("" : go.GoString), _port:go.GoString = ("" : go.GoString), _portnum:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L254"
        {
            final __value__ = _net;
            if (__value__ == (("tcp" : go.GoString)) || __value__ == (("tcp4" : go.GoString)) || __value__ == (("tcp6" : go.GoString)) || __value__ == (("udp" : go.GoString)) || __value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L256"
                if (_addr != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L257"
                    {
                        {
                            var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_addr?.__copy__());
                            _host = @:tmpset0 __tmp__._0?.__copy__();
                            _port = @:tmpset0 __tmp__._1?.__copy__();
                            _err = @:tmpset0 __tmp__._2;
                        };
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L258"
                            return { _0 : null, _1 : _err };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L260"
                    {
                        {
                            var __tmp__ = _r.lookupPort(_ctx, _net?.__copy__(), _port?.__copy__());
                            _portnum = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L261"
                            return { _0 : null, _1 : _err };
                        };
                    };
                };
            } else if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L265"
                if (_addr != ((go.Go.str() : go.GoString))) {
                    _host = _addr?.__copy__();
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L269"
                return { _0 : null, _1 : go.Go.asInterface((_net : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
        var _inetaddr = (function(_ip:go._internal.net.Net_ipaddr.IPAddr):go._internal.net.Net_addr.Addr {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L272"
            {
                final __value__ = _net;
                if (__value__ == (("tcp" : go.GoString)) || __value__ == (("tcp4" : go.GoString)) || __value__ == (("tcp6" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L274"
                    return go.Go.asInterface((go.Go.setRef(({ iP : _ip.iP, port : _portnum, zone : _ip.zone?.__copy__() } : go._internal.net.Net_tcpaddr.TCPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }));
                } else if (__value__ == (("udp" : go.GoString)) || __value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L276"
                    return go.Go.asInterface((go.Go.setRef(({ iP : _ip.iP, port : _portnum, zone : _ip.zone?.__copy__() } : go._internal.net.Net_udpaddr.UDPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }));
                } else if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L278"
                    return go.Go.asInterface((go.Go.setRef(({ iP : _ip.iP, zone : _ip.zone?.__copy__() } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L280"
                    throw new go.AnyInterface((("unexpected network: " : go.GoString) + _net?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
        } : go._internal.net.Net_ipaddr.IPAddr -> go._internal.net.Net_addr.Addr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L283"
        if (_host == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L284"
            return { _0 : (new go.Slice<go._internal.net.Net_addr.Addr>(1, 1, ...[_inetaddr((new go._internal.net.Net_ipaddr.IPAddr() : go._internal.net.Net_ipaddr.IPAddr))]) : go._internal.net.Net_t_addrlist.T_addrList), _1 : (null : go.Error) };
        };
        var __tmp__ = _r._lookupIPAddr(_ctx, _net?.__copy__(), _host?.__copy__()), _ips:go.Slice<go._internal.net.Net_ipaddr.IPAddr> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L289"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L290"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L296"
        if (((_ips.length == (1 : go.GoInt)) && _ips[(0 : go.GoInt)].iP.equal(go._internal.net.Net_ipv6unspecified.iPv6unspecified) : Bool)) {
            _ips = (_ips.__append__(({ iP : go._internal.net.Net_ipv4zero.iPv4zero } : go._internal.net.Net_ipaddr.IPAddr)) : go.Slice<go._internal.net.Net_ipaddr.IPAddr>);
        };
        var _filter:go._internal.net.Net_ipaddr.IPAddr -> Bool = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L301"
        if (((_net != (go.Go.str() : go.GoString)) && (_net[((_net.length) - (1 : go.GoInt) : go.GoInt)] == (52 : go.GoUInt8)) : Bool)) {
            _filter = go._internal.net.Net__ipv4only._ipv4only;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L304"
        if (((_net != (go.Go.str() : go.GoString)) && (_net[((_net.length) - (1 : go.GoInt) : go.GoInt)] == (54 : go.GoUInt8)) : Bool)) {
            _filter = go._internal.net.Net__ipv6only._ipv6only;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L307"
        return go._internal.net.Net__filteraddrlist._filterAddrList(_filter, _ips, _inetaddr, _host?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _resolveAddrList( _r:go.Ref<go._internal.net.Net_resolver.Resolver>, _ctx:go._internal.context.Context_context.Context, _op:go.GoString, _network:go.GoString, _addr:go.GoString, _hint:go._internal.net.Net_addr.Addr):{ var _0 : go._internal.net.Net_t_addrlist.T_addrList; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.Net_resolver.Resolver> = _r;
        var __tmp__ = go._internal.net.Net__parsenetwork._parseNetwork(_ctx, _network?.__copy__(), true), _afnet:go.GoString = __tmp__._0, __3:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L265"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L266"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L268"
        if (((_op == ("dial" : go.GoString)) && (_addr == (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L269"
            return { _0 : null, _1 : go._internal.net.Net__errmissingaddress._errMissingAddress };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L271"
        {
            final __value__ = _afnet;
            if (__value__ == (("unix" : go.GoString)) || __value__ == (("unixgram" : go.GoString)) || __value__ == (("unixpacket" : go.GoString))) {
                var __tmp__ = go._internal.net.Net_resolveunixaddr.resolveUnixAddr(_afnet?.__copy__(), _addr?.__copy__()), _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L274"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L275"
                    return { _0 : null, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L277"
                if (((_op == (("dial" : go.GoString)) && _hint != null : Bool) && (_addr.network() != _hint.network()) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L278"
                    return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ err : ("mismatched local address type" : go.GoString), addr : (_hint.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L280"
                return { _0 : (new go.Slice<go._internal.net.Net_addr.Addr>(1, 1, ...[go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }))]) : go._internal.net.Net_t_addrlist.T_addrList), _1 : (null : go.Error) };
            };
        };
        var __tmp__ = _r._internetAddrList(_ctx, _afnet?.__copy__(), _addr?.__copy__()), _addrs:go._internal.net.Net_t_addrlist.T_addrList = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L283"
        if (((_err != null || _op != (("dial" : go.GoString)) : Bool) || (_hint == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L284"
            return { _0 : _addrs, _1 : _err };
        };
        var _tcp:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>), _udp:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _ip:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), _wildcard:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L292"
        {
            final __type__ = _hint;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }))) {
                var _hint:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__().value);
                _tcp = _hint;
                _wildcard = _tcp._isWildcard();
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }))) {
                var _hint:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__().value);
                _udp = _hint;
                _wildcard = _udp._isWildcard();
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }))) {
                var _hint:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__().value);
                _ip = _hint;
                _wildcard = _ip._isWildcard();
            };
        };
        var _naddrs = (_addrs.__slice__(0, (0 : go.GoInt)) : go._internal.net.Net_t_addrlist.T_addrList);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L304"
        if (_addrs != null) for (__4 => _addr in _addrs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L305"
            if (_addr.network() != (_hint.network())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L306"
                return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ err : ("mismatched local address type" : go.GoString), addr : (_hint.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L308"
            {
                final __type__ = _addr;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }))) {
                    var _addr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L310"
                    if (((!_wildcard && !_addr._isWildcard() : Bool) && !(@:checkr _addr ?? throw "null pointer dereference").iP._matchAddrFamily((@:checkr _tcp ?? throw "null pointer dereference").iP) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L311"
                        continue;
                    };
                    _naddrs = (_naddrs.__append__(go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }))) : go._internal.net.Net_t_addrlist.T_addrList);
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }))) {
                    var _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L315"
                    if (((!_wildcard && !_addr._isWildcard() : Bool) && !(@:checkr _addr ?? throw "null pointer dereference").iP._matchAddrFamily((@:checkr _udp ?? throw "null pointer dereference").iP) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L316"
                        continue;
                    };
                    _naddrs = (_naddrs.__append__(go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }))) : go._internal.net.Net_t_addrlist.T_addrList);
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }))) {
                    var _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L320"
                    if (((!_wildcard && !_addr._isWildcard() : Bool) && !(@:checkr _addr ?? throw "null pointer dereference").iP._matchAddrFamily((@:checkr _ip ?? throw "null pointer dereference").iP) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L321"
                        continue;
                    };
                    _naddrs = (_naddrs.__append__(go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }))) : go._internal.net.Net_t_addrlist.T_addrList);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L326"
        if ((_naddrs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L327"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errnosuitableaddress._errNoSuitableAddress.error()?.__copy__(), addr : (_hint.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L329"
        return { _0 : _naddrs, _1 : (null : go.Error) };
    }
}
