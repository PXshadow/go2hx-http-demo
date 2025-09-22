package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.net.http.internal.Internal.FlushAfterChunkWriter_asInterface) class FlushAfterChunkWriter_static_extension {
    @:embedded
    @:embeddededffieldsffun
    public static function writeString( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter, _0:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.writeString(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function writeRune( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter, _0:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.writeRune(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function writeByte( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter, _0:go.GoUInt8):go.Error return @:_5 __self__.writeByte(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function size( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter):go.GoInt return @:_5 __self__.size();
    @:embedded
    @:embeddededffieldsffun
    public static function reset( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter, _0:go._internal.io.Io_writer.Writer):Void return @:_5 __self__.reset(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function readFrom( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter, _0:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_5 __self__.readFrom(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function flush( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter):go.Error return @:_5 __self__.flush();
    @:embedded
    @:embeddededffieldsffun
    public static function buffered( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter):go.GoInt return @:_5 __self__.buffered();
    @:embedded
    @:embeddededffieldsffun
    public static function availableBuffer( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter):go.Slice<go.GoUInt8> return @:_5 __self__.availableBuffer();
    @:embedded
    @:embeddededffieldsffun
    public static function available( __self__:go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter):go.GoInt return @:_5 __self__.available();
}
