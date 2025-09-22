package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _initialize(_key:go.Ref<go.GoArray<go.GoUInt8>>, _m:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>):Void {
        (@:checkr _m ?? throw "null pointer dereference")._r[(0 : go.GoInt)] = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_key.__slice__((0 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)) & (1152921487695413247i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _m ?? throw "null pointer dereference")._r[(1 : go.GoInt)] = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_key.__slice__((8 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)) & (1152921487695413244i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _m ?? throw "null pointer dereference")._s[(0 : go.GoInt)] = go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_key.__slice__((16 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>));
        (@:checkr _m ?? throw "null pointer dereference")._s[(1 : go.GoInt)] = go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_key.__slice__((24 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>));
    }
