package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
var errInvalidPublicKey : go.Error = go._internal.errors.Errors_new_.new_(("crypto/dsa: invalid public key" : go.GoString));
