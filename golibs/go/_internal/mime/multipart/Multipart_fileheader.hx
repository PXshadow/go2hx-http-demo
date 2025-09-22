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
@:structInit @:using(go._internal.mime.multipart.Multipart_fileheader_static_extension.FileHeader_static_extension) @:using(go._internal.mime.multipart.Multipart_fileheader_static_extension.FileHeader_static_extension) class FileHeader {
    public var filename : go.GoString = "";
    public var header : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = (null : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader);
    public var size : go.GoInt64 = 0;
    public var _content : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _tmpfile : go.GoString = "";
    public var _tmpoff : go.GoInt64 = 0;
    public var _tmpshared : Bool = false;
    public function new(?filename:go.GoString, ?header:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, ?size:go.GoInt64, ?_content:go.Slice<go.GoUInt8>, ?_tmpfile:go.GoString, ?_tmpoff:go.GoInt64, ?_tmpshared:Bool) {
        if (filename != null) this.filename = filename;
        if (header != null) this.header = header;
        if (size != null) this.size = size;
        if (_content != null) this._content = _content;
        if (_tmpfile != null) this._tmpfile = _tmpfile;
        if (_tmpoff != null) this._tmpoff = _tmpoff;
        if (_tmpshared != null) this._tmpshared = _tmpshared;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "filename", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_mimeheaderdotmimeheader.__type__godot_internaldotnetdottextprotodotTextproto_mimeheaderdotMIMEHeader }, optional : false }, { name : "size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_content", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_tmpfile", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_tmpoff", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_tmpshared", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new FileHeader(filename, header, size, _content, _tmpfile, _tmpoff, _tmpshared);
    }
}
