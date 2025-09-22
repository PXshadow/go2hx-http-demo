package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfkctrie_static_extension.T_nfkcTrie_static_extension) @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfkctrie_static_extension.T_nfkcTrie_static_extension) class T_nfkcTrie {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_nfkcTrie();
    }
}
