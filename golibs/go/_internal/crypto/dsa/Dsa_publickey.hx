package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
@:structInit @:using(go._internal.crypto.dsa.Dsa_publickey_static_extension.PublicKey_static_extension) @:using(go._internal.crypto.dsa.Dsa_publickey_static_extension.PublicKey_static_extension) class PublicKey {
    @:embedded
    public var parameters : go._internal.crypto.dsa.Dsa_parameters.Parameters = ({} : go._internal.crypto.dsa.Dsa_parameters.Parameters);
    public var y : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public function new(?parameters:go._internal.crypto.dsa.Dsa_parameters.Parameters, ?y:go.Ref<go._internal.math.big.Big_int_.Int_>) {
        if (parameters != null) this.parameters = parameters;
        if (y != null) this.y = y;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "parameters", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdsadotdsa_parametersdotparameters.__type__godot_internaldotcryptodotdsadotDsa_parametersdotParameters }, optional : false }, { name : "y", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }])));
    public function __copy__() {
        return new PublicKey(parameters, y);
    }
}
