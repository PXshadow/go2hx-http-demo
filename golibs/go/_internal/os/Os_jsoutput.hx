package go._internal.os;
@:using(go._internal.os.Os_jsoutput_static_extension.JsOutput_static_extension) @:using(go._internal.os.Os_jsoutput_static_extension.JsOutput_static_extension) class JsOutput extends haxe.io.Output {
    public function new() {}
    override public function writeBytes(buf, pos, len) {
        if (pos == 0 && len == buf.length) {
            go.Go.print(buf.toString());
        };
        return 0;
    }
    override public function write(s) {
        go.Go.print(s.toString());
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(invalidType));
}
