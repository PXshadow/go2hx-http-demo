package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.mime.multipart.Multipart_reader_static_extension.Reader_static_extension) @:using(go._internal.mime.multipart.Multipart_reader_static_extension.Reader_static_extension) class Reader {
    public var _bufReader : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _tempDir : go.GoString = "";
    public var _currentPart : go.Ref<go._internal.mime.multipart.Multipart_part.Part> = (null : go.Ref<go._internal.mime.multipart.Multipart_part.Part>);
    public var _partsRead : go.GoInt = 0;
    public var _nl : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _nlDashBoundary : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _dashBoundaryDash : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _dashBoundary : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_bufReader:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_tempDir:go.GoString, ?_currentPart:go.Ref<go._internal.mime.multipart.Multipart_part.Part>, ?_partsRead:go.GoInt, ?_nl:go.Slice<go.GoUInt8>, ?_nlDashBoundary:go.Slice<go.GoUInt8>, ?_dashBoundaryDash:go.Slice<go.GoUInt8>, ?_dashBoundary:go.Slice<go.GoUInt8>) {
        if (_bufReader != null) this._bufReader = _bufReader;
        if (_tempDir != null) this._tempDir = _tempDir;
        if (_currentPart != null) this._currentPart = _currentPart;
        if (_partsRead != null) this._partsRead = _partsRead;
        if (_nl != null) this._nl = _nl;
        if (_nlDashBoundary != null) this._nlDashBoundary = _nlDashBoundary;
        if (_dashBoundaryDash != null) this._dashBoundaryDash = _dashBoundaryDash;
        if (_dashBoundary != null) this._dashBoundary = _dashBoundary;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_bufReader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "_tempDir", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_currentPart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart }) }, optional : false }, { name : "_partsRead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_nl", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_nlDashBoundary", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_dashBoundaryDash", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_dashBoundary", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Reader(_bufReader, _tempDir, _currentPart, _partsRead, _nl, _nlDashBoundary, _dashBoundaryDash, _dashBoundary);
    }
}
