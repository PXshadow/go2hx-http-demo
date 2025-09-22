package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.sort.Sort.T_xorshift_asInterface) class T_xorshift_static_extension {
    @:keep
    @:pointer
    @:tdfield
    static public function next( _r:go.Pointer<go._internal.sort.Sort_t_xorshift.T_xorshift>):go.GoUInt64 {
        _r.value = (_r.value ^ ((_r.value << (13i64 : go.GoUInt64) : go._internal.sort.Sort_t_xorshift.T_xorshift)) : go._internal.sort.Sort_t_xorshift.T_xorshift);
        _r.value = (_r.value ^ ((_r.value >> (17i64 : go.GoUInt64) : go._internal.sort.Sort_t_xorshift.T_xorshift)) : go._internal.sort.Sort_t_xorshift.T_xorshift);
        _r.value = (_r.value ^ ((_r.value << (5i64 : go.GoUInt64) : go._internal.sort.Sort_t_xorshift.T_xorshift)) : go._internal.sort.Sort_t_xorshift.T_xorshift);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L69"
        return (_r.value : go.GoUInt64);
    }
}
