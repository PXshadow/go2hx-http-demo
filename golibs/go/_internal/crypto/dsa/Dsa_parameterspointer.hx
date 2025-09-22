package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
@:keep @:follow @:using(go._internal.crypto.dsa.Dsa_parameters_static_extension.Parameters_static_extension) @:using(go._internal.crypto.dsa.Dsa_parameterspointer_static_extension.ParametersPointer_static_extension) typedef ParametersPointer = go.Pointer<go._internal.crypto.dsa.Dsa_parameters.Parameters>;
