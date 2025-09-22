package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p224B():go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L114"
        go._internal.crypto.internal.nistec.Nistec___p224bonce.__p224BOnce.do_(function():Void {
            {
                var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).setBytes((new go.Slice<go.GoUInt8>(28, 28, ...[
(180 : go.GoUInt8),
(5 : go.GoUInt8),
(10 : go.GoUInt8),
(133 : go.GoUInt8),
(12 : go.GoUInt8),
(4 : go.GoUInt8),
(179 : go.GoUInt8),
(171 : go.GoUInt8),
(245 : go.GoUInt8),
(65 : go.GoUInt8),
(50 : go.GoUInt8),
(86 : go.GoUInt8),
(80 : go.GoUInt8),
(68 : go.GoUInt8),
(176 : go.GoUInt8),
(183 : go.GoUInt8),
(215 : go.GoUInt8),
(191 : go.GoUInt8),
(216 : go.GoUInt8),
(186 : go.GoUInt8),
(39 : go.GoUInt8),
(11 : go.GoUInt8),
(57 : go.GoUInt8),
(67 : go.GoUInt8),
(35 : go.GoUInt8),
(85 : go.GoUInt8),
(255 : go.GoUInt8),
(180 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
                go._internal.crypto.internal.nistec.Nistec___p224b.__p224B = @:tmpset0 __tmp__._0;
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L117"
        return go._internal.crypto.internal.nistec.Nistec___p224b.__p224B;
    }
