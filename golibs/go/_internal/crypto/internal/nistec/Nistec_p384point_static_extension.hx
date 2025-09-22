package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.nistec.Nistec.P384Point_asInterface) class P384Point_static_extension {
    @:keep
    @:tdfield
    static public function scalarBaseMult( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L413"
        if ((_scalar.length) != ((48 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L414"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid scalar length" : go.GoString)) };
        };
        var _tables = _p._generatorTable();
        var _t = go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L425"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point());
        var _tableIndex = (95 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L427"
        if (_scalar != null) for (__0 => _byte in _scalar) {
            var _windowValue = (_byte >> (4i64 : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L429"
            _tables[(_tableIndex : go.GoInt)].select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L430"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L431"
            _tableIndex--;
            _windowValue = (_byte & (15 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L434"
            _tables[(_tableIndex : go.GoInt)].select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L435"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L436"
            _tableIndex--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L439"
        return { _0 : _p, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _generatorTable( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table>> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L393"
        go._internal.crypto.internal.nistec.Nistec__p384generatortableonce._p384GeneratorTableOnce.do_(function():Void {
            go._internal.crypto.internal.nistec.Nistec__p384generatortable._p384GeneratorTable = (go.Go.setRef(new go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table>(96, 96, ...[for (i in 0 ... (96 > 96 ? 96 : 96 : go.GoInt).toBasic()) new go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table(15, 15, ...[for (i in 0 ... 15) (null : go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>)])]), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotnistec_t_p384tabledott_p384table.__type__godot_internaldotcryptodotinternaldotnistecdotNistec_t_p384tabledotT_p384Table }, 96) })) : go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table>>);
            var _base = go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point().setGenerator();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L396"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (96 : go.GoInt) : Bool)) {
                    go._internal.crypto.internal.nistec.Nistec__p384generatortable._p384GeneratorTable[(_i : go.GoInt)][(0 : go.GoInt)] = go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point().set(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L398"
                    {
                        var _j = (1 : go.GoInt);
                        while ((_j < (15 : go.GoInt) : Bool)) {
                            go._internal.crypto.internal.nistec.Nistec__p384generatortable._p384GeneratorTable[(_i : go.GoInt)][(_j : go.GoInt)] = go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point().add(go._internal.crypto.internal.nistec.Nistec__p384generatortable._p384GeneratorTable[(_i : go.GoInt)][(_j - (1 : go.GoInt) : go.GoInt)], _base);
                            _j++;
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L401"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L402"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L403"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L404"
                    _base.double(_base);
                    _i++;
                };
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L407"
        return go._internal.crypto.internal.nistec.Nistec__p384generatortable._p384GeneratorTable;
    }
    @:keep
    @:tdfield
    static public function scalarMult( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        var _table = (new go.GoArray<go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>>(15, 15, ...[
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point(),
go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point()]) : go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L349"
        _table[(0 : go.GoInt)].set(_q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L350"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (15 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L351"
                _table[(_i : go.GoInt)].double(_table[(_i / (2 : go.GoInt) : go.GoInt)]);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L352"
                _table[(_i + (1 : go.GoInt) : go.GoInt)].add(_table[(_i : go.GoInt)], _q);
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        var _t = go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L358"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L359"
        if (_scalar != null) for (_i => _byte in _scalar) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L362"
            if (_i != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L363"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L364"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L365"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L366"
                _p.double(_p);
            };
            var _windowValue = (_byte >> (4i64 : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L370"
            _table.select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L371"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L373"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L374"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L375"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L376"
            _p.double(_p);
            _windowValue = (_byte & (15 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L379"
            _table.select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L380"
            _p.add(_p, _t);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L383"
        return { _0 : _p, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function select( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L317"
        (@:checkr _q ?? throw "null pointer dereference")._x.select((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._x, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L318"
        (@:checkr _q ?? throw "null pointer dereference")._y.select((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._y, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L319"
        (@:checkr _q ?? throw "null pointer dereference")._z.select((@:checkr _p1 ?? throw "null pointer dereference")._z, (@:checkr _p2 ?? throw "null pointer dereference")._z, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L320"
        return _q;
    }
    @:keep
    @:tdfield
    static public function double( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _q;
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).square((@:checkr _p ?? throw "null pointer dereference")._x);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).square((@:checkr _p ?? throw "null pointer dereference")._y);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).square((@:checkr _p ?? throw "null pointer dereference")._z);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, (@:checkr _p ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L278"
        _t3.add(_t3, _t3);
        var _z3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, (@:checkr _p ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L280"
        _z3.add(_z3, _z3);
        var _y3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul(go._internal.crypto.internal.nistec.Nistec__p384b._p384B(), _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L282"
        _y3.sub(_y3, _z3);
        var _x3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).add(_y3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L284"
        _y3.add(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L285"
        _x3.sub(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L286"
        _y3.add(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L287"
        _y3.mul(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L288"
        _x3.mul(_x3, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L289"
        _t3.add(_t2, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L290"
        _t2.add(_t2, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L291"
        _z3.mul(go._internal.crypto.internal.nistec.Nistec__p384b._p384B(), _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L292"
        _z3.sub(_z3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L293"
        _z3.sub(_z3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L294"
        _t3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L295"
        _z3.add(_z3, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L296"
        _t3.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L297"
        _t0.add(_t3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L298"
        _t0.sub(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L299"
        _t0.mul(_t0, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L300"
        _y3.add(_y3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L301"
        _t0.mul((@:checkr _p ?? throw "null pointer dereference")._y, (@:checkr _p ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L302"
        _t0.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L303"
        _z3.mul(_t0, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L304"
        _x3.sub(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L305"
        _z3.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L306"
        _z3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L307"
        _z3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L309"
        (@:checkr _q ?? throw "null pointer dereference")._x.set(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L310"
        (@:checkr _q ?? throw "null pointer dereference")._y.set(_y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L311"
        (@:checkr _q ?? throw "null pointer dereference")._z.set(_z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L312"
        return _q;
    }
    @:keep
    @:tdfield
    static public function add( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _q;
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._x);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._y);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._z, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).add((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p1 ?? throw "null pointer dereference")._y);
        var _t4 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L224"
        _t3.mul(_t3, _t4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L225"
        _t4.add(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L226"
        _t3.sub(_t3, _t4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L227"
        _t4.add((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p1 ?? throw "null pointer dereference")._z);
        var _x3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L229"
        _t4.mul(_t4, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L230"
        _x3.add(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L231"
        _t4.sub(_t4, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L232"
        _x3.add((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p1 ?? throw "null pointer dereference")._z);
        var _y3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L234"
        _x3.mul(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L235"
        _y3.add(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L236"
        _y3.sub(_x3, _y3);
        var _z3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul(go._internal.crypto.internal.nistec.Nistec__p384b._p384B(), _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L238"
        _x3.sub(_y3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L239"
        _z3.add(_x3, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L240"
        _x3.add(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L241"
        _z3.sub(_t1, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L242"
        _x3.add(_t1, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L243"
        _y3.mul(go._internal.crypto.internal.nistec.Nistec__p384b._p384B(), _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L244"
        _t1.add(_t2, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L245"
        _t2.add(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L246"
        _y3.sub(_y3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L247"
        _y3.sub(_y3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L248"
        _t1.add(_y3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L249"
        _y3.add(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L250"
        _t1.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L251"
        _t0.add(_t1, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L252"
        _t0.sub(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L253"
        _t1.mul(_t4, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L254"
        _t2.mul(_t0, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L255"
        _y3.mul(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L256"
        _y3.add(_y3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L257"
        _x3.mul(_t3, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L258"
        _x3.sub(_x3, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L259"
        _z3.mul(_t4, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L260"
        _t1.mul(_t3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L261"
        _z3.add(_z3, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L263"
        (@:checkr _q ?? throw "null pointer dereference")._x.set(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L264"
        (@:checkr _q ?? throw "null pointer dereference")._y.set(_y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L265"
        (@:checkr _q ?? throw "null pointer dereference")._z.set(_z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L266"
        return _q;
    }
    @:keep
    @:tdfield
    static public function _bytesCompressed( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L198"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L199"
            return ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        var _y = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._y, _zinv);
        var _buf = ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((2 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _buf[(0 : go.GoInt)] = (_buf[(0 : go.GoInt)] | ((_y.bytes()[(47 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
        _buf = (_buf.__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L211"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytesCompressed( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(49, 49).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L194"
        return _p._bytesCompressed((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 49) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function _bytesX( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L177"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L178"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("P384 point is the point at infinity" : go.GoString)) };
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L184"
        return { _0 : ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function bytesX( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(48, 48).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L173"
        return _p._bytesX((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 48) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function _bytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L153"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L154"
            return ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        var _y = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).mul((@:checkr _p ?? throw "null pointer dereference")._y, _zinv);
        var _buf = ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((4 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(_y.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L164"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(97, 97).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L149"
        return _p._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 97) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function setBytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L57"
        if (((_b.length == (1 : go.GoInt)) && (_b[(0 : go.GoInt)] == (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L60"
            return { _0 : _p.set(go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point()), _1 : (null : go.Error) };
        } else if (((_b.length == (97 : go.GoInt)) && (_b[(0 : go.GoInt)] == (4 : go.GoUInt8)) : Bool)) {
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).setBytes((_b.__slice__((1 : go.GoInt), (49 : go.GoInt)) : go.Slice<go.GoUInt8>)), _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L65"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L66"
                return { _0 : null, _1 : _err };
            };
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).setBytes((_b.__slice__((49 : go.GoInt)) : go.Slice<go.GoUInt8>)), _y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L69"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L70"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L72"
            {
                var _err = (go._internal.crypto.internal.nistec.Nistec__p384checkoncurve._p384CheckOnCurve(_x, _y) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L73"
                    return { _0 : null, _1 : _err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L75"
            (@:checkr _p ?? throw "null pointer dereference")._x.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L76"
            (@:checkr _p ?? throw "null pointer dereference")._y.set(_y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L77"
            (@:checkr _p ?? throw "null pointer dereference")._z.one();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L78"
            return { _0 : _p, _1 : (null : go.Error) };
        } else if (((_b.length == (49 : go.GoInt)) && (((_b[(0 : go.GoInt)] == (2 : go.GoUInt8)) || (_b[(0 : go.GoInt)] == (3 : go.GoUInt8)) : Bool)) : Bool)) {
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).setBytes((_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)), _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L83"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L84"
                return { _0 : null, _1 : _err };
            };
            var _y = go._internal.crypto.internal.nistec.Nistec__p384polynomial._p384Polynomial((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>), _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L89"
            if (!go._internal.crypto.internal.nistec.Nistec__p384sqrt._p384Sqrt(_y, _y)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L90"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P384 compressed point encoding" : go.GoString)) };
            };
            var _otherRoot = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L96"
            _otherRoot.sub(_otherRoot, _y);
            var _cond = ((_y.bytes()[(47 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) ^ (_b[(0 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L98"
            _y.select(_otherRoot, _y, (_cond : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L100"
            (@:checkr _p ?? throw "null pointer dereference")._x.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L101"
            (@:checkr _p ?? throw "null pointer dereference")._y.set(_y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L102"
            (@:checkr _p ?? throw "null pointer dereference")._z.one();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L103"
            return { _0 : _p, _1 : (null : go.Error) };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L106"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P384 point encoding" : go.GoString)) };
        };
    }
    @:keep
    @:tdfield
    static public function set( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L46"
        (@:checkr _p ?? throw "null pointer dereference")._x.set((@:checkr _q ?? throw "null pointer dereference")._x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L47"
        (@:checkr _p ?? throw "null pointer dereference")._y.set((@:checkr _q ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L48"
        (@:checkr _p ?? throw "null pointer dereference")._z.set((@:checkr _q ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L49"
        return _p;
    }
    @:keep
    @:tdfield
    static public function setGenerator( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L38"
        (@:checkr _p ?? throw "null pointer dereference")._x.setBytes((new go.Slice<go.GoUInt8>(48, 48, ...[
(170 : go.GoUInt8),
(135 : go.GoUInt8),
(202 : go.GoUInt8),
(34 : go.GoUInt8),
(190 : go.GoUInt8),
(139 : go.GoUInt8),
(5 : go.GoUInt8),
(55 : go.GoUInt8),
(142 : go.GoUInt8),
(177 : go.GoUInt8),
(199 : go.GoUInt8),
(30 : go.GoUInt8),
(243 : go.GoUInt8),
(32 : go.GoUInt8),
(173 : go.GoUInt8),
(116 : go.GoUInt8),
(110 : go.GoUInt8),
(29 : go.GoUInt8),
(59 : go.GoUInt8),
(98 : go.GoUInt8),
(139 : go.GoUInt8),
(167 : go.GoUInt8),
(155 : go.GoUInt8),
(152 : go.GoUInt8),
(89 : go.GoUInt8),
(247 : go.GoUInt8),
(65 : go.GoUInt8),
(224 : go.GoUInt8),
(130 : go.GoUInt8),
(84 : go.GoUInt8),
(42 : go.GoUInt8),
(56 : go.GoUInt8),
(85 : go.GoUInt8),
(2 : go.GoUInt8),
(242 : go.GoUInt8),
(93 : go.GoUInt8),
(191 : go.GoUInt8),
(85 : go.GoUInt8),
(41 : go.GoUInt8),
(108 : go.GoUInt8),
(58 : go.GoUInt8),
(84 : go.GoUInt8),
(94 : go.GoUInt8),
(56 : go.GoUInt8),
(114 : go.GoUInt8),
(118 : go.GoUInt8),
(10 : go.GoUInt8),
(183 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L39"
        (@:checkr _p ?? throw "null pointer dereference")._y.setBytes((new go.Slice<go.GoUInt8>(48, 48, ...[
(54 : go.GoUInt8),
(23 : go.GoUInt8),
(222 : go.GoUInt8),
(74 : go.GoUInt8),
(150 : go.GoUInt8),
(38 : go.GoUInt8),
(44 : go.GoUInt8),
(111 : go.GoUInt8),
(93 : go.GoUInt8),
(158 : go.GoUInt8),
(152 : go.GoUInt8),
(191 : go.GoUInt8),
(146 : go.GoUInt8),
(146 : go.GoUInt8),
(220 : go.GoUInt8),
(41 : go.GoUInt8),
(248 : go.GoUInt8),
(244 : go.GoUInt8),
(29 : go.GoUInt8),
(189 : go.GoUInt8),
(40 : go.GoUInt8),
(154 : go.GoUInt8),
(20 : go.GoUInt8),
(124 : go.GoUInt8),
(233 : go.GoUInt8),
(218 : go.GoUInt8),
(49 : go.GoUInt8),
(19 : go.GoUInt8),
(181 : go.GoUInt8),
(240 : go.GoUInt8),
(184 : go.GoUInt8),
(192 : go.GoUInt8),
(10 : go.GoUInt8),
(96 : go.GoUInt8),
(177 : go.GoUInt8),
(206 : go.GoUInt8),
(29 : go.GoUInt8),
(126 : go.GoUInt8),
(129 : go.GoUInt8),
(157 : go.GoUInt8),
(122 : go.GoUInt8),
(67 : go.GoUInt8),
(29 : go.GoUInt8),
(124 : go.GoUInt8),
(144 : go.GoUInt8),
(234 : go.GoUInt8),
(14 : go.GoUInt8),
(95 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L40"
        (@:checkr _p ?? throw "null pointer dereference")._z.one();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L41"
        return _p;
    }
}
