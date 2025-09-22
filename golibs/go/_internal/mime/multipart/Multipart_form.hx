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
@:structInit @:using(go._internal.mime.multipart.Multipart_form_static_extension.Form_static_extension) @:using(go._internal.mime.multipart.Multipart_form_static_extension.Form_static_extension) class Form {
    public var value : go.GoMap<go.GoString, go.Slice<go.GoString>> = (null : go.GoMap<go.GoString, go.Slice<go.GoString>>);
    public var file : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>> = (null : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>);
    public function new(?value:go.GoMap<go.GoString, go.Slice<go.GoString>>, ?file:go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>) {
        if (value != null) this.value = value;
        if (file != null) this.file = file;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }) }, optional : false }, { name : "file", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_fileheaderdotfileheader.__type__godot_internaldotmimedotmultipartdotMultipart_fileheaderdotFileHeader }) }) }) }, optional : false }])));
    public function __copy__() {
        return new Form(value, file);
    }
}
