package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(go._internal.mime.Mime_worddecoder_static_extension.WordDecoder_static_extension) @:using(go._internal.mime.Mime_worddecoder_static_extension.WordDecoder_static_extension) class WordDecoder {
    public var charsetReader : (go.GoString, go._internal.io.Io_reader.Reader) -> { var _0 : go._internal.io.Io_reader.Reader; var _1 : go.Error; } = null;
    public function new(?charsetReader:(go.GoString, go._internal.io.Io_reader.Reader) -> { var _0 : go._internal.io.Io_reader.Reader; var _1 : go.Error; }) {
        if (charsetReader != null) this.charsetReader = charsetReader;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "charsetReader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new WordDecoder(charsetReader);
    }
}
