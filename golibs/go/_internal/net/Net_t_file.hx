package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.net.Net_t_file_static_extension.T_file_static_extension) @:using(go._internal.net.Net_t_file_static_extension.T_file_static_extension) class T_file {
    public var _file : go.Ref<go._internal.os.Os_file.File> = (null : go.Ref<go._internal.os.Os_file.File>);
    public var _data : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _atEOF : Bool = false;
    public function new(?_file:go.Ref<go._internal.os.Os_file.File>, ?_data:go.Slice<go.GoUInt8>, ?_atEOF:Bool) {
        if (_file != null) this._file = _file;
        if (_data != null) this._data = _data;
        if (_atEOF != null) this._atEOF = _atEOF;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_file", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile }) }, optional : false }, { name : "_data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_atEOF", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_file(_file, _data, _atEOF);
    }
}
