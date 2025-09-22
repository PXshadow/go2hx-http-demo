package go._internal.hash;
@:keep class Hash_static_extension {
    @:interfacetypeffun
    static public function blockSize(t:go._internal.hash.Hash_hash.Hash):go.GoInt return t.blockSize();
    @:interfacetypeffun
    static public function size(t:go._internal.hash.Hash_hash.Hash):go.GoInt return t.size();
    @:interfacetypeffun
    static public function reset(t:go._internal.hash.Hash_hash.Hash):Void t.reset();
    @:interfacetypeffun
    static public function sum(t:go._internal.hash.Hash_hash.Hash, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return t.sum(_b);
}
