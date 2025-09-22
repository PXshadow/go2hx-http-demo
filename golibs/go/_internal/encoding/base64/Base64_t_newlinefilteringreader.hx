package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.encoding.base64.Base64_t_newlinefilteringreader_static_extension.T_newlineFilteringReader_static_extension) @:using(go._internal.encoding.base64.Base64_t_newlinefilteringreader_static_extension.T_newlineFilteringReader_static_extension) class T_newlineFilteringReader {
    public var _wrapped : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public function new(?_wrapped:go._internal.io.Io_reader.Reader) {
        if (_wrapped != null) this._wrapped = _wrapped;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_wrapped", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }])));
    public function __copy__() {
        return new T_newlineFilteringReader(_wrapped);
    }
}
