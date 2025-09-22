package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.nistec.Nistec.P256Point_asInterface) class P256Point_static_extension {
    @:keep
    @:tdfield
    static public function scalarBaseMult( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L415"
        if ((_scalar.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L416"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid scalar length" : go.GoString)) };
        };
        var _tables = _p._generatorTable();
        var _t = go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L427"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point());
        var _tableIndex = (63 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L429"
        if (_scalar != null) for (__0 => _byte in _scalar) {
            var _windowValue = (_byte >> (4i64 : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L431"
            _tables[(_tableIndex : go.GoInt)].select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L432"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L433"
            _tableIndex--;
            _windowValue = (_byte & (15 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L436"
            _tables[(_tableIndex : go.GoInt)].select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L437"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L438"
            _tableIndex--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L441"
        return { _0 : _p, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _generatorTable( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table>> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L395"
        go._internal.crypto.internal.nistec.Nistec__p256generatortableonce._p256GeneratorTableOnce.do_(function():Void {
            go._internal.crypto.internal.nistec.Nistec__p256generatortable._p256GeneratorTable = (go.Go.setRef(new go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table>(64, 64, ...[for (i in 0 ... (64 > 64 ? 64 : 64 : go.GoInt).toBasic()) new go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table(15, 15, ...[for (i in 0 ... 15) (null : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>)])]), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotnistec_t_p256tabledott_p256table.__type__godot_internaldotcryptodotinternaldotnistecdotNistec_t_p256tabledotT_p256Table }, 64) })) : go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table>>);
            var _base = go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point().setGenerator();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L398"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (64 : go.GoInt) : Bool)) {
                    go._internal.crypto.internal.nistec.Nistec__p256generatortable._p256GeneratorTable[(_i : go.GoInt)][(0 : go.GoInt)] = go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point().set(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L400"
                    {
                        var _j = (1 : go.GoInt);
                        while ((_j < (15 : go.GoInt) : Bool)) {
                            go._internal.crypto.internal.nistec.Nistec__p256generatortable._p256GeneratorTable[(_i : go.GoInt)][(_j : go.GoInt)] = go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point().add(go._internal.crypto.internal.nistec.Nistec__p256generatortable._p256GeneratorTable[(_i : go.GoInt)][(_j - (1 : go.GoInt) : go.GoInt)], _base);
                            _j++;
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L403"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L404"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L405"
                    _base.double(_base);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L406"
                    _base.double(_base);
                    _i++;
                };
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L409"
        return go._internal.crypto.internal.nistec.Nistec__p256generatortable._p256GeneratorTable;
    }
    @:keep
    @:tdfield
    static public function scalarMult( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        var _table = (new go.GoArray<go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>>(15, 15, ...[
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point(),
go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point()]) : go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L351"
        _table[(0 : go.GoInt)].set(_q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L352"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (15 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L353"
                _table[(_i : go.GoInt)].double(_table[(_i / (2 : go.GoInt) : go.GoInt)]);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L354"
                _table[(_i + (1 : go.GoInt) : go.GoInt)].add(_table[(_i : go.GoInt)], _q);
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        var _t = go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L360"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L361"
        if (_scalar != null) for (_i => _byte in _scalar) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L364"
            if (_i != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L365"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L366"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L367"
                _p.double(_p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L368"
                _p.double(_p);
            };
            var _windowValue = (_byte >> (4i64 : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L372"
            _table.select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L373"
            _p.add(_p, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L375"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L376"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L377"
            _p.double(_p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L378"
            _p.double(_p);
            _windowValue = (_byte & (15 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L381"
            _table.select(_t, _windowValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L382"
            _p.add(_p, _t);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L385"
        return { _0 : _p, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function select( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L319"
        (@:checkr _q ?? throw "null pointer dereference")._x.select((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._x, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L320"
        (@:checkr _q ?? throw "null pointer dereference")._y.select((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._y, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L321"
        (@:checkr _q ?? throw "null pointer dereference")._z.select((@:checkr _p1 ?? throw "null pointer dereference")._z, (@:checkr _p2 ?? throw "null pointer dereference")._z, _cond);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L322"
        return _q;
    }
    @:keep
    @:tdfield
    static public function double( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _q;
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).square((@:checkr _p ?? throw "null pointer dereference")._x);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).square((@:checkr _p ?? throw "null pointer dereference")._y);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).square((@:checkr _p ?? throw "null pointer dereference")._z);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, (@:checkr _p ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L280"
        _t3.add(_t3, _t3);
        var _z3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, (@:checkr _p ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L282"
        _z3.add(_z3, _z3);
        var _y3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul(go._internal.crypto.internal.nistec.Nistec__p256b._p256B(), _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L284"
        _y3.sub(_y3, _z3);
        var _x3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).add(_y3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L286"
        _y3.add(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L287"
        _x3.sub(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L288"
        _y3.add(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L289"
        _y3.mul(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L290"
        _x3.mul(_x3, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L291"
        _t3.add(_t2, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L292"
        _t2.add(_t2, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L293"
        _z3.mul(go._internal.crypto.internal.nistec.Nistec__p256b._p256B(), _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L294"
        _z3.sub(_z3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L295"
        _z3.sub(_z3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L296"
        _t3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L297"
        _z3.add(_z3, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L298"
        _t3.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L299"
        _t0.add(_t3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L300"
        _t0.sub(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L301"
        _t0.mul(_t0, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L302"
        _y3.add(_y3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L303"
        _t0.mul((@:checkr _p ?? throw "null pointer dereference")._y, (@:checkr _p ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L304"
        _t0.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L305"
        _z3.mul(_t0, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L306"
        _x3.sub(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L307"
        _z3.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L308"
        _z3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L309"
        _z3.add(_z3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L311"
        (@:checkr _q ?? throw "null pointer dereference")._x.set(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L312"
        (@:checkr _q ?? throw "null pointer dereference")._y.set(_y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L313"
        (@:checkr _q ?? throw "null pointer dereference")._z.set(_z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L314"
        return _q;
    }
    @:keep
    @:tdfield
    static public function add( _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> {
        @:recv var _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _q;
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._x);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._y);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p1 ?? throw "null pointer dereference")._z, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).add((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p1 ?? throw "null pointer dereference")._y);
        var _t4 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L226"
        _t3.mul(_t3, _t4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L227"
        _t4.add(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L228"
        _t3.sub(_t3, _t4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L229"
        _t4.add((@:checkr _p1 ?? throw "null pointer dereference")._y, (@:checkr _p1 ?? throw "null pointer dereference")._z);
        var _x3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._y, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L231"
        _t4.mul(_t4, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L232"
        _x3.add(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L233"
        _t4.sub(_t4, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L234"
        _x3.add((@:checkr _p1 ?? throw "null pointer dereference")._x, (@:checkr _p1 ?? throw "null pointer dereference")._z);
        var _y3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).add((@:checkr _p2 ?? throw "null pointer dereference")._x, (@:checkr _p2 ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L236"
        _x3.mul(_x3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L237"
        _y3.add(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L238"
        _y3.sub(_x3, _y3);
        var _z3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul(go._internal.crypto.internal.nistec.Nistec__p256b._p256B(), _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L240"
        _x3.sub(_y3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L241"
        _z3.add(_x3, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L242"
        _x3.add(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L243"
        _z3.sub(_t1, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L244"
        _x3.add(_t1, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L245"
        _y3.mul(go._internal.crypto.internal.nistec.Nistec__p256b._p256B(), _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L246"
        _t1.add(_t2, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L247"
        _t2.add(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L248"
        _y3.sub(_y3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L249"
        _y3.sub(_y3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L250"
        _t1.add(_y3, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L251"
        _y3.add(_t1, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L252"
        _t1.add(_t0, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L253"
        _t0.add(_t1, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L254"
        _t0.sub(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L255"
        _t1.mul(_t4, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L256"
        _t2.mul(_t0, _y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L257"
        _y3.mul(_x3, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L258"
        _y3.add(_y3, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L259"
        _x3.mul(_t3, _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L260"
        _x3.sub(_x3, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L261"
        _z3.mul(_t4, _z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L262"
        _t1.mul(_t3, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L263"
        _z3.add(_z3, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L265"
        (@:checkr _q ?? throw "null pointer dereference")._x.set(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L266"
        (@:checkr _q ?? throw "null pointer dereference")._y.set(_y3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L267"
        (@:checkr _q ?? throw "null pointer dereference")._z.set(_z3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L268"
        return _q;
    }
    @:keep
    @:tdfield
    static public function _bytesCompressed( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L200"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L201"
            return ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        var _y = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._y, _zinv);
        var _buf = ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((2 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _buf[(0 : go.GoInt)] = (_buf[(0 : go.GoInt)] | ((_y.bytes()[(31 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
        _buf = (_buf.__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L213"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytesCompressed( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(33, 33).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L196"
        return _p._bytesCompressed((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 33) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function _bytesX( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L179"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L180"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("P256 point is the point at infinity" : go.GoString)) };
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L186"
        return { _0 : ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function bytesX( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L175"
        return _p._bytesX((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function _bytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L155"
        if ((@:checkr _p ?? throw "null pointer dereference")._z.isZero() == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L156"
            return ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zinv = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).invert((@:checkr _p ?? throw "null pointer dereference")._z);
        var _x = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._x, _zinv);
        var _y = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).mul((@:checkr _p ?? throw "null pointer dereference")._y, _zinv);
        var _buf = ((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((4 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(_x.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(_y.bytes() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L166"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Slice<go.GoUInt8> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(65, 65).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L151"
        return _p._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 65) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function setBytes( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L59"
        if (((_b.length == (1 : go.GoInt)) && (_b[(0 : go.GoInt)] == (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L62"
            return { _0 : _p.set(go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point()), _1 : (null : go.Error) };
        } else if (((_b.length == (65 : go.GoInt)) && (_b[(0 : go.GoInt)] == (4 : go.GoUInt8)) : Bool)) {
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).setBytes((_b.__slice__((1 : go.GoInt), (33 : go.GoInt)) : go.Slice<go.GoUInt8>)), _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L67"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L68"
                return { _0 : null, _1 : _err };
            };
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).setBytes((_b.__slice__((33 : go.GoInt)) : go.Slice<go.GoUInt8>)), _y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L71"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L72"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L74"
            {
                var _err = (go._internal.crypto.internal.nistec.Nistec__p256checkoncurve._p256CheckOnCurve(_x, _y) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L75"
                    return { _0 : null, _1 : _err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L77"
            (@:checkr _p ?? throw "null pointer dereference")._x.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L78"
            (@:checkr _p ?? throw "null pointer dereference")._y.set(_y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L79"
            (@:checkr _p ?? throw "null pointer dereference")._z.one();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L80"
            return { _0 : _p, _1 : (null : go.Error) };
        } else if (((_b.length == (33 : go.GoInt)) && (((_b[(0 : go.GoInt)] == (2 : go.GoUInt8)) || (_b[(0 : go.GoInt)] == (3 : go.GoUInt8)) : Bool)) : Bool)) {
            var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).setBytes((_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)), _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L85"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L86"
                return { _0 : null, _1 : _err };
            };
            var _y = go._internal.crypto.internal.nistec.Nistec__p256polynomial._p256Polynomial((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>), _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L91"
            if (!go._internal.crypto.internal.nistec.Nistec__p256sqrt._p256Sqrt(_y, _y)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L92"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P256 compressed point encoding" : go.GoString)) };
            };
            var _otherRoot = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L98"
            _otherRoot.sub(_otherRoot, _y);
            var _cond = ((_y.bytes()[(31 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) ^ (_b[(0 : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L100"
            _y.select(_otherRoot, _y, (_cond : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L102"
            (@:checkr _p ?? throw "null pointer dereference")._x.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L103"
            (@:checkr _p ?? throw "null pointer dereference")._y.set(_y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L104"
            (@:checkr _p ?? throw "null pointer dereference")._z.one();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L105"
            return { _0 : _p, _1 : (null : go.Error) };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L108"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P256 point encoding" : go.GoString)) };
        };
    }
    @:keep
    @:tdfield
    static public function set( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>, _q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L48"
        (@:checkr _p ?? throw "null pointer dereference")._x.set((@:checkr _q ?? throw "null pointer dereference")._x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L49"
        (@:checkr _p ?? throw "null pointer dereference")._y.set((@:checkr _q ?? throw "null pointer dereference")._y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L50"
        (@:checkr _p ?? throw "null pointer dereference")._z.set((@:checkr _q ?? throw "null pointer dereference")._z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L51"
        return _p;
    }
    @:keep
    @:tdfield
    static public function setGenerator( _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> {
        @:recv var _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L40"
        (@:checkr _p ?? throw "null pointer dereference")._x.setBytes((new go.Slice<go.GoUInt8>(32, 32, ...[
(107 : go.GoUInt8),
(23 : go.GoUInt8),
(209 : go.GoUInt8),
(242 : go.GoUInt8),
(225 : go.GoUInt8),
(44 : go.GoUInt8),
(66 : go.GoUInt8),
(71 : go.GoUInt8),
(248 : go.GoUInt8),
(188 : go.GoUInt8),
(230 : go.GoUInt8),
(229 : go.GoUInt8),
(99 : go.GoUInt8),
(164 : go.GoUInt8),
(64 : go.GoUInt8),
(242 : go.GoUInt8),
(119 : go.GoUInt8),
(3 : go.GoUInt8),
(125 : go.GoUInt8),
(129 : go.GoUInt8),
(45 : go.GoUInt8),
(235 : go.GoUInt8),
(51 : go.GoUInt8),
(160 : go.GoUInt8),
(244 : go.GoUInt8),
(161 : go.GoUInt8),
(57 : go.GoUInt8),
(69 : go.GoUInt8),
(216 : go.GoUInt8),
(152 : go.GoUInt8),
(194 : go.GoUInt8),
(150 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L41"
        (@:checkr _p ?? throw "null pointer dereference")._y.setBytes((new go.Slice<go.GoUInt8>(32, 32, ...[
(79 : go.GoUInt8),
(227 : go.GoUInt8),
(66 : go.GoUInt8),
(226 : go.GoUInt8),
(254 : go.GoUInt8),
(26 : go.GoUInt8),
(127 : go.GoUInt8),
(155 : go.GoUInt8),
(142 : go.GoUInt8),
(231 : go.GoUInt8),
(235 : go.GoUInt8),
(74 : go.GoUInt8),
(124 : go.GoUInt8),
(15 : go.GoUInt8),
(158 : go.GoUInt8),
(22 : go.GoUInt8),
(43 : go.GoUInt8),
(206 : go.GoUInt8),
(51 : go.GoUInt8),
(87 : go.GoUInt8),
(107 : go.GoUInt8),
(49 : go.GoUInt8),
(94 : go.GoUInt8),
(206 : go.GoUInt8),
(203 : go.GoUInt8),
(182 : go.GoUInt8),
(64 : go.GoUInt8),
(104 : go.GoUInt8),
(55 : go.GoUInt8),
(191 : go.GoUInt8),
(81 : go.GoUInt8),
(245 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L42"
        (@:checkr _p ?? throw "null pointer dereference")._z.one();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L43"
        return _p;
    }
}
