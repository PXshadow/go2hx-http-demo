package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.nistec.Nistec.T_p384Table_asInterface) class T_p384Table_static_extension {
    @:keep
    @:tdfield
    static public function select( _table:go.Ref<go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table>, _p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point>, _n:go.GoUInt8):Void {
        @:recv var _table:go.Ref<go._internal.crypto.internal.nistec.Nistec_t_p384table.T_p384Table> = _table;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L331"
        if ((_n >= (16 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L332"
            throw new go.AnyInterface(("nistec: internal error: p384Table called with out-of-bounds value" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L334"
        _p.set(go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L335"
        {
            var _i = ((1 : go.GoUInt8) : go.GoUInt8);
            while ((_i < (16 : go.GoUInt8) : Bool)) {
                var _cond = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_i, _n) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L337"
                _p.select(_table[((_i - (1 : go.GoUInt8) : go.GoUInt8) : go.GoInt)], _p, _cond);
                _i++;
            };
        };
    }
}
