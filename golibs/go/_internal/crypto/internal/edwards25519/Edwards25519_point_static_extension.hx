package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.edwards25519.Edwards25519.Point_asInterface) class Point_static_extension {
    @:keep
    @:tdfield
    static public function varTimeDoubleScalarBaseMult( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _a:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, a:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _b:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L144"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(a);
        var _basepointNafTable = go._internal.crypto.internal.edwards25519.Edwards25519__basepointnaftable._basepointNafTable();
        var _aTable:go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable5.T_nafLookupTable5 = ({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable5.T_nafLookupTable5);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L162"
        _aTable.fromP3(a);
        var _aNaf = _a._nonAdjacentForm((5u32 : go.GoUInt))?.__copy__();
        var _bNaf = _b._nonAdjacentForm((8u32 : go.GoUInt))?.__copy__();
        var _i = (255 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L170"
        {
            var _j = (_i : go.GoInt);
            while ((_j >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L171"
                if (((_aNaf[(_j : go.GoInt)] != (0 : go.GoInt8)) || (_bNaf[(_j : go.GoInt)] != (0 : go.GoInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L172"
                    break;
                };
                _j--;
            };
        };
        var _multA = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projcacheddott_projcached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projcacheddotT_projCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>);
        var _multB = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached() : go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_affinecacheddott_affinecached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_affinecacheddotT_affineCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>);
        var _tmp1 = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp1xp1dott_projp1xp1.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp1xp1dotT_projP1xP1 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>);
        var _tmp2 = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp2dott_projp2.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp2dotT_projP2 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L180"
        _tmp2.zero();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L185"
        while ((_i >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L186"
            _tmp1.double(_tmp2);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L189"
            if ((_aNaf[(_i : go.GoInt)] > (0 : go.GoInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L190"
                _v._fromP1xP1(_tmp1);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L191"
                _aTable.selectInto(_multA, _aNaf[(_i : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L192"
                _tmp1.add(_v, _multA);
            } else if ((_aNaf[(_i : go.GoInt)] < (0 : go.GoInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L194"
                _v._fromP1xP1(_tmp1);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L195"
                _aTable.selectInto(_multA, -_aNaf[(_i : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L196"
                _tmp1.sub(_v, _multA);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L199"
            if ((_bNaf[(_i : go.GoInt)] > (0 : go.GoInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L200"
                _v._fromP1xP1(_tmp1);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L201"
                _basepointNafTable.selectInto(_multB, _bNaf[(_i : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L202"
                _tmp1.addAffine(_v, _multB);
            } else if ((_bNaf[(_i : go.GoInt)] < (0 : go.GoInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L204"
                _v._fromP1xP1(_tmp1);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L205"
                _basepointNafTable.selectInto(_multB, -_bNaf[(_i : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L206"
                _tmp1.subAffine(_v, _multB);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L209"
            _tmp2.fromP1xP1(_tmp1);
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L212"
        _v._fromP2(_tmp2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L213"
        return _v;
    }
    @:keep
    @:tdfield
    static public function scalarMult( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L86"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(_q);
        var _table:go._internal.crypto.internal.edwards25519.Edwards25519_t_projlookuptable.T_projLookupTable = ({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_projlookuptable.T_projLookupTable);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L89"
        _table.fromP3(_q);
        var _digits = _x._signedRadix16()?.__copy__();
        var _multiple = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projcacheddott_projcached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projcacheddotT_projCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>);
        var _tmp1 = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp1xp1dott_projp1xp1.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp1xp1dotT_projP1xP1 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>);
        var _tmp2 = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp2dott_projp2.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp2dotT_projP2 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L104"
        _table.selectInto(_multiple, _digits[(63 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L106"
        _v.set(go._internal.crypto.internal.edwards25519.Edwards25519_newidentitypoint.newIdentityPoint());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L107"
        _tmp1.add(_v, _multiple);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L108"
        {
            var _i = (62 : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L109"
                _tmp2.fromP1xP1(_tmp1);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L110"
                _tmp1.double(_tmp2);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L111"
                _tmp2.fromP1xP1(_tmp1);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L112"
                _tmp1.double(_tmp2);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L113"
                _tmp2.fromP1xP1(_tmp1);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L114"
                _tmp1.double(_tmp2);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L115"
                _tmp2.fromP1xP1(_tmp1);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L116"
                _tmp1.double(_tmp2);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L117"
                _v._fromP1xP1(_tmp1);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L118"
                _table.selectInto(_multiple, _digits[(_i : go.GoInt)]);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L119"
                _tmp1.add(_v, _multiple);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L121"
        _v._fromP1xP1(_tmp1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L122"
        return _v;
    }
    @:keep
    @:tdfield
    static public function scalarBaseMult( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        var _basepointTable = go._internal.crypto.internal.edwards25519.Edwards25519__basepointtable._basepointTable();
        var _digits = _x._signedRadix16()?.__copy__();
        var _multiple = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached() : go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_affinecacheddott_affinecached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_affinecacheddotT_affineCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>);
        var _tmp1 = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp1xp1dott_projp1xp1.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp1xp1dotT_projP1xP1 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>);
        var _tmp2 = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp2dott_projp2.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp2dotT_projP2 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L54"
        _v.set(go._internal.crypto.internal.edwards25519.Edwards25519_newidentitypoint.newIdentityPoint());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L55"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (64 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L56"
                _basepointTable[(_i / (2 : go.GoInt) : go.GoInt)].selectInto(_multiple, _digits[(_i : go.GoInt)]);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L57"
                _tmp1.addAffine(_v, _multiple);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L58"
                _v._fromP1xP1(_tmp1);
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L62"
        _tmp2.fromP3(_v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L63"
        _tmp1.double(_tmp2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L64"
        _tmp2.fromP1xP1(_tmp1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L65"
        _tmp1.double(_tmp2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L66"
        _tmp2.fromP1xP1(_tmp1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L67"
        _tmp1.double(_tmp2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L68"
        _tmp2.fromP1xP1(_tmp1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L69"
        _tmp1.double(_tmp2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L70"
        _v._fromP1xP1(_tmp1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L73"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (64 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L74"
                _basepointTable[(_i / (2 : go.GoInt) : go.GoInt)].selectInto(_multiple, _digits[(_i : go.GoInt)]);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L75"
                _tmp1.addAffine(_v, _multiple);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L76"
                _v._fromP1xP1(_tmp1);
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L79"
        return _v;
    }
    @:keep
    @:tdfield
    static public function equal( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _u:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.GoInt {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L384"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(_v, _u);
        var _t1:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _t2:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _t3:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _t4:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L387"
        _t1.multiply((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _u ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L388"
        _t2.multiply((go.Go.setRef((@:checkr _u ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L389"
        _t3.multiply((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _u ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L390"
        _t4.multiply((go.Go.setRef((@:checkr _u ?? throw "null pointer dereference")._y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L392"
        return (_t1.equal((go.Go.setRef(_t2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>)) & _t3.equal((go.Go.setRef(_t4, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>)) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function negate( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L374"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(_p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L375"
        (@:checkr _v ?? throw "null pointer dereference")._x.negate((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L376"
        (@:checkr _v ?? throw "null pointer dereference")._y.set((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L377"
        (@:checkr _v ?? throw "null pointer dereference")._z.set((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L378"
        (@:checkr _v ?? throw "null pointer dereference")._t.negate((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L379"
        return _v;
    }
    @:keep
    @:tdfield
    static public function subtract( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L266"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(_p, _q);
        var _qCached = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projcacheddott_projcached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projcacheddotT_projCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>).fromP3(_q);
        var _result = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp1xp1dott_projp1xp1.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp1xp1dotT_projP1xP1 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>).sub(_p, _qCached);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L269"
        return _v._fromP1xP1(_result);
    }
    @:keep
    @:tdfield
    static public function add( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L258"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(_p, _q);
        var _qCached = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projcacheddott_projcached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projcacheddotT_projCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>).fromP3(_q);
        var _result = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projp1xp1dott_projp1xp1.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projp1xp1dotT_projP1xP1 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>).add(_p, _qCached);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L261"
        return _v._fromP1xP1(_result);
    }
    @:keep
    @:tdfield
    static public function _fromP2( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L218"
        (@:checkr _v ?? throw "null pointer dereference")._x.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L219"
        (@:checkr _v ?? throw "null pointer dereference")._y.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L220"
        (@:checkr _v ?? throw "null pointer dereference")._z.square((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L221"
        (@:checkr _v ?? throw "null pointer dereference")._t.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L222"
        return _v;
    }
    @:keep
    @:tdfield
    static public function _fromP1xP1( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L210"
        (@:checkr _v ?? throw "null pointer dereference")._x.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L211"
        (@:checkr _v ?? throw "null pointer dereference")._y.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L212"
        (@:checkr _v ?? throw "null pointer dereference")._z.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L213"
        (@:checkr _v ?? throw "null pointer dereference")._t.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L214"
        return _v;
    }
    @:keep
    @:tdfield
    static public function setBytes( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>; var _1 : go.Error; } {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).setBytes(_x), _y:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L154"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L155"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("edwards25519: invalid point encoding length" : go.GoString)) };
        };
        var _y2 = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).square(_y);
        var _u = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).subtract(_y2, go._internal.crypto.internal.edwards25519.Edwards25519__feone._feOne);
        var _vv = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).multiply(_y2, go._internal.crypto.internal.edwards25519.Edwards25519__d._d);
        _vv = _vv.add(_vv, go._internal.crypto.internal.edwards25519.Edwards25519__feone._feOne);
        var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).sqrtRatio(_u, _vv), _xx:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> = __tmp__._0, _wasSquare:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L172"
        if (_wasSquare == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L173"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("edwards25519: invalid point encoding" : go.GoString)) };
        };
        var _xxNeg = (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>).negate(_xx);
        _xx = _xx.select(_xxNeg, _xx, ((_x[(31 : go.GoInt)] >> (7i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L180"
        (@:checkr _v ?? throw "null pointer dereference")._x.set(_xx);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L181"
        (@:checkr _v ?? throw "null pointer dereference")._y.set(_y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L182"
        (@:checkr _v ?? throw "null pointer dereference")._z.one();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L183"
        (@:checkr _v ?? throw "null pointer dereference")._t.multiply(_xx, _y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L185"
        return { _0 : _v, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _bytes( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _buf:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L123"
        go._internal.crypto.internal.edwards25519.Edwards25519__checkinitialized._checkInitialized(_v);
        var _zInv:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _x:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element), _y:go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L126"
        _zInv.invert((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L127"
        _x.multiply((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_zInv, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L128"
        _y.multiply((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef(_zInv, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        var _out = go._internal.crypto.internal.edwards25519.Edwards25519__copyfieldelement._copyFieldElement(_buf, (go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        _out[(31 : go.GoInt)] = (_out[(31 : go.GoInt)] | (((_x.isNegative() << (7i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L132"
        return _out;
    }
    @:keep
    @:tdfield
    static public function bytes( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Slice<go.GoUInt8> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L119"
        return _v._bytes((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function set( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _u:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = _v;
        {
            var __tmp__ = (_u : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point)?.__copy__();
            var x = (_v : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point);
            x.__0 = __tmp__?.__0;
            x._x = __tmp__?._x;
            x._y = __tmp__?._y;
            x._z = __tmp__?._z;
            x._t = __tmp__?._t;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L108"
        return _v;
    }
}
