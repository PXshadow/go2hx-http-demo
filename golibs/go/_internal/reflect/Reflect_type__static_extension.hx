package go._internal.reflect;
@:keep class Type__static_extension {
    @:interfacetypeffun
    static public function out(t:go._internal.reflect.Reflect_type_.Type_, _i:go.GoInt):go._internal.reflect.Reflect_type_.Type_ return t.out(_i);
    @:interfacetypeffun
    static public function numOut(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.numOut();
    @:interfacetypeffun
    static public function numIn(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.numIn();
    @:interfacetypeffun
    static public function numField(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.numField();
    @:interfacetypeffun
    static public function len(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.len();
    @:interfacetypeffun
    static public function key(t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_type_.Type_ return t.key();
    @:interfacetypeffun
    static public function in_(t:go._internal.reflect.Reflect_type_.Type_, _i:go.GoInt):go._internal.reflect.Reflect_type_.Type_ return t.in_(_i);
    @:interfacetypeffun
    static public function fieldByNameFunc(t:go._internal.reflect.Reflect_type_.Type_, _match:go.GoString -> Bool):{ var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; } return t.fieldByNameFunc(_match);
    @:interfacetypeffun
    static public function fieldByName(t:go._internal.reflect.Reflect_type_.Type_, _name:go.GoString):{ var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; } return t.fieldByName(_name);
    @:interfacetypeffun
    static public function fieldByIndex(t:go._internal.reflect.Reflect_type_.Type_, _index:go.Slice<go.GoInt>):go._internal.reflect.Reflect_structfield.StructField return t.fieldByIndex(_index);
    @:interfacetypeffun
    static public function field(t:go._internal.reflect.Reflect_type_.Type_, _i:go.GoInt):go._internal.reflect.Reflect_structfield.StructField return t.field(_i);
    @:interfacetypeffun
    static public function elem(t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_type_.Type_ return t.elem();
    @:interfacetypeffun
    static public function isVariadic(t:go._internal.reflect.Reflect_type_.Type_):Bool return t.isVariadic();
    @:interfacetypeffun
    static public function chanDir(t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_chandir.ChanDir return t.chanDir();
    @:interfacetypeffun
    static public function bits(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.bits();
    @:interfacetypeffun
    static public function comparable_(t:go._internal.reflect.Reflect_type_.Type_):Bool return t.comparable_();
    @:interfacetypeffun
    static public function convertibleTo(t:go._internal.reflect.Reflect_type_.Type_, _u:go._internal.reflect.Reflect_type_.Type_):Bool return t.convertibleTo(_u);
    @:interfacetypeffun
    static public function assignableTo(t:go._internal.reflect.Reflect_type_.Type_, _u:go._internal.reflect.Reflect_type_.Type_):Bool return t.assignableTo(_u);
    @:interfacetypeffun
    static public function implements_(t:go._internal.reflect.Reflect_type_.Type_, _u:go._internal.reflect.Reflect_type_.Type_):Bool return t.implements_(_u);
    @:interfacetypeffun
    static public function kind(t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_kind.Kind return t.kind();
    @:interfacetypeffun
    static public function string(t:go._internal.reflect.Reflect_type_.Type_):go.GoString return t.string();
    @:interfacetypeffun
    static public function size(t:go._internal.reflect.Reflect_type_.Type_):go.GoUIntptr return t.size();
    @:interfacetypeffun
    static public function pkgPath(t:go._internal.reflect.Reflect_type_.Type_):go.GoString return t.pkgPath();
    @:interfacetypeffun
    static public function name(t:go._internal.reflect.Reflect_type_.Type_):go.GoString return t.name();
    @:interfacetypeffun
    static public function numMethod(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.numMethod();
    @:interfacetypeffun
    static public function methodByName(t:go._internal.reflect.Reflect_type_.Type_, _0:go.GoString):{ var _0 : go._internal.reflect.Reflect_method.Method; var _1 : Bool; } return t.methodByName(_0);
    @:interfacetypeffun
    static public function method(t:go._internal.reflect.Reflect_type_.Type_, _0:go.GoInt):go._internal.reflect.Reflect_method.Method return t.method(_0);
    @:interfacetypeffun
    static public function fieldAlign(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.fieldAlign();
    @:interfacetypeffun
    static public function align(t:go._internal.reflect.Reflect_type_.Type_):go.GoInt return t.align();
}
