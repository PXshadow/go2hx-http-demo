package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
@:structInit @:using(go._internal.mime.quotedprintable.Quotedprintable_reader_static_extension.Reader_static_extension) @:using(go._internal.mime.quotedprintable.Quotedprintable_reader_static_extension.Reader_static_extension) class Reader {
    public var _br : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _rerr : go.Error = (null : go.Error);
    public var _line : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_br:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_rerr:go.Error, ?_line:go.Slice<go.GoUInt8>) {
        if (_br != null) this._br = _br;
        if (_rerr != null) this._rerr = _rerr;
        if (_line != null) this._line = _line;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_br", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "_rerr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_line", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Reader(_br, _rerr, _line);
    }
}
