package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.encoding.pem.Pem.T_lineBreaker_asInterface) class T_lineBreaker_static_extension {
    @:keep
    @:tdfield
    static public function close( _l:go.Ref<go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker>):go.Error {
        @:recv var _l:go.Ref<go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker> = _l;
        var _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L223"
        if (((@:checkr _l ?? throw "null pointer dereference")._used > (0 : go.GoInt) : Bool)) {
            {
                var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._out.write(((@:checkr _l ?? throw "null pointer dereference")._line.__slice__((0 : go.GoInt), (@:checkr _l ?? throw "null pointer dereference")._used) : go.Slice<go.GoUInt8>));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L225"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L226"
                return _err;
            };
            {
                var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._out.write(go._internal.encoding.pem.Pem__nl._nl);
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L231"
        return _err;
    }
    @:keep
    @:tdfield
    static public function write( _l:go.Ref<go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.encoding.pem.Pem_t_linebreaker.T_lineBreaker> = _l;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L196"
        if ((((@:checkr _l ?? throw "null pointer dereference")._used + (_b.length) : go.GoInt) < (64 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L197"
            ((@:checkr _l ?? throw "null pointer dereference")._line.__slice__((@:checkr _l ?? throw "null pointer dereference")._used) : go.Slice<go.GoUInt8>).__copyTo__(_b);
            (@:checkr _l ?? throw "null pointer dereference")._used = ((@:checkr _l ?? throw "null pointer dereference")._used + ((_b.length)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L199"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_b.length), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        {
            var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._out.write(((@:checkr _l ?? throw "null pointer dereference")._line.__slice__((0 : go.GoInt), (@:checkr _l ?? throw "null pointer dereference")._used) : go.Slice<go.GoUInt8>));
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L203"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L204"
            return { _0 : _n, _1 : _err };
        };
        var _excess = ((64 : go.GoInt) - (@:checkr _l ?? throw "null pointer dereference")._used : go.GoInt);
        (@:checkr _l ?? throw "null pointer dereference")._used = (0 : go.GoInt);
        {
            var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._out.write((_b.__slice__((0 : go.GoInt), _excess) : go.Slice<go.GoUInt8>));
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L210"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L211"
            return { _0 : _n, _1 : _err };
        };
        {
            var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._out.write(go._internal.encoding.pem.Pem__nl._nl);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L215"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L216"
            return { _0 : _n, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L219"
        return _l.write((_b.__slice__(_excess) : go.Slice<go.GoUInt8>));
    }
}
