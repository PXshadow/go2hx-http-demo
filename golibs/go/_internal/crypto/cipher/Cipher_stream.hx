package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:interface typedef Stream = go.StructType & {
    /**
        * XORKeyStream XORs each byte in the given slice with a byte from the
        * cipher's key stream. Dst and src must overlap entirely or not at all.
        * 
        * If len(dst) < len(src), XORKeyStream should panic. It is acceptable
        * to pass a dst bigger than src, and in that case, XORKeyStream will
        * only update dst[:len(src)] and will not touch the rest of dst.
        * 
        * Multiple calls to XORKeyStream behave as if the concatenation of
        * the src buffers was passed in a single run. That is, Stream
        * maintains state and does not reset at each XORKeyStream call.
        
        
    **/
    @:interfacetypeffun
    public dynamic function xORKeyStream(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void;
};
