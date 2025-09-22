package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.nistec.Nistec.P521Point_asInterface) class P521Point_static_extension {
    @:keep
    @:tdfield
    static public function scalarBaseMult( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L413"
        if ((_scalar.length) != ((66 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L414"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid scalar length" : go.GoString)) };
        };
        var _tables = _p._generatorTable();
        var _t = go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L425"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point());
        var _tableIndex = (131 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L427"
        if (_scalar != null) for (__0 => _byte in _scalar) {
            var _windowValue = (_byte >> (4i64 : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L429"
            _tables[(_tableIndex : go.GoInt)].select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L430"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L431"
            _tableIndex--;
            _windowValue = (_byte & (15 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L434"
            _tables[(_tableIndex : go.GoInt)].select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L435"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L436"
            _tableIndex--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L439"
        return { _0 : _p, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _generatorTable( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p521table.T_p521Table>> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L393"
        go._internal.crypto.internal.nistec.Nistec__p521generatortableonce._p521GeneratorTableOnce.do_(function():Void {
            go._internal.crypto.internal.nistec.Nistec__p521generatortable._p521GeneratorTable = (go.Go.setRef(new go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p521table.T_p521Table>(132, 132, ...[for (i in 0 ... (132 > 132 ? 132 : 132 : go.GoInt).toBasic()) new go._internal.crypto.internal.nistec.Nistec_t_p521table.T_p521Table(15, 15, ...[for (i in 0 ... 15) (null : go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>)])]), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotnistec_t_p521tabledott_p521table.__type__godot_internaldotcryptodotinternaldotnistecdotNistec_t_p521tabledotT_p521Table }, 132) })) : go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p521table.T_p521Table>>);
            var _base = go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point().setGenerator();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L396"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (132 : go.GoInt) : Bool)) {
                    go._internal.crypto.internal.nistec.Nistec__p521generatortable._p521GeneratorTable[(_i : go.GoInt)][(0 : go.GoInt)] = go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point().set(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L398"
                    {
                        var _j = (1 : go.GoInt);
                        while ((_j < (15 : go.GoInt) : Bool)) {
                            go._internal.crypto.internal.nistec.Nistec__p521generatortable._p521GeneratorTable[(_i : go.GoInt)][(_j : go.GoInt)] = go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point().add(go._internal.crypto.internal.nistec.Nistec__p521generatortable._p521GeneratorTable[(_i : go.GoInt)][(_j - (1 : go.GoInt) : go.GoInt)], _base);
                            _j++;
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L401"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L402"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L403"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L404"
                    _base.double(_base);
                    _i++;
                };
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L407"
        return go._internal.crypto.internal.nistec.Nistec__p521generatortable._p521GeneratorTable;
    }
    @:keep
    @:tdfield
    static public function scalarMult( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        var _table = (new go.GoArray<go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>>(15, 15, ...[
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point(),
go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point()]) : go._internal.crypto.internal.nistec.Nistec_t_p521table.T_p521Table);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L349"
        _table[(0 : go.GoInt)].set(_q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L350"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (15 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L351"
                _table[(_i : go.GoInt)].double(_table[(_i / (2 : go.GoInt) : go.GoInt)]);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L352"
                _table[(_i + (1 : go.GoInt) : go.GoInt)].add(_table[(_i : go.GoInt)], _q);
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        var _t = go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L358"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L359"
        if (_scalar != null) for (_i => _byte in _scalar) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L362"
            if (_i != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L363"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L364"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L365"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L366"
                _p.double(_p);
            };
            var _windowValue = (_byte >> (4i64 : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L370"
            _table.select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L371"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L373"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L374"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L375"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L376"
            _p.double(_p);
            _windowValue = (_byte & (15 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L379"
            _table.select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L380"
            _p.add(_p, _t);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L383"
        return { _0 : _p, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function select( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L317"
        (@:checkr _q ?? throw "null pointer dereference")._x.select((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._x, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L318"
        (@:checkr _q ?? throw "null pointer dereference")._y.select((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._y, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L319"
        (@:checkr _q ?? throw "null pointer dereference")._z.select((@:checkr _p1 ?? throw "null pointer dereference")._z, (@:checkr _p2 ?? throw "null pointer dereference")._z, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L320"
        return _q;
    }
    @:keep
    @:tdfield
    static public function double( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _q;
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).square((@:checkr _p ?? throw "null pointer dereference")._x);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).square((@:checkr _p ?? throw "null pointer dereference")._y);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).square((@:checkr _p ?? throw "null pointer dereference")._z);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, (@:checkr _p ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L278"
        _t3.add(_t3, _t3);
        var _z3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, (@:checkr _p ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L280"
        _z3.add(_z3, _z3);
        var _y3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul(go._internal.crypto.internal.nistec.Nistec__p521b._p521B(), _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L282"
        _y3.sub(_y3, _z3);
        var _x3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).add(_y3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L284"
        _y3.add(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L285"
        _x3.sub(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L286"
        _y3.add(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L287"
        _y3.mul(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L288"
        _x3.mul(_x3, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L289"
        _t3.add(_t2, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L290"
        _t2.add(_t2, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L291"
        _z3.mul(go._internal.crypto.internal.nistec.Nistec__p521b._p521B(), _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L292"
        _z3.sub(_z3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L293"
        _z3.sub(_z3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L294"
        _t3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L295"
        _z3.add(_z3, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L296"
        _t3.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L297"
        _t0.add(_t3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L298"
        _t0.sub(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L299"
        _t0.mul(_t0, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L300"
        _y3.add(_y3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L301"
        _t0.mul((@:checkr _p ?? throw "null pointer dereference")._y, (@:checkr _p ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L302"
        _t0.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L303"
        _z3.mul(_t0, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L304"
        _x3.sub(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L305"
        _z3.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L306"
        _z3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L307"
        _z3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L309"
        (@:checkr _q ?? throw "null pointer dereference")._x.set(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L310"
        (@:checkr _q ?? throw "null pointer dereference")._y.set(_y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L311"
        (@:checkr _q ?? throw "null pointer dereference")._z.set(_z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L312"
        return _q;
    }
    @:keep
    @:tdfield
    static public function add( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _q;
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._x);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._y);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._z, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).add((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p1 ?? throw "null pointer dereference")._y);
        var _t4 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L224"
        _t3.mul(_t3, _t4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L225"
        _t4.add(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L226"
        _t3.sub(_t3, _t4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L227"
        _t4.add((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p1 ?? throw "null pointer dereference")._z);
        var _x3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L229"
        _t4.mul(_t4, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L230"
        _x3.add(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L231"
        _t4.sub(_t4, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L232"
        _x3.add((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p1 ?? throw "null pointer dereference")._z);
        var _y3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L234"
        _x3.mul(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L235"
        _y3.add(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L236"
        _y3.sub(_x3, _y3);
        var _z3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul(go._internal.crypto.internal.nistec.Nistec__p521b._p521B(), _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L238"
        _x3.sub(_y3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L239"
        _z3.add(_x3, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L240"
        _x3.add(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L241"
        _z3.sub(_t1, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L242"
        _x3.add(_t1, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L243"
        _y3.mul(go._internal.crypto.internal.nistec.Nistec__p521b._p521B(), _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L244"
        _t1.add(_t2, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L245"
        _t2.add(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L246"
        _y3.sub(_y3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L247"
        _y3.sub(_y3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L248"
        _t1.add(_y3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L249"
        _y3.add(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L250"
        _t1.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L251"
        _t0.add(_t1, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L252"
        _t0.sub(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L253"
        _t1.mul(_t4, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L254"
        _t2.mul(_t0, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L255"
        _y3.mul(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L256"
        _y3.add(_y3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L257"
        _x3.mul(_t3, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L258"
        _x3.sub(_x3, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L259"
        _z3.mul(_t4, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L260"
        _t1.mul(_t3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L261"
        _z3.add(_z3, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L263"
        (@:checkr _q ?? throw "null pointer dereference")._x.set(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L264"
        (@:checkr _q ?? throw "null pointer dereference")._y.set(_y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L265"
        (@:checkr _q ?? throw "null pointer dereference")._z.set(_z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L266"
        return _q;
    }
    @:keep
    @:tdfield
    static public function _bytesCompressed( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L198"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L199"
            return ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        var _y = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._y, _zinv);
        var _buf = ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((2 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _buf[(0 : go.GoInt)] = (_buf[(0 : go.GoInt)] | ((_y.bytes()[(65 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
        _buf = (_buf.__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L211"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytesCompressed( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(67, 67).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L194"
        return _p._bytesCompressed((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 67) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function _bytesX( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L177"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L178"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("P521 point is the point at infinity" : go.GoString)) };
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L184"
        return { _0 : ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function bytesX( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(66, 66).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L173"
        return _p._bytesX((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 66) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function _bytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L153"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L154"
            return ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        var _y = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).mul((@:checkr _p ?? throw "null pointer dereference")._y, _zinv);
        var _buf = ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((4 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(_y.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L164"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(133, 133).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L149"
        return _p._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 133) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function setBytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L57"
        if (((_b.length == (1 : go.GoInt)) && (_b[(0 : go.GoInt)] == (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L60"
            return { _0 : _p.set(go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point()), _1 : (null : go.Error) };
        } else if (((_b.length == (133 : go.GoInt)) && (_b[(0 : go.GoInt)] == (4 : go.GoUInt8)) : Bool)) {
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).setBytes((_b.__slice__((1 : go.GoInt), (67 : go.GoInt)) : go.Slice<go.GoUInt8>)), _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L65"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L66"
                return { _0 : null, _1 : _err };
            };
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).setBytes((_b.__slice__((67 : go.GoInt)) : go.Slice<go.GoUInt8>)), _y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L69"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L70"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L72"
            {
                var _err = (go._internal.crypto.internal.nistec.Nistec__p521checkoncurve._p521CheckOnCurve(_x, _y) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L73"
                    return { _0 : null, _1 : _err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L75"
            (@:checkr _p ?? throw "null pointer dereference")._x.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L76"
            (@:checkr _p ?? throw "null pointer dereference")._y.set(_y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L77"
            (@:checkr _p ?? throw "null pointer dereference")._z.one();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L78"
            return { _0 : _p, _1 : (null : go.Error) };
        } else if (((_b.length == (67 : go.GoInt)) && (((_b[(0 : go.GoInt)] == (2 : go.GoUInt8)) || (_b[(0 : go.GoInt)] == (3 : go.GoUInt8)) : Bool)) : Bool)) {
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).setBytes((_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)), _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L83"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L84"
                return { _0 : null, _1 : _err };
            };
            var _y = go._internal.crypto.internal.nistec.Nistec__p521polynomial._p521Polynomial((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>), _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L89"
            if (!go._internal.crypto.internal.nistec.Nistec__p521sqrt._p521Sqrt(_y, _y)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L90"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P521 compressed point encoding" : go.GoString)) };
            };
            var _otherRoot = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L96"
            _otherRoot.sub(_otherRoot, _y);
            var _cond = ((_y.bytes()[(65 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) ^ (_b[(0 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L98"
            _y.select(_otherRoot, _y, (_cond : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L100"
            (@:checkr _p ?? throw "null pointer dereference")._x.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L101"
            (@:checkr _p ?? throw "null pointer dereference")._y.set(_y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L102"
            (@:checkr _p ?? throw "null pointer dereference")._z.one();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L103"
            return { _0 : _p, _1 : (null : go.Error) };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L106"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P521 point encoding" : go.GoString)) };
        };
    }
    @:keep
    @:tdfield
    static public function set( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L46"
        (@:checkr _p ?? throw "null pointer dereference")._x.set((@:checkr _q ?? throw "null pointer dereference")._x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L47"
        (@:checkr _p ?? throw "null pointer dereference")._y.set((@:checkr _q ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L48"
        (@:checkr _p ?? throw "null pointer dereference")._z.set((@:checkr _q ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L49"
        return _p;
    }
    @:keep
    @:tdfield
    static public function setGenerator( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L38"
        (@:checkr _p ?? throw "null pointer dereference")._x.setBytes((new go.Slice<go.GoUInt8>(66, 66, ...[
(0 : go.GoUInt8),
(198 : go.GoUInt8),
(133 : go.GoUInt8),
(142 : go.GoUInt8),
(6 : go.GoUInt8),
(183 : go.GoUInt8),
(4 : go.GoUInt8),
(4 : go.GoUInt8),
(233 : go.GoUInt8),
(205 : go.GoUInt8),
(158 : go.GoUInt8),
(62 : go.GoUInt8),
(203 : go.GoUInt8),
(102 : go.GoUInt8),
(35 : go.GoUInt8),
(149 : go.GoUInt8),
(180 : go.GoUInt8),
(66 : go.GoUInt8),
(156 : go.GoUInt8),
(100 : go.GoUInt8),
(129 : go.GoUInt8),
(57 : go.GoUInt8),
(5 : go.GoUInt8),
(63 : go.GoUInt8),
(181 : go.GoUInt8),
(33 : go.GoUInt8),
(248 : go.GoUInt8),
(40 : go.GoUInt8),
(175 : go.GoUInt8),
(96 : go.GoUInt8),
(107 : go.GoUInt8),
(77 : go.GoUInt8),
(61 : go.GoUInt8),
(186 : go.GoUInt8),
(161 : go.GoUInt8),
(75 : go.GoUInt8),
(94 : go.GoUInt8),
(119 : go.GoUInt8),
(239 : go.GoUInt8),
(231 : go.GoUInt8),
(89 : go.GoUInt8),
(40 : go.GoUInt8),
(254 : go.GoUInt8),
(29 : go.GoUInt8),
(193 : go.GoUInt8),
(39 : go.GoUInt8),
(162 : go.GoUInt8),
(255 : go.GoUInt8),
(168 : go.GoUInt8),
(222 : go.GoUInt8),
(51 : go.GoUInt8),
(72 : go.GoUInt8),
(179 : go.GoUInt8),
(193 : go.GoUInt8),
(133 : go.GoUInt8),
(106 : go.GoUInt8),
(66 : go.GoUInt8),
(155 : go.GoUInt8),
(249 : go.GoUInt8),
(126 : go.GoUInt8),
(126 : go.GoUInt8),
(49 : go.GoUInt8),
(194 : go.GoUInt8),
(229 : go.GoUInt8),
(189 : go.GoUInt8),
(102 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L39"
        (@:checkr _p ?? throw "null pointer dereference")._y.setBytes((new go.Slice<go.GoUInt8>(66, 66, ...[
(1 : go.GoUInt8),
(24 : go.GoUInt8),
(57 : go.GoUInt8),
(41 : go.GoUInt8),
(106 : go.GoUInt8),
(120 : go.GoUInt8),
(154 : go.GoUInt8),
(59 : go.GoUInt8),
(192 : go.GoUInt8),
(4 : go.GoUInt8),
(92 : go.GoUInt8),
(138 : go.GoUInt8),
(95 : go.GoUInt8),
(180 : go.GoUInt8),
(44 : go.GoUInt8),
(125 : go.GoUInt8),
(27 : go.GoUInt8),
(217 : go.GoUInt8),
(152 : go.GoUInt8),
(245 : go.GoUInt8),
(68 : go.GoUInt8),
(73 : go.GoUInt8),
(87 : go.GoUInt8),
(155 : go.GoUInt8),
(68 : go.GoUInt8),
(104 : go.GoUInt8),
(23 : go.GoUInt8),
(175 : go.GoUInt8),
(189 : go.GoUInt8),
(23 : go.GoUInt8),
(39 : go.GoUInt8),
(62 : go.GoUInt8),
(102 : go.GoUInt8),
(44 : go.GoUInt8),
(151 : go.GoUInt8),
(238 : go.GoUInt8),
(114 : go.GoUInt8),
(153 : go.GoUInt8),
(94 : go.GoUInt8),
(244 : go.GoUInt8),
(38 : go.GoUInt8),
(64 : go.GoUInt8),
(197 : go.GoUInt8),
(80 : go.GoUInt8),
(185 : go.GoUInt8),
(1 : go.GoUInt8),
(63 : go.GoUInt8),
(173 : go.GoUInt8),
(7 : go.GoUInt8),
(97 : go.GoUInt8),
(53 : go.GoUInt8),
(60 : go.GoUInt8),
(112 : go.GoUInt8),
(134 : go.GoUInt8),
(162 : go.GoUInt8),
(114 : go.GoUInt8),
(194 : go.GoUInt8),
(64 : go.GoUInt8),
(136 : go.GoUInt8),
(190 : go.GoUInt8),
(148 : go.GoUInt8),
(118 : go.GoUInt8),
(159 : go.GoUInt8),
(209 : go.GoUInt8),
(102 : go.GoUInt8),
(80 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L40"
        (@:checkr _p ?? throw "null pointer dereference")._z.one();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L41"
        return _p;
    }
}
