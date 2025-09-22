package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
function newEncoder(_enc:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>, _w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L274"
        return go.Go.asInterface((go.Go.setRef(({ _enc : _enc, _w : _w } : go._internal.encoding.base64.Base64_t_encoder.T_encoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbase64dotbase64_t_encoderdott_encoder.__type__godot_internaldotencodingdotbase64dotBase64_t_encoderdotT_encoder })) : go.Ref<go._internal.encoding.base64.Base64_t_encoder.T_encoder>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbase64dotbase64_t_encoderdott_encoder.__type__godot_internaldotencodingdotbase64dotBase64_t_encoderdotT_encoder }));
    }
