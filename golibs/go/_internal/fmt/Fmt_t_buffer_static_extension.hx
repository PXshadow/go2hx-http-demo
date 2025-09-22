package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:keep @:allow(go._internal.fmt.Fmt.T_buffer_asInterface) class T_buffer_static_extension {
    @:keep
    @:tdfield
    static public function _writeRune( _bp:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>, _r:go.GoInt32):Void {
        @:recv var _bp:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer> = _bp;
        @:_1 (_bp : go._internal.fmt.Fmt_t_buffer.T_buffer).__setData__(go._internal.unicode.utf8.Utf8_appendrune.appendRune((_bp : go._internal.fmt.Fmt_t_buffer.T_buffer), _r));
    }
    @:keep
    @:tdfield
    static public function _writeByte( _b:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>, _c:go.GoUInt8):Void {
        @:recv var _b:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer> = _b;
        @:_1 (_b : go._internal.fmt.Fmt_t_buffer.T_buffer).__setData__(((_b : go._internal.fmt.Fmt_t_buffer.T_buffer).__append__(_c) : go._internal.fmt.Fmt_t_buffer.T_buffer));
    }
    @:keep
    @:tdfield
    static public function _writeString( _b:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>, _s:go.GoString):Void {
        @:recv var _b:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer> = _b;
        @:_1 (_b : go._internal.fmt.Fmt_t_buffer.T_buffer).__setData__(((_b : go._internal.fmt.Fmt_t_buffer.T_buffer).__append__(...(_s : Array<go.GoUInt8>)) : go._internal.fmt.Fmt_t_buffer.T_buffer));
    }
    @:keep
    @:tdfield
    static public function _write( _b:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>, _p:go.Slice<go.GoUInt8>):Void {
        @:recv var _b:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer> = _b;
        @:_1 (_b : go._internal.fmt.Fmt_t_buffer.T_buffer).__setData__(((_b : go._internal.fmt.Fmt_t_buffer.T_buffer).__append__(...(_p : Array<go.GoUInt8>)) : go._internal.fmt.Fmt_t_buffer.T_buffer));
    }
}
