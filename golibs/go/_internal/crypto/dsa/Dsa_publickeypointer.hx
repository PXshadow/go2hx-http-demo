package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
@:keep @:follow @:using(go._internal.crypto.dsa.Dsa_publickey_static_extension.PublicKey_static_extension) @:using(go._internal.crypto.dsa.Dsa_publickeypointer_static_extension.PublicKeyPointer_static_extension) typedef PublicKeyPointer = go.Pointer<go._internal.crypto.dsa.Dsa_publickey.PublicKey>;
