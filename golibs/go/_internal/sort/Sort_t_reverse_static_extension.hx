package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.sort.Sort.T_reverse_asInterface) class T_reverse_static_extension {
    @:keep
    @:tdfield
    static public function less( _r:go._internal.sort.Sort_t_reverse.T_reverse, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _r:go._internal.sort.Sort_t_reverse.T_reverse = _r?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L93"
        return _r.interface_.less(_j, _i);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function swap( __self__:go._internal.sort.Sort_t_reverse.T_reverse, _0:go.GoInt, _1:go.GoInt):Void return @:_5 __self__.swap(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function len( __self__:go._internal.sort.Sort_t_reverse.T_reverse):go.GoInt return @:_5 __self__.len();
}
