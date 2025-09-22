package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
@:interface typedef T_encoder = go.StructType & {
    /**
        * Len returns the number of bytes needed to marshal this element.
        
        
    **/
    @:interfacetypeffun
    public dynamic function len():go.GoInt;
    /**
        * Encode encodes this element by writing Len() bytes to dst.
        
        
    **/
    @:interfacetypeffun
    public dynamic function encode(_dst:go.Slice<go.GoUInt8>):Void;
};
