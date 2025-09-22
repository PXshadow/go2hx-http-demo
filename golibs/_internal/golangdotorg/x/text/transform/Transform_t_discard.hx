package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(_internal.golangdotorg.x.text.transform.Transform_t_discard_static_extension.T_discard_static_extension) @:using(_internal.golangdotorg.x.text.transform.Transform_t_discard_static_extension.T_discard_static_extension) class T_discard {
    @:embedded
    public var nopResetter : _internal.golangdotorg.x.text.transform.Transform_nopresetter.NopResetter = ({} : _internal.golangdotorg.x.text.transform.Transform_nopresetter.NopResetter);
    public function new(?nopResetter:_internal.golangdotorg.x.text.transform.Transform_nopresetter.NopResetter) {
        if (nopResetter != null) this.nopResetter = nopResetter;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "nopResetter", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_nopresetterdotnopresetter.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_nopresetterdotNopResetter }, optional : false }])));
    public var reset(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_reset():() -> Void return @:check31 (this.nopResetter ?? throw "null pointer dereference").reset;
    public function __copy__() {
        return new T_discard(nopResetter);
    }
}
