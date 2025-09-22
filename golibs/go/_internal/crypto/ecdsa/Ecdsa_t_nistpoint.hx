package go._internal.crypto.ecdsa;
@:interface typedef T_nistPoint<T_> = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function bytes<T_>():go.Slice<go.GoUInt8>;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function bytesX<T_>():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function setBytes<T_>(_0:go.Slice<go.GoUInt8>):{ var _0 : T_; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function add<T_>(_0:T_, _1:T_):T_;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function scalarMult<T_>(_0:T_, _1:go.Slice<go.GoUInt8>):{ var _0 : T_; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function scalarBaseMult<T_>(_0:go.Slice<go.GoUInt8>):{ var _0 : T_; var _1 : go.Error; };
};
