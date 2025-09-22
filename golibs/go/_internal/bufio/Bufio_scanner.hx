package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
@:structInit @:using(go._internal.bufio.Bufio_scanner_static_extension.Scanner_static_extension) @:using(go._internal.bufio.Bufio_scanner_static_extension.Scanner_static_extension) class Scanner {
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _split : go._internal.bufio.Bufio_splitfunc.SplitFunc = (null : go._internal.bufio.Bufio_splitfunc.SplitFunc);
    public var _maxTokenSize : go.GoInt = 0;
    public var _token : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _start : go.GoInt = 0;
    public var _end : go.GoInt = 0;
    public var _err : go.Error = (null : go.Error);
    public var _empties : go.GoInt = 0;
    public var _scanCalled : Bool = false;
    public var _done : Bool = false;
    public function new(?_r:go._internal.io.Io_reader.Reader, ?_split:go._internal.bufio.Bufio_splitfunc.SplitFunc, ?_maxTokenSize:go.GoInt, ?_token:go.Slice<go.GoUInt8>, ?_buf:go.Slice<go.GoUInt8>, ?_start:go.GoInt, ?_end:go.GoInt, ?_err:go.Error, ?_empties:go.GoInt, ?_scanCalled:Bool, ?_done:Bool) {
        if (_r != null) this._r = _r;
        if (_split != null) this._split = _split;
        if (_maxTokenSize != null) this._maxTokenSize = _maxTokenSize;
        if (_token != null) this._token = _token;
        if (_buf != null) this._buf = _buf;
        if (_start != null) this._start = _start;
        if (_end != null) this._end = _end;
        if (_err != null) this._err = _err;
        if (_empties != null) this._empties = _empties;
        if (_scanCalled != null) this._scanCalled = _scanCalled;
        if (_done != null) this._done = _done;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false },
{ name : "_split", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_splitfuncdotsplitfunc.__type__godot_internaldotbufiodotBufio_splitfuncdotSplitFunc }, optional : false },
{ name : "_maxTokenSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_token", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_start", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_end", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_empties", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_scanCalled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Scanner(
_r,
_split,
_maxTokenSize,
_token,
_buf,
_start,
_end,
_err,
_empties,
_scanCalled,
_done);
    }
}
