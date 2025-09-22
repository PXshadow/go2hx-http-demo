package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_appendSliceWriter_asInterface) class T_appendSliceWriter_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _w:go.Ref<go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter> = _w;
        @:_1 (_w : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter).__setData__(((_w : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter).__append__(...(_s : Array<go.GoUInt8>)) : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter));
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L311"
        return { _0 : (_s.length), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter> = _w;
        @:_1 (_w : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter).__setData__(((_w : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter).__append__(...(_p : Array<go.GoUInt8>)) : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter));
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L305"
        return { _0 : (_p.length), _1 : (null : go.Error) };
    }
}
