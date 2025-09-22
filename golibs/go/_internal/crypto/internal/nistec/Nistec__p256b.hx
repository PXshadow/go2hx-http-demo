package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p256B():go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L116"
        go._internal.crypto.internal.nistec.Nistec___p256bonce.__p256BOnce.do_(function():Void {
            {
                var __tmp__ = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).setBytes((new go.Slice<go.GoUInt8>(32, 32, ...[
(90 : go.GoUInt8),
(198 : go.GoUInt8),
(53 : go.GoUInt8),
(216 : go.GoUInt8),
(170 : go.GoUInt8),
(58 : go.GoUInt8),
(147 : go.GoUInt8),
(231 : go.GoUInt8),
(179 : go.GoUInt8),
(235 : go.GoUInt8),
(189 : go.GoUInt8),
(85 : go.GoUInt8),
(118 : go.GoUInt8),
(152 : go.GoUInt8),
(134 : go.GoUInt8),
(188 : go.GoUInt8),
(101 : go.GoUInt8),
(29 : go.GoUInt8),
(6 : go.GoUInt8),
(176 : go.GoUInt8),
(204 : go.GoUInt8),
(83 : go.GoUInt8),
(176 : go.GoUInt8),
(246 : go.GoUInt8),
(59 : go.GoUInt8),
(206 : go.GoUInt8),
(60 : go.GoUInt8),
(62 : go.GoUInt8),
(39 : go.GoUInt8),
(210 : go.GoUInt8),
(96 : go.GoUInt8),
(75 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
                go._internal.crypto.internal.nistec.Nistec___p256b.__p256B = @:tmpset0 __tmp__._0;
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L119"
        return go._internal.crypto.internal.nistec.Nistec___p256b.__p256B;
    }
