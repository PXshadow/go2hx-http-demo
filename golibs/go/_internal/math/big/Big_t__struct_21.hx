package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
@:local @:using(go._internal.math.big.Big_t__struct_21_static_extension.T__struct_21_static_extension) @:using(go._internal.math.big.Big_t__struct_21_static_extension.T__struct_21_static_extension) typedef T__struct_21 = {
    @:embedded
    public var once : go._internal.sync.Sync_once.Once;
    public var _v : go.Ref<go._internal.math.big.Big_float_.Float_>;
};
