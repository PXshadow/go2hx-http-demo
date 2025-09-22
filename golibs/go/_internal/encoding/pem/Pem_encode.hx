package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
function encode(_out:go._internal.io.Io_writer.Writer, _b:go.Ref<go._internal.encoding.pem.Pem_block.Block>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L242"
        if ((@:checkr _b ?? throw "null pointer dereference").headers != null) for (_k => _ in (@:checkr _b ?? throw "null pointer dereference").headers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L243"
            if (go._internal.strings.Strings_contains.contains(_k?.__copy__(), (":" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L244"
                return go._internal.errors.Errors_new_.new_(("pem: cannot encode a header key that contains a colon" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L251"
        {
            var __tmp__ = _out.write((go._internal.encoding.pem.Pem__pemstart._pemStart.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L252"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L254"
        {
            var __tmp__ = _out.write((((@:checkr _b ?? throw "null pointer dereference").type + ("-----\n" : go.GoString)?.__copy__() : go.GoString) : go.Slice<go.GoUInt8>)), __1:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L255"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L258"
        if ((((@:checkr _b ?? throw "null pointer dereference").headers.length) > (0 : go.GoInt) : Bool)) {
            {};
            var _h = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), ((@:checkr _b ?? throw "null pointer dereference").headers.length)).__setString__() : go.Slice<go.GoString>);
            var _hasProcType = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L262"
            if ((@:checkr _b ?? throw "null pointer dereference").headers != null) for (_k => _ in (@:checkr _b ?? throw "null pointer dereference").headers) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L263"
                if (_k == (("Proc-Type" : go.GoString))) {
                    _hasProcType = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L265"
                    continue;
                };
                _h = (_h.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L271"
            if (_hasProcType) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L272"
                {
                    var _err = (go._internal.encoding.pem.Pem__writeheader._writeHeader(_out, ("Proc-Type" : go.GoString), ((@:checkr _b ?? throw "null pointer dereference").headers[("Proc-Type" : go.GoString)] ?? ("" : go.GoString))?.__copy__()) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L273"
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L277"
            go._internal.sort.Sort_strings.strings(_h);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L278"
            if (_h != null) for (__2 => _k in _h) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L279"
                {
                    var _err = (go._internal.encoding.pem.Pem__writeheader._writeHeader(_out, _k?.__copy__(), ((@:checkr _b ?? throw "null pointer dereference").headers[_k] ?? ("" : go.GoString))?.__copy__()) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L280"
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L283"
            {
                var __tmp__ = _out.write(go._internal.encoding.pem.Pem__nl._nl), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L284"
                    return _err;
                };
            };
        };
        var _breaker:go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker = ({} : go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker);
        _breaker._out = _out;
        var _b64 = (go._internal.encoding.base64.Base64_newencoder.newEncoder(go._internal.encoding.base64.Base64_stdencoding.stdEncoding, go.Go.asInterface((go.Go.setRef(_breaker, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotpemdotpem_t_linebreakerdott_linebreaker.__type__godot_internaldotencodingdotpemdotPem_t_linebreakerdotT_lineBreaker })) : go.Ref<go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotpemdotpem_t_linebreakerdott_linebreaker.__type__godot_internaldotencodingdotpemdotPem_t_linebreakerdotT_lineBreaker }))) : go._internal.io.Io_writecloser.WriteCloser);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L292"
        {
            var __tmp__ = _b64.write((@:checkr _b ?? throw "null pointer dereference").bytes), __2:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L293"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L295"
        _b64.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L296"
        _breaker.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L298"
        {
            var __tmp__ = _out.write((go._internal.encoding.pem.Pem__pemend._pemEnd.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L299"
                return _err;
            };
        };
        var __tmp__ = _out.write((((@:checkr _b ?? throw "null pointer dereference").type + ("-----\n" : go.GoString)?.__copy__() : go.GoString) : go.Slice<go.GoUInt8>)), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L302"
        return _err;
    }
