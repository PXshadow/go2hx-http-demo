package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.edwards25519.field.Field.Element_asInterface) class Element_static_extension {
    @:keep
    @:tdfield
    static public function _carryPropagateGeneric( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _c0 = ((@:checkr _v ?? throw "null pointer dereference")._l0 >> (51i64 : go.GoUInt64) : go.GoUInt64);
        var _c1 = ((@:checkr _v ?? throw "null pointer dereference")._l1 >> (51i64 : go.GoUInt64) : go.GoUInt64);
        var _c2 = ((@:checkr _v ?? throw "null pointer dereference")._l2 >> (51i64 : go.GoUInt64) : go.GoUInt64);
        var _c3 = ((@:checkr _v ?? throw "null pointer dereference")._l3 >> (51i64 : go.GoUInt64) : go.GoUInt64);
        var _c4 = ((@:checkr _v ?? throw "null pointer dereference")._l4 >> (51i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l0 = (((@:checkr _v ?? throw "null pointer dereference")._l0 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64) + (_c4 * (19i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = (((@:checkr _v ?? throw "null pointer dereference")._l1 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64) + _c0 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = (((@:checkr _v ?? throw "null pointer dereference")._l2 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64) + _c1 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = (((@:checkr _v ?? throw "null pointer dereference")._l3 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64) + _c2 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = (((@:checkr _v ?? throw "null pointer dereference")._l4 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64) + _c3 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe_generic.go#L265"
        return _v;
    }
    @:keep
    @:tdfield
    static public function _carryPropagate( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe_arm64_noasm.go#L10"
        return _v._carryPropagateGeneric();
    }
    @:keep
    @:tdfield
    static public function sqrtRatio( _r:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>; var _1 : go.GoInt; } {
        @:recv var _r:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _r;
        var r = (null : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), _wasSquare = (0 : go.GoInt);
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>);
        var _v2 = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).square(_v);
        var _uv3 = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).multiply(_u, _t0.multiply(_v2, _v));
        var _uv7 = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).multiply(_uv3, _t0.square(_v2));
        var _rr = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).multiply(_uv3, _t0.pow22523(_uv7));
        var _check = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).multiply(_v, _t0.square(_rr));
        var _uNeg = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).negate(_u);
        var _correctSignSqrt = (_check.equal(_u) : go.GoInt);
        var _flippedSignSqrt = (_check.equal(_uNeg) : go.GoInt);
        var _flippedSignSqrtI = (_check.equal(_t0.multiply(_uNeg, go._internal.crypto.internal.edwards25519.field.Field__sqrtm1._sqrtM1)) : go.GoInt);
        var _rPrime = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).multiply(_rr, go._internal.crypto.internal.edwards25519.field.Field__sqrtm1._sqrtM1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L416"
        _rr.select(_rPrime, _rr, (_flippedSignSqrt | _flippedSignSqrtI : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L418"
        _r.absolute(_rr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L419"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>; var _1 : go.GoInt; } = { _0 : _r, _1 : (_correctSignSqrt | _flippedSignSqrt : go.GoInt) };
            r = __tmp__._0;
            _wasSquare = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function pow22523( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _t0:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _t1:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _t2:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L342"
        _t0.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L343"
        _t1.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L344"
        _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L345"
        _t1.multiply(_x, (go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L346"
        _t0.multiply((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L347"
        _t0.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L348"
        _t0.multiply((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L349"
        _t1.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L350"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (5 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L351"
                _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L353"
        _t0.multiply((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L354"
        _t1.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L355"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (10 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L356"
                _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L358"
        _t1.multiply((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L359"
        _t2.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L360"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (20 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L361"
                _t2.square((go.Go.setRef(_t2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L363"
        _t1.multiply((go.Go.setRef(_t2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L364"
        _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L365"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (10 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L366"
                _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L368"
        _t0.multiply((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L369"
        _t1.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L370"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (50 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L371"
                _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L373"
        _t1.multiply((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L374"
        _t2.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L375"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (100 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L376"
                _t2.square((go.Go.setRef(_t2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L378"
        _t1.multiply((go.Go.setRef(_t2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L379"
        _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L380"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (50 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L381"
                _t1.square((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L383"
        _t0.multiply((go.Go.setRef(_t1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L384"
        _t0.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L385"
        _t0.square((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L386"
        return _v.multiply((go.Go.setRef(_t0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), _x);
    }
    @:keep
    @:tdfield
    static public function mult32( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _y:go.GoUInt32):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var __tmp__ = go._internal.crypto.internal.edwards25519.field.Field__mul51._mul51((@:checkr _x ?? throw "null pointer dereference")._l0, _y), _x0lo:go.GoUInt64 = __tmp__._0, _x0hi:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.crypto.internal.edwards25519.field.Field__mul51._mul51((@:checkr _x ?? throw "null pointer dereference")._l1, _y), _x1lo:go.GoUInt64 = __tmp__._0, _x1hi:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.crypto.internal.edwards25519.field.Field__mul51._mul51((@:checkr _x ?? throw "null pointer dereference")._l2, _y), _x2lo:go.GoUInt64 = __tmp__._0, _x2hi:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.crypto.internal.edwards25519.field.Field__mul51._mul51((@:checkr _x ?? throw "null pointer dereference")._l3, _y), _x3lo:go.GoUInt64 = __tmp__._0, _x3hi:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.crypto.internal.edwards25519.field.Field__mul51._mul51((@:checkr _x ?? throw "null pointer dereference")._l4, _y), _x4lo:go.GoUInt64 = __tmp__._0, _x4hi:go.GoUInt64 = __tmp__._1;
        (@:checkr _v ?? throw "null pointer dereference")._l0 = (_x0lo + ((19i64 : go.GoUInt64) * _x4hi : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = (_x1lo + _x0hi : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = (_x2lo + _x1hi : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = (_x3lo + _x2hi : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = (_x4lo + _x3hi : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L327"
        return _v;
    }
    @:keep
    @:tdfield
    static public function square( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L309"
        go._internal.crypto.internal.edwards25519.field.Field__fesquare._feSquare(_v, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L310"
        return _v;
    }
    @:keep
    @:tdfield
    static public function multiply( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _y:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L303"
        go._internal.crypto.internal.edwards25519.field.Field__femul._feMul(_v, _x, _y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L304"
        return _v;
    }
    @:keep
    @:tdfield
    static public function absolute( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L298"
        return _v.select((go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).negate(_u), _u, _u.isNegative());
    }
    @:keep
    @:tdfield
    static public function isNegative( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.GoInt {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L293"
        return ((_v.bytes()[(0 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function swap( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _cond:go.GoInt):Void {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _m = (go._internal.crypto.internal.edwards25519.field.Field__mask64bits._mask64Bits(_cond) : go.GoUInt64);
        var _t = (_m & (((@:checkr _v ?? throw "null pointer dereference")._l0 ^ (@:checkr _u ?? throw "null pointer dereference")._l0 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l0 = ((@:checkr _v ?? throw "null pointer dereference")._l0 ^ (_t) : go.GoUInt64);
        (@:checkr _u ?? throw "null pointer dereference")._l0 = ((@:checkr _u ?? throw "null pointer dereference")._l0 ^ (_t) : go.GoUInt64);
        _t = (_m & (((@:checkr _v ?? throw "null pointer dereference")._l1 ^ (@:checkr _u ?? throw "null pointer dereference")._l1 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = ((@:checkr _v ?? throw "null pointer dereference")._l1 ^ (_t) : go.GoUInt64);
        (@:checkr _u ?? throw "null pointer dereference")._l1 = ((@:checkr _u ?? throw "null pointer dereference")._l1 ^ (_t) : go.GoUInt64);
        _t = (_m & (((@:checkr _v ?? throw "null pointer dereference")._l2 ^ (@:checkr _u ?? throw "null pointer dereference")._l2 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = ((@:checkr _v ?? throw "null pointer dereference")._l2 ^ (_t) : go.GoUInt64);
        (@:checkr _u ?? throw "null pointer dereference")._l2 = ((@:checkr _u ?? throw "null pointer dereference")._l2 ^ (_t) : go.GoUInt64);
        _t = (_m & (((@:checkr _v ?? throw "null pointer dereference")._l3 ^ (@:checkr _u ?? throw "null pointer dereference")._l3 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = ((@:checkr _v ?? throw "null pointer dereference")._l3 ^ (_t) : go.GoUInt64);
        (@:checkr _u ?? throw "null pointer dereference")._l3 = ((@:checkr _u ?? throw "null pointer dereference")._l3 ^ (_t) : go.GoUInt64);
        _t = (_m & (((@:checkr _v ?? throw "null pointer dereference")._l4 ^ (@:checkr _u ?? throw "null pointer dereference")._l4 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = ((@:checkr _v ?? throw "null pointer dereference")._l4 ^ (_t) : go.GoUInt64);
        (@:checkr _u ?? throw "null pointer dereference")._l4 = ((@:checkr _u ?? throw "null pointer dereference")._l4 ^ (_t) : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function select( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _b:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _m = (go._internal.crypto.internal.edwards25519.field.Field__mask64bits._mask64Bits(_cond) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l0 = (((_m & (@:checkr _a ?? throw "null pointer dereference")._l0 : go.GoUInt64)) | (((-1 ^ _m) & (@:checkr _b ?? throw "null pointer dereference")._l0 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = (((_m & (@:checkr _a ?? throw "null pointer dereference")._l1 : go.GoUInt64)) | (((-1 ^ _m) & (@:checkr _b ?? throw "null pointer dereference")._l1 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = (((_m & (@:checkr _a ?? throw "null pointer dereference")._l2 : go.GoUInt64)) | (((-1 ^ _m) & (@:checkr _b ?? throw "null pointer dereference")._l2 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = (((_m & (@:checkr _a ?? throw "null pointer dereference")._l3 : go.GoUInt64)) | (((-1 ^ _m) & (@:checkr _b ?? throw "null pointer dereference")._l3 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = (((_m & (@:checkr _a ?? throw "null pointer dereference")._l4 : go.GoUInt64)) | (((-1 ^ _m) & (@:checkr _b ?? throw "null pointer dereference")._l4 : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L268"
        return _v;
    }
    @:keep
    @:tdfield
    static public function equal( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.GoInt {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var __tv0 = _u.bytes(), __tv1 = _v.bytes();
var _sv = __tv1, _sa = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L254"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_sa, _sv);
    }
    @:keep
    @:tdfield
    static public function _bytes( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _t = ((_v : go._internal.crypto.internal.edwards25519.field.Field_element.Element)?.__copy__() : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L233"
        _t._reduce();
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L236"
        for (_i => _l in (new go.GoArray<go.GoUInt64>(5, 5, ...[_t._l0, _t._l1, _t._l2, _t._l3, _t._l4]).__setNumber64__() : go.GoArray<go.GoUInt64>).__copy__()) {
            var _bitsOffset = (_i * (51 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L238"
            go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint64((_buf.__slice__(0) : go.Slice<go.GoUInt8>), (_l << ((_bitsOffset % (8 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoUInt64));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L239"
            for (_i => _bb in _buf.__copy__()) {
                var _off = ((_bitsOffset / (8 : go.GoInt) : go.GoInt) + _i : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L241"
                if ((_off >= (_out.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L242"
                    break;
                };
                _out[(_off : go.GoInt)] = (_out[(_off : go.GoInt)] | (_bb) : go.GoUInt8);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L248"
        return (_out.__slice__(0) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Slice<go.GoUInt8> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L228"
        return _v._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function setBytes( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>; var _1 : go.Error; } {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L199"
        if ((_x.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L200"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("edwards25519: invalid field element input size" : go.GoString)) };
        };
        (@:checkr _v ?? throw "null pointer dereference")._l0 = go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_x.__slice__((0 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>));
        (@:checkr _v ?? throw "null pointer dereference")._l0 = ((@:checkr _v ?? throw "null pointer dereference")._l0 & ((2251799813685247i64 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_x.__slice__((6 : go.GoInt), (14 : go.GoInt)) : go.Slice<go.GoUInt8>)) >> (3i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = ((@:checkr _v ?? throw "null pointer dereference")._l1 & ((2251799813685247i64 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_x.__slice__((12 : go.GoInt), (20 : go.GoInt)) : go.Slice<go.GoUInt8>)) >> (6i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = ((@:checkr _v ?? throw "null pointer dereference")._l2 & ((2251799813685247i64 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_x.__slice__((19 : go.GoInt), (27 : go.GoInt)) : go.Slice<go.GoUInt8>)) >> (1i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = ((@:checkr _v ?? throw "null pointer dereference")._l3 & ((2251799813685247i64 : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_x.__slice__((24 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>)) >> (12i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = ((@:checkr _v ?? throw "null pointer dereference")._l4 & ((2251799813685247i64 : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L220"
        return { _0 : _v, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function set( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        {
            var __tmp__ = (_a : go._internal.crypto.internal.edwards25519.field.Field_element.Element)?.__copy__();
            var x = (_v : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
            x._l0 = __tmp__?._l0;
            x._l1 = __tmp__?._l1;
            x._l2 = __tmp__?._l2;
            x._l3 = __tmp__?._l3;
            x._l4 = __tmp__?._l4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L187"
        return _v;
    }
    @:keep
    @:tdfield
    static public function invert( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _z:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        var _z2:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z9:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z11:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z2_5_0:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z2_10_0:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z2_20_0:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z2_50_0:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _z2_100_0:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _t:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L125"
        _z2.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L126"
        _t.square((go.Go.setRef(_z2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L127"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L128"
        _z9.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L129"
        _z11.multiply((go.Go.setRef(_z9, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L130"
        _t.square((go.Go.setRef(_z11, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L131"
        _z2_5_0.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z9, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L133"
        _t.square((go.Go.setRef(_z2_5_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L134"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L135"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L137"
        _z2_10_0.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_5_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L139"
        _t.square((go.Go.setRef(_z2_10_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L140"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (9 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L141"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L143"
        _z2_20_0.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_10_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L145"
        _t.square((go.Go.setRef(_z2_20_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L146"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (19 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L147"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L149"
        _t.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_20_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L151"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L152"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (9 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L153"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L155"
        _z2_50_0.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_10_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L157"
        _t.square((go.Go.setRef(_z2_50_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L158"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (49 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L159"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L161"
        _z2_100_0.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_50_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L163"
        _t.square((go.Go.setRef(_z2_100_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L164"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (99 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L165"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L167"
        _t.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_100_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L169"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L170"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (49 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L171"
                _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L173"
        _t.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z2_50_0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L175"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L176"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L177"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L178"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L179"
        _t.square((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L181"
        return _v.multiply((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_z11, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
    }
    @:keep
    @:tdfield
    static public function negate( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L114"
        return _v.subtract(go._internal.crypto.internal.edwards25519.field.Field__fezero._feZero, _a);
    }
    @:keep
    @:tdfield
    static public function subtract( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _b:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        (@:checkr _v ?? throw "null pointer dereference")._l0 = ((((@:checkr _a ?? throw "null pointer dereference")._l0 + (4503599627370458i64 : go.GoUInt64) : go.GoUInt64)) - (@:checkr _b ?? throw "null pointer dereference")._l0 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = ((((@:checkr _a ?? throw "null pointer dereference")._l1 + (4503599627370494i64 : go.GoUInt64) : go.GoUInt64)) - (@:checkr _b ?? throw "null pointer dereference")._l1 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = ((((@:checkr _a ?? throw "null pointer dereference")._l2 + (4503599627370494i64 : go.GoUInt64) : go.GoUInt64)) - (@:checkr _b ?? throw "null pointer dereference")._l2 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = ((((@:checkr _a ?? throw "null pointer dereference")._l3 + (4503599627370494i64 : go.GoUInt64) : go.GoUInt64)) - (@:checkr _b ?? throw "null pointer dereference")._l3 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = ((((@:checkr _a ?? throw "null pointer dereference")._l4 + (4503599627370494i64 : go.GoUInt64) : go.GoUInt64)) - (@:checkr _b ?? throw "null pointer dereference")._l4 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L109"
        return _v._carryPropagate();
    }
    @:keep
    @:tdfield
    static public function add( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _b:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        (@:checkr _v ?? throw "null pointer dereference")._l0 = ((@:checkr _a ?? throw "null pointer dereference")._l0 + (@:checkr _b ?? throw "null pointer dereference")._l0 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = ((@:checkr _a ?? throw "null pointer dereference")._l1 + (@:checkr _b ?? throw "null pointer dereference")._l1 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = ((@:checkr _a ?? throw "null pointer dereference")._l2 + (@:checkr _b ?? throw "null pointer dereference")._l2 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = ((@:checkr _a ?? throw "null pointer dereference")._l3 + (@:checkr _b ?? throw "null pointer dereference")._l3 : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = ((@:checkr _a ?? throw "null pointer dereference")._l4 + (@:checkr _b ?? throw "null pointer dereference")._l4 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L97"
        return _v._carryPropagateGeneric();
    }
    @:keep
    @:tdfield
    static public function _reduce( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L55"
        _v._carryPropagate();
        var _c = ((((@:checkr _v ?? throw "null pointer dereference")._l0 + (19i64 : go.GoUInt64) : go.GoUInt64)) >> (51i64 : go.GoUInt64) : go.GoUInt64);
        _c = ((((@:checkr _v ?? throw "null pointer dereference")._l1 + _c : go.GoUInt64)) >> (51i64 : go.GoUInt64) : go.GoUInt64);
        _c = ((((@:checkr _v ?? throw "null pointer dereference")._l2 + _c : go.GoUInt64)) >> (51i64 : go.GoUInt64) : go.GoUInt64);
        _c = ((((@:checkr _v ?? throw "null pointer dereference")._l3 + _c : go.GoUInt64)) >> (51i64 : go.GoUInt64) : go.GoUInt64);
        _c = ((((@:checkr _v ?? throw "null pointer dereference")._l4 + _c : go.GoUInt64)) >> (51i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l0 = ((@:checkr _v ?? throw "null pointer dereference")._l0 + (((19i64 : go.GoUInt64) * _c : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = ((@:checkr _v ?? throw "null pointer dereference")._l1 + (((@:checkr _v ?? throw "null pointer dereference")._l0 >> (51i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l0 = ((@:checkr _v ?? throw "null pointer dereference")._l0 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = ((@:checkr _v ?? throw "null pointer dereference")._l2 + (((@:checkr _v ?? throw "null pointer dereference")._l1 >> (51i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l1 = ((@:checkr _v ?? throw "null pointer dereference")._l1 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = ((@:checkr _v ?? throw "null pointer dereference")._l3 + (((@:checkr _v ?? throw "null pointer dereference")._l2 >> (51i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l2 = ((@:checkr _v ?? throw "null pointer dereference")._l2 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = ((@:checkr _v ?? throw "null pointer dereference")._l4 + (((@:checkr _v ?? throw "null pointer dereference")._l3 >> (51i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l3 = ((@:checkr _v ?? throw "null pointer dereference")._l3 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _v ?? throw "null pointer dereference")._l4 = ((@:checkr _v ?? throw "null pointer dereference")._l4 & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L83"
        return _v;
    }
    @:keep
    @:tdfield
    static public function one( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        {
            var __tmp__ = (go._internal.crypto.internal.edwards25519.field.Field__feone._feOne : go._internal.crypto.internal.edwards25519.field.Field_element.Element)?.__copy__();
            var x = (_v : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
            x._l0 = __tmp__?._l0;
            x._l1 = __tmp__?._l1;
            x._l2 = __tmp__?._l2;
            x._l3 = __tmp__?._l3;
            x._l4 = __tmp__?._l4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L50"
        return _v;
    }
    @:keep
    @:tdfield
    static public function zero( _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = _v;
        {
            var __tmp__ = (go._internal.crypto.internal.edwards25519.field.Field__fezero._feZero : go._internal.crypto.internal.edwards25519.field.Field_element.Element)?.__copy__();
            var x = (_v : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
            x._l0 = __tmp__?._l0;
            x._l1 = __tmp__?._l1;
            x._l2 = __tmp__?._l2;
            x._l3 = __tmp__?._l3;
            x._l4 = __tmp__?._l4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L42"
        return _v;
    }
}
