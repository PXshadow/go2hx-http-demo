package go._internal.math;
import go._internal.math.bits.Bits;
function float32bits(_f:go.GoFloat32):go.GoUInt32 {
        final bits = haxe.io.Bytes.alloc(4);
        bits.setFloat(0, _f.toBasic());
        return (bits.get(0)) | (bits.get(1) << 8) | (bits.get(2) << 16) | (bits.get(3) << 24);
    }
