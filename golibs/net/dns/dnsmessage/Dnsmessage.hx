package net.dns.dnsmessage;
/**
    * ResourceHeader.Type and Question.Type
    
    
**/
var typeA : Type_ = 1i64;
/**
    
    
    
**/
var typeNS : Type_ = 2i64;
/**
    
    
    
**/
var typeCNAME : Type_ = 5i64;
/**
    
    
    
**/
var typeSOA : Type_ = 6i64;
/**
    
    
    
**/
var typePTR : Type_ = 12i64;
/**
    
    
    
**/
var typeMX : Type_ = 15i64;
/**
    
    
    
**/
var typeTXT : Type_ = 16i64;
/**
    
    
    
**/
var typeAAAA : Type_ = 28i64;
/**
    
    
    
**/
var typeSRV : Type_ = 33i64;
/**
    
    
    
**/
var typeOPT : Type_ = 41i64;
/**
    * Question.Type
    
    
**/
var typeWKS : Type_ = 11i64;
/**
    
    
    
**/
var typeHINFO : Type_ = 13i64;
/**
    
    
    
**/
var typeMINFO : Type_ = 14i64;
/**
    
    
    
**/
var typeAXFR : Type_ = 252i64;
/**
    
    
    
**/
var typeALL : Type_ = 255i64;
/**
    * ResourceHeader.Class and Question.Class
    
    
**/
var classINET : Class_ = 1i64;
/**
    
    
    
**/
var classCSNET : Class_ = 2i64;
/**
    
    
    
**/
var classCHAOS : Class_ = 3i64;
/**
    
    
    
**/
var classHESIOD : Class_ = 4i64;
/**
    * Question.Class
    
    
**/
var classANY : Class_ = 255i64;
/**
    * Header.RCode values.
    
    * NoError
**/
var rCodeSuccess : RCode = 0i64;
/**
    * Header.RCode values.
    
    * FormErr
**/
var rCodeFormatError : RCode = 1i64;
/**
    * Header.RCode values.
    
    * ServFail
**/
var rCodeServerFailure : RCode = 2i64;
/**
    * Header.RCode values.
    
    * NXDomain
**/
var rCodeNameError : RCode = 3i64;
/**
    * Header.RCode values.
    
    * NotImp
**/
var rCodeNotImplemented : RCode = 4i64;
/**
    * Header.RCode values.
    
    * Refused
**/
var rCodeRefused : RCode = 5i64;
/**
    * ErrNotStarted indicates that the prerequisite information isn't
    * available yet because the previous records haven't been appropriately
    * parsed, skipped or finished.
    
    
**/
var errNotStarted(get, set) : go.Error;
private function get_errNotStarted():go.Error return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errnotstarted.errNotStarted;
private function set_errNotStarted(v:go.Error):go.Error {
    _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errnotstarted.errNotStarted = v;
    return v;
}
/**
    * ErrSectionDone indicated that all records in the section have been
    * parsed or finished.
    
    
**/
var errSectionDone(get, set) : go.Error;
private function get_errSectionDone():go.Error return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errsectiondone.errSectionDone;
private function set_errSectionDone(v:go.Error):go.Error {
    _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_errsectiondone.errSectionDone = v;
    return v;
}
/**
    * A ResourceBody is a DNS resource record minus the header.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#ResourceBody
**/
@:eager typedef ResourceBody = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcebody.ResourceBody;
/**
    * Header is a representation of a DNS message header.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Header
**/
@:eager typedef Header = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header.Header;
/**
    * Message is a representation of a DNS message.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Message
**/
@:eager typedef Message = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message.Message;
/**
    * A Resource is a DNS resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Resource
**/
@:eager typedef Resource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource.Resource;
/**
    * A Parser allows incrementally parsing a DNS message.
    * 
    * When parsing is started, the Header is parsed. Next, each Question can be
    * either parsed or skipped. Alternatively, all Questions can be skipped at
    * once. When all Questions have been parsed, attempting to parse Questions
    * will return the [ErrSectionDone] error.
    * After all Questions have been either parsed or skipped, all
    * Answers, Authorities and Additionals can be either parsed or skipped in the
    * same way, and each type of Resource must be fully parsed or skipped before
    * proceeding to the next type of Resource.
    * 
    * Parser is safe to copy to preserve the parsing state.
    * 
    * Note that there is no requirement to fully skip or parse the message.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Parser
**/
@:eager typedef Parser = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser.Parser;
/**
    * A Builder allows incrementally packing a DNS message.
    * 
    * Example usage:
    * 
    * 	buf := make([]byte, 2, 514)
    * 	b := NewBuilder(buf, Header{...})
    * 	b.EnableCompression()
    * 	// Optionally start a section and add things to that section.
    * 	// Repeat adding sections as necessary.
    * 	buf, err := b.Finish()
    * 	// If err is nil, buf[2:] will contain the built bytes.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Builder
**/
@:eager typedef Builder = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builder.Builder;
/**
    * A ResourceHeader is the header of a DNS resource record. There are
    * many types of DNS resource records, but they all share the same header.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#ResourceHeader
**/
@:eager typedef ResourceHeader = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader.ResourceHeader;
/**
    * A Name is a non-encoded domain name. It is used instead of strings to avoid
    * allocations.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Name
**/
@:eager typedef Name = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name;
/**
    * A Question is a DNS query.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Question
**/
@:eager typedef Question = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question.Question;
/**
    * A CNAMEResource is a CNAME Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#CNAMEResource
**/
@:eager typedef CNAMEResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource;
/**
    * An MXResource is an MX Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#MXResource
**/
@:eager typedef MXResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource;
/**
    * An NSResource is an NS Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#NSResource
**/
@:eager typedef NSResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_nsresource.NSResource;
/**
    * A PTRResource is a PTR Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#PTRResource
**/
@:eager typedef PTRResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource.PTRResource;
/**
    * An SOAResource is an SOA Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#SOAResource
**/
@:eager typedef SOAResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource;
/**
    * A TXTResource is a TXT Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#TXTResource
**/
@:eager typedef TXTResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource;
/**
    * An SRVResource is an SRV Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#SRVResource
**/
@:eager typedef SRVResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_srvresource.SRVResource;
/**
    * An AResource is an A Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#AResource
**/
@:eager typedef AResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource.AResource;
/**
    * An AAAAResource is an AAAA Resource record.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#AAAAResource
**/
@:eager typedef AAAAResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource;
/**
    * An OPTResource is an OPT pseudo Resource record.
    * 
    * The pseudo resource record is part of the extension mechanisms for DNS
    * as defined in RFC 6891.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#OPTResource
**/
@:eager typedef OPTResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource;
/**
    * An Option represents a DNS message option within OPTResource.
    * 
    * The message option is part of the extension mechanisms for DNS as
    * defined in RFC 6891.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Option
**/
@:eager typedef Option = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option;
/**
    * An UnknownResource is a catch-all container for unknown record types.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#UnknownResource
**/
@:eager typedef UnknownResource = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource.UnknownResource;
/**
    * A Type is a type of DNS request and response.
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Type_
**/
@:eager typedef Type_ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_;
/**
    * A Class is a type of network.
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#Class_
**/
@:eager typedef Class_ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_;
/**
    * An OpCode is a DNS operation code.
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#OpCode
**/
@:eager typedef OpCode = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_opcode.OpCode;
/**
    * An RCode is a DNS response status code.
    * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#RCode
**/
@:eager typedef RCode = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode;
@:eager typedef Header_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header_asinterface.Header_asInterface;
@:eager typedef HeaderPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_headerpointer.HeaderPointer;
@:eager typedef Message_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_message_asinterface.Message_asInterface;
@:eager typedef MessagePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_messagepointer.MessagePointer;
@:eager typedef Resource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resource_asinterface.Resource_asInterface;
@:eager typedef ResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcepointer.ResourcePointer;
@:eager typedef Parser_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parser_asinterface.Parser_asInterface;
@:eager typedef ParserPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parserpointer.ParserPointer;
@:eager typedef Builder_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builder_asinterface.Builder_asInterface;
@:eager typedef BuilderPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builderpointer.BuilderPointer;
@:eager typedef ResourceHeader_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheader_asinterface.ResourceHeader_asInterface;
@:eager typedef ResourceHeaderPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheaderpointer.ResourceHeaderPointer;
@:eager typedef Name_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name_asinterface.Name_asInterface;
@:eager typedef NamePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_namepointer.NamePointer;
@:eager typedef Question_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_question_asinterface.Question_asInterface;
@:eager typedef QuestionPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_questionpointer.QuestionPointer;
@:eager typedef CNAMEResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource_asinterface.CNAMEResource_asInterface;
@:eager typedef CNAMEResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresourcepointer.CNAMEResourcePointer;
@:eager typedef MXResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource_asinterface.MXResource_asInterface;
@:eager typedef MXResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresourcepointer.MXResourcePointer;
@:eager typedef NSResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_nsresource_asinterface.NSResource_asInterface;
@:eager typedef NSResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_nsresourcepointer.NSResourcePointer;
@:eager typedef PTRResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource_asinterface.PTRResource_asInterface;
@:eager typedef PTRResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresourcepointer.PTRResourcePointer;
@:eager typedef SOAResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource_asinterface.SOAResource_asInterface;
@:eager typedef SOAResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresourcepointer.SOAResourcePointer;
@:eager typedef TXTResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource_asinterface.TXTResource_asInterface;
@:eager typedef TXTResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresourcepointer.TXTResourcePointer;
@:eager typedef SRVResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_srvresource_asinterface.SRVResource_asInterface;
@:eager typedef SRVResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_srvresourcepointer.SRVResourcePointer;
@:eager typedef AResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource_asinterface.AResource_asInterface;
@:eager typedef AResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresourcepointer.AResourcePointer;
@:eager typedef AAAAResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource_asinterface.AAAAResource_asInterface;
@:eager typedef AAAAResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresourcepointer.AAAAResourcePointer;
@:eager typedef OPTResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource_asinterface.OPTResource_asInterface;
@:eager typedef OPTResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresourcepointer.OPTResourcePointer;
@:eager typedef Option_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option_asinterface.Option_asInterface;
@:eager typedef OptionPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optionpointer.OptionPointer;
@:eager typedef UnknownResource_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource_asinterface.UnknownResource_asInterface;
@:eager typedef UnknownResourcePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresourcepointer.UnknownResourcePointer;
@:eager typedef Type__asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type__asinterface.Type__asInterface;
@:eager typedef Type_Pointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_pointer.Type_Pointer;
@:eager typedef Class__asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class__asinterface.Class__asInterface;
@:eager typedef Class_Pointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_pointer.Class_Pointer;
@:eager typedef OpCode_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_opcode_asinterface.OpCode_asInterface;
@:eager typedef OpCodePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_opcodepointer.OpCodePointer;
@:eager typedef RCode_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode_asinterface.RCode_asInterface;
@:eager typedef RCodePointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcodepointer.RCodePointer;
@:eager typedef HeaderPointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_headerpointer_asinterface.HeaderPointer_asInterface;
@:eager typedef HeaderPointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_headerpointerpointer.HeaderPointerPointer;
@:eager typedef MessagePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_messagepointer_asinterface.MessagePointer_asInterface;
@:eager typedef MessagePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_messagepointerpointer.MessagePointerPointer;
@:eager typedef ResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcepointer_asinterface.ResourcePointer_asInterface;
@:eager typedef ResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcepointerpointer.ResourcePointerPointer;
@:eager typedef ParserPointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parserpointer_asinterface.ParserPointer_asInterface;
@:eager typedef ParserPointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_parserpointerpointer.ParserPointerPointer;
@:eager typedef BuilderPointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builderpointer_asinterface.BuilderPointer_asInterface;
@:eager typedef BuilderPointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builderpointerpointer.BuilderPointerPointer;
@:eager typedef ResourceHeaderPointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheaderpointer_asinterface.ResourceHeaderPointer_asInterface;
@:eager typedef ResourceHeaderPointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheaderpointerpointer.ResourceHeaderPointerPointer;
@:eager typedef NamePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_namepointer_asinterface.NamePointer_asInterface;
@:eager typedef NamePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_namepointerpointer.NamePointerPointer;
@:eager typedef QuestionPointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_questionpointer_asinterface.QuestionPointer_asInterface;
@:eager typedef QuestionPointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_questionpointerpointer.QuestionPointerPointer;
@:eager typedef CNAMEResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresourcepointer_asinterface.CNAMEResourcePointer_asInterface;
@:eager typedef CNAMEResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresourcepointerpointer.CNAMEResourcePointerPointer;
@:eager typedef MXResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresourcepointer_asinterface.MXResourcePointer_asInterface;
@:eager typedef MXResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresourcepointerpointer.MXResourcePointerPointer;
@:eager typedef NSResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_nsresourcepointer_asinterface.NSResourcePointer_asInterface;
@:eager typedef NSResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_nsresourcepointerpointer.NSResourcePointerPointer;
@:eager typedef PTRResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresourcepointer_asinterface.PTRResourcePointer_asInterface;
@:eager typedef PTRResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresourcepointerpointer.PTRResourcePointerPointer;
@:eager typedef SOAResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresourcepointer_asinterface.SOAResourcePointer_asInterface;
@:eager typedef SOAResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresourcepointerpointer.SOAResourcePointerPointer;
@:eager typedef TXTResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresourcepointer_asinterface.TXTResourcePointer_asInterface;
@:eager typedef TXTResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresourcepointerpointer.TXTResourcePointerPointer;
@:eager typedef SRVResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_srvresourcepointer_asinterface.SRVResourcePointer_asInterface;
@:eager typedef SRVResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_srvresourcepointerpointer.SRVResourcePointerPointer;
@:eager typedef AResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresourcepointer_asinterface.AResourcePointer_asInterface;
@:eager typedef AResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresourcepointerpointer.AResourcePointerPointer;
@:eager typedef AAAAResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresourcepointer_asinterface.AAAAResourcePointer_asInterface;
@:eager typedef AAAAResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresourcepointerpointer.AAAAResourcePointerPointer;
@:eager typedef OPTResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresourcepointer_asinterface.OPTResourcePointer_asInterface;
@:eager typedef OPTResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresourcepointerpointer.OPTResourcePointerPointer;
@:eager typedef OptionPointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optionpointer_asinterface.OptionPointer_asInterface;
@:eager typedef OptionPointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optionpointerpointer.OptionPointerPointer;
@:eager typedef UnknownResourcePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresourcepointer_asinterface.UnknownResourcePointer_asInterface;
@:eager typedef UnknownResourcePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresourcepointerpointer.UnknownResourcePointerPointer;
@:eager typedef Type_Pointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_pointer_asinterface.Type_Pointer_asInterface;
@:eager typedef Type_PointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_pointerpointer.Type_PointerPointer;
@:eager typedef Class_Pointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_pointer_asinterface.Class_Pointer_asInterface;
@:eager typedef Class_PointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_pointerpointer.Class_PointerPointer;
@:eager typedef OpCodePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_opcodepointer_asinterface.OpCodePointer_asInterface;
@:eager typedef OpCodePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_opcodepointerpointer.OpCodePointerPointer;
@:eager typedef RCodePointer_asInterface = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcodepointer_asinterface.RCodePointer_asInterface;
@:eager typedef RCodePointerPointer = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcodepointerpointer.RCodePointerPointer;
/**
    * Package dnsmessage provides a mostly RFC 1035 compliant implementation of
    * DNS message packing and unpacking.
    * 
    * The package also supports messages with Extension Mechanisms for DNS
    * (EDNS(0)) as defined in RFC 6891.
    * 
    * This implementation is designed to minimize heap allocations and avoid
    * unnecessary packing and unpacking as much as possible.
**/
class Dnsmessage {
    /**
        * NewBuilder creates a new builder with compression disabled.
        * 
        * Note: Most users will want to immediately enable compression with the
        * EnableCompression method. See that method's comment for why you may or may
        * not want to enable compression.
        * 
        * The DNS message is appended to the provided initial buffer buf (which may be
        * nil) as it is built. The final message is returned by the (*Builder).Finish
        * method, which includes buf[:len(buf)] and may return the same underlying
        * array if there was sufficient capacity in the slice.
        * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#NewBuilder
    **/
    static public inline function newBuilder(_buf:go.Slice<go.GoUInt8>, _h:Header):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builder.Builder return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_newbuilder.newBuilder(_buf, _h);
    /**
        * NewName creates a new Name from a string.
        * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#NewName
    **/
    static public inline function newName(_name:go.GoString):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name; var _1 : go.Error; } return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_newname.newName(_name);
    /**
        * MustNewName creates a new Name from a string and panics on error.
        * @see https://pkg.go.dev/angdotorg/x/net/dns/dnsmessage/#MustNewName
    **/
    static public inline function mustNewName(_name:go.GoString):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mustnewname.mustNewName(_name);
}
