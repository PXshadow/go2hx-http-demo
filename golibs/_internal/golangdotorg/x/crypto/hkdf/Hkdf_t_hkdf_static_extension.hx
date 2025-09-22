package _internal.golangdotorg.x.crypto.hkdf;
import go._internal.crypto.hmac.Hmac;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.crypto.hkdf.Hkdf.T_hkdf_asInterface) class T_hkdf_static_extension {
    @:keep
    @:tdfield
    static public function read( _f:go.Ref<_internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf.T_hkdf>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _f:go.Ref<_internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf.T_hkdf> = _f;
        var _need = (_p.length : go.GoInt);
        var _remains = (((@:checkr _f ?? throw "null pointer dereference")._buf.length) + (((((255 : go.GoUInt8) - (@:checkr _f ?? throw "null pointer dereference")._counter : go.GoUInt8) + (1 : go.GoUInt8) : go.GoUInt8) : go.GoInt) * (@:checkr _f ?? throw "null pointer dereference")._size : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L50"
        if ((_remains < _need : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L51"
            return { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("hkdf: entropy limit reached" : go.GoString)) };
        };
        var _n = (_p.__copyTo__((@:checkr _f ?? throw "null pointer dereference")._buf) : go.GoInt);
        _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L58"
        while (((_p.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L59"
            (@:checkr _f ?? throw "null pointer dereference")._expander.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L60"
            (@:checkr _f ?? throw "null pointer dereference")._expander.write((@:checkr _f ?? throw "null pointer dereference")._prev);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L61"
            (@:checkr _f ?? throw "null pointer dereference")._expander.write((@:checkr _f ?? throw "null pointer dereference")._info);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L62"
            (@:checkr _f ?? throw "null pointer dereference")._expander.write((new go.Slice<go.GoUInt8>(1, 1, ...[(@:checkr _f ?? throw "null pointer dereference")._counter]).__setNumber32__() : go.Slice<go.GoUInt8>));
            (@:checkr _f ?? throw "null pointer dereference")._prev = (@:checkr _f ?? throw "null pointer dereference")._expander.sum(((@:checkr _f ?? throw "null pointer dereference")._prev.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L64"
            (@:checkr _f ?? throw "null pointer dereference")._counter++;
            (@:checkr _f ?? throw "null pointer dereference")._buf = (@:checkr _f ?? throw "null pointer dereference")._prev;
            _n = _p.__copyTo__((@:checkr _f ?? throw "null pointer dereference")._buf);
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _f ?? throw "null pointer dereference")._buf = ((@:checkr _f ?? throw "null pointer dereference")._buf.__slice__(_n) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L74"
        return { _0 : _need, _1 : (null : go.Error) };
    }
}
