package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.edwards25519.Edwards25519.Scalar_asInterface) class Scalar_static_extension {
    @:keep
    @:tdfield
    static public function _signedRadix16( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.GoArray<go.GoInt8> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        var _b = _s.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L323"
        if ((_b[(31 : go.GoInt)] > (127 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L324"
            throw new go.AnyInterface(("scalar has high bit set illegally" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _digits:go.GoArray<go.GoInt8> = new go.GoArray<go.GoInt8>(64, 64).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L330"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (32 : go.GoInt) : Bool)) {
                _digits[((2 : go.GoInt) * _i : go.GoInt)] = ((_b[(_i : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt8);
_digits[(((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)] = ((((_b[(_i : go.GoInt)] >> (4i64 : go.GoUInt64) : go.GoUInt8)) & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt8);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L336"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (63 : go.GoInt) : Bool)) {
                var _carry = (((_digits[(_i : go.GoInt)] + (8 : go.GoInt8) : go.GoInt8)) >> (4i64 : go.GoUInt64) : go.GoInt8);
_digits[(_i : go.GoInt)] = (_digits[(_i : go.GoInt)] - ((_carry << (4i64 : go.GoUInt64) : go.GoInt8)) : go.GoInt8);
_digits[(_i + (1 : go.GoInt) : go.GoInt)] = (_digits[(_i + (1 : go.GoInt) : go.GoInt)] + (_carry) : go.GoInt8);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L342"
        return _digits?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _nonAdjacentForm( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _w:go.GoUInt):go.GoArray<go.GoInt8> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        var _b = _s.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L261"
        if ((_b[(31 : go.GoInt)] > (127 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L262"
            throw new go.AnyInterface(("scalar has high bit set illegally" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L264"
        if ((_w < (2u32 : go.GoUInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L265"
            throw new go.AnyInterface(("w must be at least 2 by the definition of NAF" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        } else if ((_w > (8u32 : go.GoUInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L267"
            throw new go.AnyInterface(("NAF digits must fit in int8" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _naf:go.GoArray<go.GoInt8> = new go.GoArray<go.GoInt8>(256, 256).__setNumber32__();
        var _digits:go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(5, 5).__setNumber64__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L273"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (4 : go.GoInt) : Bool)) {
                _digits[(_i : go.GoInt)] = go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_b.__slice__((_i * (8 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                _i++;
            };
        };
        var _width = (((1i64 : go.GoUInt64) << _w : go.GoUInt64) : go.GoUInt64);
        var _windowMask = ((_width - (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _pos = ((0u32 : go.GoUInt) : go.GoUInt);
        var _carry = ((0i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L282"
        while ((_pos < (256u32 : go.GoUInt) : Bool)) {
            var _indexU64 = (_pos / (64u32 : go.GoUInt) : go.GoUInt);
            var _indexBit = (_pos % (64u32 : go.GoUInt) : go.GoUInt);
            var _bitBuf:go.GoUInt64 = (0 : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L286"
            if ((_indexBit < ((64u32 : go.GoUInt) - _w : go.GoUInt) : Bool)) {
                _bitBuf = (_digits[(_indexU64 : go.GoInt)] >> _indexBit : go.GoUInt64);
            } else {
                _bitBuf = (((_digits[(_indexU64 : go.GoInt)] >> _indexBit : go.GoUInt64)) | ((_digits[(((1u32 : go.GoUInt) + _indexU64 : go.GoUInt) : go.GoInt)] << (((64u32 : go.GoUInt) - _indexBit : go.GoUInt)) : go.GoUInt64)) : go.GoUInt64);
            };
            var _window = (_carry + ((_bitBuf & _windowMask : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L297"
            if ((_window & (1i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
                _pos = (_pos + ((1u32 : go.GoUInt)) : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L305"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L308"
            if ((_window < (_width / (2i64 : go.GoUInt64) : go.GoUInt64) : Bool)) {
                _carry = (0i64 : go.GoUInt64);
                _naf[(_pos : go.GoInt)] = (_window : go.GoInt8);
            } else {
                _carry = (1i64 : go.GoUInt64);
                _naf[(_pos : go.GoInt)] = ((_window : go.GoInt8) - (_width : go.GoInt8) : go.GoInt8);
            };
            _pos = (_pos + (_w) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L318"
        return _naf?.__copy__();
    }
    @:keep
    @:tdfield
    static public function equal( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _t:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.GoInt {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        var _diff:go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement = new go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L241"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarsub._fiatScalarSub((go.Go.setRef(_diff, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>));
        var _nonzero:go.GoUInt64 = (0 : go.GoUInt64), _nonzero__pointer__ = go.Go.pointer(_nonzero);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L243"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarnonzero._fiatScalarNonzero(_nonzero__pointer__, ((go.Go.setRef(_diff, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        _nonzero = (_nonzero | ((_nonzero >> (32i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _nonzero = (_nonzero | ((_nonzero >> (16i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _nonzero = (_nonzero | ((_nonzero >> (8i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _nonzero = (_nonzero | ((_nonzero >> (4i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _nonzero = (_nonzero | ((_nonzero >> (2i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _nonzero = (_nonzero | ((_nonzero >> (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L250"
        return ((-1 ^ _nonzero : go.GoInt) & (1 : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _bytes( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        var _ss:go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarnonmontgomerydomainfieldelement.T_fiatScalarNonMontgomeryDomainFieldElement = new go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarnonmontgomerydomainfieldelement.T_fiatScalarNonMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L233"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarfrommontgomery._fiatScalarFromMontgomery((go.Go.setRef(_ss, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarnonmontgomerydomainfieldelementdott_fiatscalarnonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarnonmontgomerydomainfieldelementdotT_fiatScalarNonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarnonmontgomerydomainfieldelement.T_fiatScalarNonMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L234"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalartobytes._fiatScalarToBytes(_out, ((go.Go.setRef(_ss, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarnonmontgomerydomainfieldelementdott_fiatscalarnonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarnonmontgomerydomainfieldelementdotT_fiatScalarNonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarnonmontgomerydomainfieldelement.T_fiatScalarNonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L235"
        return (_out.__slice__(0) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Slice<go.GoUInt8> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        var _encoded:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L228"
        return _s._bytes((go.Go.setRef(_encoded, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function setBytesWithClamping( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L209"
        if ((_x.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L210"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("edwards25519: invalid SetBytesWithClamping input length" : go.GoString)) };
        };
        var _wideBytes:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L216"
        (_wideBytes.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__((_x.__slice__(0) : go.Slice<go.GoUInt8>));
        _wideBytes[(0 : go.GoInt)] = (_wideBytes[(0 : go.GoInt)] & ((248 : go.GoUInt8)) : go.GoUInt8);
        _wideBytes[(31 : go.GoInt)] = (_wideBytes[(31 : go.GoInt)] & ((63 : go.GoUInt8)) : go.GoUInt8);
        _wideBytes[(31 : go.GoInt)] = (_wideBytes[(31 : go.GoInt)] | ((64 : go.GoUInt8)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L220"
        return _s.setUniformBytes((_wideBytes.__slice__(0) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function setCanonicalBytes( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L159"
        if ((_x.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L160"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid scalar length" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L162"
        if (!go._internal.crypto.internal.edwards25519.Edwards25519__isreduced._isReduced(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L163"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid scalar encoding" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L166"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarfrombytes._fiatScalarFromBytes(((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (_x : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L167"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalartomontgomery._fiatScalarToMontgomery((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), ((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarnonmontgomerydomainfieldelement.T_fiatScalarNonMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L169"
        return { _0 : _s, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _setShortBytes( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Slice<go.GoUInt8>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L145"
        if (((_x.length) >= (32 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L146"
            throw new go.AnyInterface(("edwards25519: internal error: setShortBytes called with a long string" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L149"
        (_buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L150"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarfrombytes._fiatScalarFromBytes(((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L151"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalartomontgomery._fiatScalarToMontgomery((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), ((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarnonmontgomerydomainfieldelement.T_fiatScalarNonMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L152"
        return _s;
    }
    @:keep
    @:tdfield
    static public function setUniformBytes( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L110"
        if ((_x.length) != ((64 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L111"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("edwards25519: invalid SetUniformBytes input length" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L125"
        _s._setShortBytes((_x.__slice__(0, (21 : go.GoInt)) : go.Slice<go.GoUInt8>));
        var _t = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_scalardotscalar.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_scalardotScalar })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>)._setShortBytes((_x.__slice__((21 : go.GoInt), (42 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L127"
        _s.add(_s, _t.multiply(_t, go._internal.crypto.internal.edwards25519.Edwards25519__scalartwo168._scalarTwo168));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L128"
        _t._setShortBytes((_x.__slice__((42 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L129"
        _s.add(_s, _t.multiply(_t, go._internal.crypto.internal.edwards25519.Edwards25519__scalartwo336._scalarTwo336));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L131"
        return { _0 : _s, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function set( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        {
            var __tmp__ = (_x : go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar)?.__copy__();
            var x = (_s : go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar);
            x._s = __tmp__?._s;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L100"
        return _s;
    }
    @:keep
    @:tdfield
    static public function multiply( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L93"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarmul._fiatScalarMul((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L94"
        return _s;
    }
    @:keep
    @:tdfield
    static public function negate( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L86"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalaropp._fiatScalarOpp((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L87"
        return _s;
    }
    @:keep
    @:tdfield
    static public function subtract( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L79"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarsub._fiatScalarSub((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L80"
        return _s;
    }
    @:keep
    @:tdfield
    static public function add( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L72"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalaradd._fiatScalarAdd((go.Go.setRef((@:checkr _s ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L73"
        return _s;
    }
    @:keep
    @:tdfield
    static public function multiplyAdd( _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _z:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        @:recv var _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = _s;
        var _zCopy = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_scalardotscalar.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_scalardotScalar })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>).set(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L66"
        return _s.multiply(_x, _y).add(_s, _zCopy);
    }
}
