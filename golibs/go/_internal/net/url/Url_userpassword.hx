package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function userPassword(_username:go.GoString, _password:go.GoString):go.Ref<go._internal.net.url.Url_userinfo.Userinfo> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L391"
        return (go.Go.setRef((new go._internal.net.url.Url_userinfo.Userinfo(_username?.__copy__(), _password?.__copy__(), true) : go._internal.net.url.Url_userinfo.Userinfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_userinfodotuserinfo.__type__godot_internaldotnetdoturldotUrl_userinfodotUserinfo })) : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>);
    }
