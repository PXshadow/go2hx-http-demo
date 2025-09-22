package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
@:keep @:follow @:using(go._internal.crypto.dsa.Dsa_privatekey_static_extension.PrivateKey_static_extension) @:using(go._internal.crypto.dsa.Dsa_privatekeypointer_static_extension.PrivateKeyPointer_static_extension) typedef PrivateKeyPointer = go.Pointer<go._internal.crypto.dsa.Dsa_privatekey.PrivateKey>;
