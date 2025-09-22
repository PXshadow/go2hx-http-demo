package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
@:keep @:allow(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305.T_macGeneric_asInterface) class T_macGeneric_static_extension {
    @:keep
    @:tdfield
    static public function sum( _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric>, _out:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric> = _h;
        var _state = ((@:checkr _h ?? throw "null pointer dereference")._macState?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L88"
        if (((@:checkr _h ?? throw "null pointer dereference")._offset > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L89"
            _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__updategeneric._updateGeneric((go.Go.setRef(_state, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macstatedott_macstate.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macstatedotT_macState })) : go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>), ((@:checkr _h ?? throw "null pointer dereference")._buffer.__slice__(0, (@:checkr _h ?? throw "null pointer dereference")._offset) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L91"
        _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__finalize._finalize(_out, (go.Go.setRef(_state._h, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 3) })) : go.Ref<go.GoArray<go.GoUInt64>>), (go.Go.setRef(_state._s, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 2) })) : go.Ref<go.GoArray<go.GoUInt64>>));
    }
    @:keep
    @:tdfield
    static public function write( _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric> = _h;
        var _nn = (_p.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L63"
        if (((@:checkr _h ?? throw "null pointer dereference")._offset > (0 : go.GoInt) : Bool)) {
            var _n = (((@:checkr _h ?? throw "null pointer dereference")._buffer.__slice__((@:checkr _h ?? throw "null pointer dereference")._offset) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L65"
            if ((((@:checkr _h ?? throw "null pointer dereference")._offset + _n : go.GoInt) < (16 : go.GoInt) : Bool)) {
                (@:checkr _h ?? throw "null pointer dereference")._offset = ((@:checkr _h ?? throw "null pointer dereference")._offset + (_n) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L67"
                return { _0 : _nn, _1 : (null : go.Error) };
            };
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
            (@:checkr _h ?? throw "null pointer dereference")._offset = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L71"
            _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__updategeneric._updateGeneric((go.Go.setRef((@:checkr _h ?? throw "null pointer dereference")._macState, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macstatedott_macstate.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macstatedotT_macState })) : go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>), ((@:checkr _h ?? throw "null pointer dereference")._buffer.__slice__(0) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L73"
        {
            var _n = ((_p.length) - (((_p.length) % (16 : go.GoInt) : go.GoInt)) : go.GoInt);
            if ((_n > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L74"
                _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__updategeneric._updateGeneric((go.Go.setRef((@:checkr _h ?? throw "null pointer dereference")._macState, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macstatedott_macstate.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macstatedotT_macState })) : go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>), (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
                _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L77"
        if (((_p.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _h ?? throw "null pointer dereference")._offset = ((@:checkr _h ?? throw "null pointer dereference")._offset + (((@:checkr _h ?? throw "null pointer dereference")._buffer.__slice__((@:checkr _h ?? throw "null pointer dereference")._offset) : go.Slice<go.GoUInt8>).__copyTo__(_p)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L80"
        return { _0 : _nn, _1 : (null : go.Error) };
    }
}
