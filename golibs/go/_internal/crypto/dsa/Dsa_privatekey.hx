package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
@:structInit @:using(go._internal.crypto.dsa.Dsa_privatekey_static_extension.PrivateKey_static_extension) @:using(go._internal.crypto.dsa.Dsa_privatekey_static_extension.PrivateKey_static_extension) class PrivateKey {
    @:embedded
    public var publicKey : go._internal.crypto.dsa.Dsa_publickey.PublicKey = ({} : go._internal.crypto.dsa.Dsa_publickey.PublicKey);
    public var x : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public function new(?publicKey:go._internal.crypto.dsa.Dsa_publickey.PublicKey, ?x:go.Ref<go._internal.math.big.Big_int_.Int_>) {
        if (publicKey != null) this.publicKey = publicKey;
        if (x != null) this.x = x;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "publicKey", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdsadotdsa_publickeydotpublickey.__type__godot_internaldotcryptodotdsadotDsa_publickeydotPublicKey }, optional : false }, { name : "x", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }])));
    public function __copy__() {
        return new PrivateKey(publicKey, x);
    }
}
