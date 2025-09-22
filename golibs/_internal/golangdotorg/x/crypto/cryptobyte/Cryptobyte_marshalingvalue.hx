package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
@:interface typedef MarshalingValue = go.StructType & {
    /**
        * Marshal is called by Builder.AddValue. It receives a pointer to a builder
        * to marshal itself into. It may return an error that occurred during
        * marshaling, such as unset or invalid values.
        
        
    **/
    @:interfacetypeffun
    public dynamic function marshal(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):go.Error;
};
