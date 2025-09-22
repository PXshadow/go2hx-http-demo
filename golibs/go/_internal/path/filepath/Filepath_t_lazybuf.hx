package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.path.filepath.Filepath_t_lazybuf_static_extension.T_lazybuf_static_extension) @:using(go._internal.path.filepath.Filepath_t_lazybuf_static_extension.T_lazybuf_static_extension) class T_lazybuf {
    public var _path : go.GoString = "";
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _w : go.GoInt = 0;
    public var _volAndPath : go.GoString = "";
    public var _volLen : go.GoInt = 0;
    public function new(?_path:go.GoString, ?_buf:go.Slice<go.GoUInt8>, ?_w:go.GoInt, ?_volAndPath:go.GoString, ?_volLen:go.GoInt) {
        if (_path != null) this._path = _path;
        if (_buf != null) this._buf = _buf;
        if (_w != null) this._w = _w;
        if (_volAndPath != null) this._volAndPath = _volAndPath;
        if (_volLen != null) this._volLen = _volLen;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_path", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_w", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_volAndPath", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_volLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_lazybuf(_path, _buf, _w, _volAndPath, _volLen);
    }
}
