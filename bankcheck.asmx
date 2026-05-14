<wsdl:definitions xmlns:s="http://www.w3.org/2001/XMLSchema" xmlns:soap12="http://schemas.xmlsoap.org/wsdl/soap12/" xmlns:http="http://schemas.xmlsoap.org/wsdl/http/" xmlns:mime="http://schemas.xmlsoap.org/wsdl/mime/" xmlns:tns="http://mosaicsoftware.co.uk/Services" xmlns:soap="http://schemas.xmlsoap.org/wsdl/soap/" xmlns:tm="http://microsoft.com/wsdl/mime/textMatching/" xmlns:soapenc="http://schemas.xmlsoap.org/soap/encoding/" xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/" targetNamespace="http://mosaicsoftware.co.uk/Services">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/"> BankCheck web-service provides functions to perform validation of sort codes and bank account numbers. To keep the method calls tidy, the service makes use of SoapHeaders for authentication. Set up your SoapHeader with your CustomerId and Password provided at the time of purchase of your licence. </wsdl:documentation>
<wsdl:types>
<s:schema elementFormDefault="qualified" targetNamespace="http://mosaicsoftware.co.uk/Services">
<s:element name="Hello">
<s:complexType/>
</s:element>
<s:element name="HelloResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="HelloResult" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="HelloWithParam">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="param" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="HelloWithParamResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="HelloWithParamResult" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="CopyrightNotice">
<s:complexType/>
</s:element>
<s:element name="CopyrightNoticeResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="CopyrightNoticeResult" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ValidateSortcode">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="scValue" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ValidateSortcodeResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="1" maxOccurs="1" name="ValidateSortcodeResult" type="s:boolean"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="BankcheckHeader" type="tns:BankcheckHeader"/>
<s:complexType name="BankcheckHeader">
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="UserId" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Password" type="s:string"/>
</s:sequence>
<s:anyAttribute/>
</s:complexType>
<s:element name="GetBank">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="scValue" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="GetBankResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="GetBankResult" type="tns:Bank"/>
</s:sequence>
</s:complexType>
</s:element>
<s:complexType name="Bank">
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="Sortcode" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Telephone" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Fax" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="SubBranchSuffix" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="ShortBranchTitle" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="FullBranchTitle" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="ShortNameOfOwningBank" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="FullNameOfOwningBank" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Address1" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Address2" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Address3" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Address4" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Postcode" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="City" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="BacsStatus" type="s:string"/>
<s:element minOccurs="1" maxOccurs="1" name="PermitDebits" type="s:boolean"/>
<s:element minOccurs="1" maxOccurs="1" name="PermitCredits" type="s:boolean"/>
<s:element minOccurs="1" maxOccurs="1" name="DateBacsClosed" type="s:dateTime"/>
<s:element minOccurs="0" maxOccurs="1" name="RedirectSortcode" type="s:string"/>
</s:sequence>
</s:complexType>
<s:element name="ModulusCheck">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="scValue" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="acValue" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ModulusCheckResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="1" maxOccurs="1" name="ModulusCheckResult" type="s:boolean"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="GetBankIP">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="scValue" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="ip" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="GetBankIPResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="GetBankIPResult" type="tns:Bank"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ModulusCheckIP">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="scValue" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="acValue" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="ip" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ModulusCheckIPResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="1" maxOccurs="1" name="ModulusCheckIPResult" type="s:boolean"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ModulusCheckX">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="refValue" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="scValue" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="acValue" type="s:string"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ModulusCheckXResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="1" maxOccurs="1" name="ModulusCheckXResult" type="s:boolean"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="ModulusCheckBatch">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="batchReference" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="items" type="tns:ArrayOfModulusCheckItem"/>
</s:sequence>
</s:complexType>
</s:element>
<s:complexType name="ArrayOfModulusCheckItem">
<s:sequence>
<s:element minOccurs="0" maxOccurs="unbounded" name="ModulusCheckItem" nillable="true" type="tns:ModulusCheckItem"/>
</s:sequence>
</s:complexType>
<s:complexType name="ModulusCheckItem">
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="Reference" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Sortcode" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="AccountNumber" type="s:string"/>
<s:element minOccurs="0" maxOccurs="1" name="Error" type="s:string"/>
</s:sequence>
</s:complexType>
<s:element name="ModulusCheckBatchResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="0" maxOccurs="1" name="ModulusCheckBatchResult" type="tns:ArrayOfModulusCheckItem"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="IsBankHoliday">
<s:complexType>
<s:sequence>
<s:element minOccurs="1" maxOccurs="1" name="dtValue" type="s:dateTime"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="IsBankHolidayResponse">
<s:complexType>
<s:sequence>
<s:element minOccurs="1" maxOccurs="1" name="IsBankHolidayResult" type="s:boolean"/>
</s:sequence>
</s:complexType>
</s:element>
<s:element name="string" nillable="true" type="s:string"/>
<s:element name="boolean" type="s:boolean"/>
<s:element name="Bank" nillable="true" type="tns:Bank"/>
</s:schema>
</wsdl:types>
<wsdl:message name="HelloSoapIn">
<wsdl:part name="parameters" element="tns:Hello"/>
</wsdl:message>
<wsdl:message name="HelloSoapOut">
<wsdl:part name="parameters" element="tns:HelloResponse"/>
</wsdl:message>
<wsdl:message name="HelloWithParamSoapIn">
<wsdl:part name="parameters" element="tns:HelloWithParam"/>
</wsdl:message>
<wsdl:message name="HelloWithParamSoapOut">
<wsdl:part name="parameters" element="tns:HelloWithParamResponse"/>
</wsdl:message>
<wsdl:message name="CopyrightNoticeSoapIn">
<wsdl:part name="parameters" element="tns:CopyrightNotice"/>
</wsdl:message>
<wsdl:message name="CopyrightNoticeSoapOut">
<wsdl:part name="parameters" element="tns:CopyrightNoticeResponse"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeSoapIn">
<wsdl:part name="parameters" element="tns:ValidateSortcode"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeSoapOut">
<wsdl:part name="parameters" element="tns:ValidateSortcodeResponse"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="GetBankSoapIn">
<wsdl:part name="parameters" element="tns:GetBank"/>
</wsdl:message>
<wsdl:message name="GetBankSoapOut">
<wsdl:part name="parameters" element="tns:GetBankResponse"/>
</wsdl:message>
<wsdl:message name="GetBankBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="ModulusCheckSoapIn">
<wsdl:part name="parameters" element="tns:ModulusCheck"/>
</wsdl:message>
<wsdl:message name="ModulusCheckSoapOut">
<wsdl:part name="parameters" element="tns:ModulusCheckResponse"/>
</wsdl:message>
<wsdl:message name="ModulusCheckBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="GetBankIPSoapIn">
<wsdl:part name="parameters" element="tns:GetBankIP"/>
</wsdl:message>
<wsdl:message name="GetBankIPSoapOut">
<wsdl:part name="parameters" element="tns:GetBankIPResponse"/>
</wsdl:message>
<wsdl:message name="GetBankIPBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPSoapIn">
<wsdl:part name="parameters" element="tns:ModulusCheckIP"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPSoapOut">
<wsdl:part name="parameters" element="tns:ModulusCheckIPResponse"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXSoapIn">
<wsdl:part name="parameters" element="tns:ModulusCheckX"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXSoapOut">
<wsdl:part name="parameters" element="tns:ModulusCheckXResponse"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="ModulusCheckBatchSoapIn">
<wsdl:part name="parameters" element="tns:ModulusCheckBatch"/>
</wsdl:message>
<wsdl:message name="ModulusCheckBatchSoapOut">
<wsdl:part name="parameters" element="tns:ModulusCheckBatchResponse"/>
</wsdl:message>
<wsdl:message name="ModulusCheckBatchBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="IsBankHolidaySoapIn">
<wsdl:part name="parameters" element="tns:IsBankHoliday"/>
</wsdl:message>
<wsdl:message name="IsBankHolidaySoapOut">
<wsdl:part name="parameters" element="tns:IsBankHolidayResponse"/>
</wsdl:message>
<wsdl:message name="IsBankHolidayBankcheckHeader">
<wsdl:part name="BankcheckHeader" element="tns:BankcheckHeader"/>
</wsdl:message>
<wsdl:message name="HelloHttpGetIn"/>
<wsdl:message name="HelloHttpGetOut">
<wsdl:part name="Body" element="tns:string"/>
</wsdl:message>
<wsdl:message name="HelloWithParamHttpGetIn">
<wsdl:part name="param" type="s:string"/>
</wsdl:message>
<wsdl:message name="HelloWithParamHttpGetOut">
<wsdl:part name="Body" element="tns:string"/>
</wsdl:message>
<wsdl:message name="CopyrightNoticeHttpGetIn"/>
<wsdl:message name="CopyrightNoticeHttpGetOut">
<wsdl:part name="Body" element="tns:string"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeHttpGetIn">
<wsdl:part name="scValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeHttpGetOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="GetBankHttpGetIn">
<wsdl:part name="scValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="GetBankHttpGetOut">
<wsdl:part name="Body" element="tns:Bank"/>
</wsdl:message>
<wsdl:message name="ModulusCheckHttpGetIn">
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="acValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="ModulusCheckHttpGetOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="GetBankIPHttpGetIn">
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="ip" type="s:string"/>
</wsdl:message>
<wsdl:message name="GetBankIPHttpGetOut">
<wsdl:part name="Body" element="tns:Bank"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPHttpGetIn">
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="acValue" type="s:string"/>
<wsdl:part name="ip" type="s:string"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPHttpGetOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXHttpGetIn">
<wsdl:part name="refValue" type="s:string"/>
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="acValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXHttpGetOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="IsBankHolidayHttpGetIn">
<wsdl:part name="dtValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="IsBankHolidayHttpGetOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="HelloHttpPostIn"/>
<wsdl:message name="HelloHttpPostOut">
<wsdl:part name="Body" element="tns:string"/>
</wsdl:message>
<wsdl:message name="HelloWithParamHttpPostIn">
<wsdl:part name="param" type="s:string"/>
</wsdl:message>
<wsdl:message name="HelloWithParamHttpPostOut">
<wsdl:part name="Body" element="tns:string"/>
</wsdl:message>
<wsdl:message name="CopyrightNoticeHttpPostIn"/>
<wsdl:message name="CopyrightNoticeHttpPostOut">
<wsdl:part name="Body" element="tns:string"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeHttpPostIn">
<wsdl:part name="scValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="ValidateSortcodeHttpPostOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="GetBankHttpPostIn">
<wsdl:part name="scValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="GetBankHttpPostOut">
<wsdl:part name="Body" element="tns:Bank"/>
</wsdl:message>
<wsdl:message name="ModulusCheckHttpPostIn">
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="acValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="ModulusCheckHttpPostOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="GetBankIPHttpPostIn">
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="ip" type="s:string"/>
</wsdl:message>
<wsdl:message name="GetBankIPHttpPostOut">
<wsdl:part name="Body" element="tns:Bank"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPHttpPostIn">
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="acValue" type="s:string"/>
<wsdl:part name="ip" type="s:string"/>
</wsdl:message>
<wsdl:message name="ModulusCheckIPHttpPostOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXHttpPostIn">
<wsdl:part name="refValue" type="s:string"/>
<wsdl:part name="scValue" type="s:string"/>
<wsdl:part name="acValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="ModulusCheckXHttpPostOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:message name="IsBankHolidayHttpPostIn">
<wsdl:part name="dtValue" type="s:string"/>
</wsdl:message>
<wsdl:message name="IsBankHolidayHttpPostOut">
<wsdl:part name="Body" element="tns:boolean"/>
</wsdl:message>
<wsdl:portType name="BankCheckSoap">
<wsdl:operation name="Hello">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point when you develop your interface to the API. It is useful for testing purposes. It returns the string 'Hello World.'. Note that no authentication is required for this call.</wsdl:documentation>
<wsdl:input message="tns:HelloSoapIn"/>
<wsdl:output message="tns:HelloSoapOut"/>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point when you develop your interface to the API. It is useful for testing purposes. It returns the string 'Hello World.'. Note that no authentication is required for this call.</wsdl:documentation>
<wsdl:input message="tns:HelloWithParamSoapIn"/>
<wsdl:output message="tns:HelloWithParamSoapOut"/>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point. It displays the text about the software licence issued and how Bankcheck API can be used.</wsdl:documentation>
<wsdl:input message="tns:CopyrightNoticeSoapIn"/>
<wsdl:output message="tns:CopyrightNoticeSoapOut"/>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Validates a sort code and returns a true or false depending on whether the sortcode exists in the ISCD directory. Sortcodes although always numeric are passed in as a string to ensure no loss of leading zeros. A sortcode is always 6 numerics. e.g. 804050</wsdl:documentation>
<wsdl:input message="tns:ValidateSortcodeSoapIn"/>
<wsdl:output message="tns:ValidateSortcodeSoapOut"/>
</wsdl:operation>
<wsdl:operation name="GetBank">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">The method 'GetBank' will return the name and address details of a bank held in the the ISCD. Returns a type Bank from a sort code. See Bank for details of the fields. scValue is a 6 character sortcode string. e.g. 804050</wsdl:documentation>
<wsdl:input message="tns:GetBankSoapIn"/>
<wsdl:output message="tns:GetBankSoapOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on the sortcode and bank account number. The method returns a boolean true the check is a success, otherwise a false.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckSoapIn"/>
<wsdl:output message="tns:ModulusCheckSoapOut"/>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Same as GetBank - accepts an IP (used for the website demo to count clicks)</wsdl:documentation>
<wsdl:input message="tns:GetBankIPSoapIn"/>
<wsdl:output message="tns:GetBankIPSoapOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Same as ModulusCheck - accepts an IP (used for the website demo to count clicks)</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckIPSoapIn"/>
<wsdl:output message="tns:ModulusCheckIPSoapOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on the sortcode and bank account number. The method returns a boolean true the check is a success, otherwise a false. the refValue is not tested in any way but is logged for later download.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckXSoapIn"/>
<wsdl:output message="tns:ModulusCheckXSoapOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckBatch">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on a batch of sortcodes and bank account numbers.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckBatchSoapIn"/>
<wsdl:output message="tns:ModulusCheckBatchSoapOut"/>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Checks a dtValue against the Bank Holiday list and returns a true or false if the date is a bank holiday.</wsdl:documentation>
<wsdl:input message="tns:IsBankHolidaySoapIn"/>
<wsdl:output message="tns:IsBankHolidaySoapOut"/>
</wsdl:operation>
</wsdl:portType>
<wsdl:portType name="BankCheckHttpGet">
<wsdl:operation name="Hello">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point when you develop your interface to the API. It is useful for testing purposes. It returns the string 'Hello World.'. Note that no authentication is required for this call.</wsdl:documentation>
<wsdl:input message="tns:HelloHttpGetIn"/>
<wsdl:output message="tns:HelloHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point when you develop your interface to the API. It is useful for testing purposes. It returns the string 'Hello World.'. Note that no authentication is required for this call.</wsdl:documentation>
<wsdl:input message="tns:HelloWithParamHttpGetIn"/>
<wsdl:output message="tns:HelloWithParamHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point. It displays the text about the software licence issued and how Bankcheck API can be used.</wsdl:documentation>
<wsdl:input message="tns:CopyrightNoticeHttpGetIn"/>
<wsdl:output message="tns:CopyrightNoticeHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Validates a sort code and returns a true or false depending on whether the sortcode exists in the ISCD directory. Sortcodes although always numeric are passed in as a string to ensure no loss of leading zeros. A sortcode is always 6 numerics. e.g. 804050</wsdl:documentation>
<wsdl:input message="tns:ValidateSortcodeHttpGetIn"/>
<wsdl:output message="tns:ValidateSortcodeHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="GetBank">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">The method 'GetBank' will return the name and address details of a bank held in the the ISCD. Returns a type Bank from a sort code. See Bank for details of the fields. scValue is a 6 character sortcode string. e.g. 804050</wsdl:documentation>
<wsdl:input message="tns:GetBankHttpGetIn"/>
<wsdl:output message="tns:GetBankHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on the sortcode and bank account number. The method returns a boolean true the check is a success, otherwise a false.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckHttpGetIn"/>
<wsdl:output message="tns:ModulusCheckHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Same as GetBank - accepts an IP (used for the website demo to count clicks)</wsdl:documentation>
<wsdl:input message="tns:GetBankIPHttpGetIn"/>
<wsdl:output message="tns:GetBankIPHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Same as ModulusCheck - accepts an IP (used for the website demo to count clicks)</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckIPHttpGetIn"/>
<wsdl:output message="tns:ModulusCheckIPHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on the sortcode and bank account number. The method returns a boolean true the check is a success, otherwise a false. the refValue is not tested in any way but is logged for later download.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckXHttpGetIn"/>
<wsdl:output message="tns:ModulusCheckXHttpGetOut"/>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Checks a dtValue against the Bank Holiday list and returns a true or false if the date is a bank holiday.</wsdl:documentation>
<wsdl:input message="tns:IsBankHolidayHttpGetIn"/>
<wsdl:output message="tns:IsBankHolidayHttpGetOut"/>
</wsdl:operation>
</wsdl:portType>
<wsdl:portType name="BankCheckHttpPost">
<wsdl:operation name="Hello">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point when you develop your interface to the API. It is useful for testing purposes. It returns the string 'Hello World.'. Note that no authentication is required for this call.</wsdl:documentation>
<wsdl:input message="tns:HelloHttpPostIn"/>
<wsdl:output message="tns:HelloHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point when you develop your interface to the API. It is useful for testing purposes. It returns the string 'Hello World.'. Note that no authentication is required for this call.</wsdl:documentation>
<wsdl:input message="tns:HelloWithParamHttpPostIn"/>
<wsdl:output message="tns:HelloWithParamHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">This method is included as a starting point. It displays the text about the software licence issued and how Bankcheck API can be used.</wsdl:documentation>
<wsdl:input message="tns:CopyrightNoticeHttpPostIn"/>
<wsdl:output message="tns:CopyrightNoticeHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Validates a sort code and returns a true or false depending on whether the sortcode exists in the ISCD directory. Sortcodes although always numeric are passed in as a string to ensure no loss of leading zeros. A sortcode is always 6 numerics. e.g. 804050</wsdl:documentation>
<wsdl:input message="tns:ValidateSortcodeHttpPostIn"/>
<wsdl:output message="tns:ValidateSortcodeHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="GetBank">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">The method 'GetBank' will return the name and address details of a bank held in the the ISCD. Returns a type Bank from a sort code. See Bank for details of the fields. scValue is a 6 character sortcode string. e.g. 804050</wsdl:documentation>
<wsdl:input message="tns:GetBankHttpPostIn"/>
<wsdl:output message="tns:GetBankHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on the sortcode and bank account number. The method returns a boolean true the check is a success, otherwise a false.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckHttpPostIn"/>
<wsdl:output message="tns:ModulusCheckHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Same as GetBank - accepts an IP (used for the website demo to count clicks)</wsdl:documentation>
<wsdl:input message="tns:GetBankIPHttpPostIn"/>
<wsdl:output message="tns:GetBankIPHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Same as ModulusCheck - accepts an IP (used for the website demo to count clicks)</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckIPHttpPostIn"/>
<wsdl:output message="tns:ModulusCheckIPHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Performs a ModulusCheck on the sortcode and bank account number. The method returns a boolean true the check is a success, otherwise a false. the refValue is not tested in any way but is logged for later download.</wsdl:documentation>
<wsdl:input message="tns:ModulusCheckXHttpPostIn"/>
<wsdl:output message="tns:ModulusCheckXHttpPostOut"/>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/">Checks a dtValue against the Bank Holiday list and returns a true or false if the date is a bank holiday.</wsdl:documentation>
<wsdl:input message="tns:IsBankHolidayHttpPostIn"/>
<wsdl:output message="tns:IsBankHolidayHttpPostOut"/>
</wsdl:operation>
</wsdl:portType>
<wsdl:binding name="BankCheckSoap" type="tns:BankCheckSoap">
<soap:binding transport="http://schemas.xmlsoap.org/soap/http"/>
<wsdl:operation name="Hello">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/Hello" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/HelloWithParam" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/CopyrightNotice" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/ValidateSortcode" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:ValidateSortcodeBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBank">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/GetBank" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:GetBankBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheck" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:ModulusCheckBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/GetBankIP" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:GetBankIPBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheckIP" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:ModulusCheckIPBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheckX" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:ModulusCheckXBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckBatch">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheckBatch" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:ModulusCheckBatchBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<soap:operation soapAction="http://mosaicsoftware.co.uk/Services/IsBankHoliday" style="document"/>
<wsdl:input>
<soap:body use="literal"/>
<soap:header message="tns:IsBankHolidayBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap:body use="literal"/>
</wsdl:output>
</wsdl:operation>
</wsdl:binding>
<wsdl:binding name="BankCheckSoap12" type="tns:BankCheckSoap">
<soap12:binding transport="http://schemas.xmlsoap.org/soap/http"/>
<wsdl:operation name="Hello">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/Hello" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/HelloWithParam" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/CopyrightNotice" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/ValidateSortcode" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:ValidateSortcodeBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBank">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/GetBank" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:GetBankBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheck" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:ModulusCheckBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/GetBankIP" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:GetBankIPBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheckIP" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:ModulusCheckIPBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheckX" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:ModulusCheckXBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckBatch">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/ModulusCheckBatch" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:ModulusCheckBatchBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<soap12:operation soapAction="http://mosaicsoftware.co.uk/Services/IsBankHoliday" style="document"/>
<wsdl:input>
<soap12:body use="literal"/>
<soap12:header message="tns:IsBankHolidayBankcheckHeader" part="BankcheckHeader" use="literal"/>
</wsdl:input>
<wsdl:output>
<soap12:body use="literal"/>
</wsdl:output>
</wsdl:operation>
</wsdl:binding>
<wsdl:binding name="BankCheckHttpGet" type="tns:BankCheckHttpGet">
<http:binding verb="GET"/>
<wsdl:operation name="Hello">
<http:operation location="/Hello"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<http:operation location="/HelloWithParam"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<http:operation location="/CopyrightNotice"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<http:operation location="/ValidateSortcode"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBank">
<http:operation location="/GetBank"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<http:operation location="/ModulusCheck"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<http:operation location="/GetBankIP"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<http:operation location="/ModulusCheckIP"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<http:operation location="/ModulusCheckX"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<http:operation location="/IsBankHoliday"/>
<wsdl:input>
<http:urlEncoded/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
</wsdl:binding>
<wsdl:binding name="BankCheckHttpPost" type="tns:BankCheckHttpPost">
<http:binding verb="POST"/>
<wsdl:operation name="Hello">
<http:operation location="/Hello"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="HelloWithParam">
<http:operation location="/HelloWithParam"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="CopyrightNotice">
<http:operation location="/CopyrightNotice"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ValidateSortcode">
<http:operation location="/ValidateSortcode"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBank">
<http:operation location="/GetBank"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheck">
<http:operation location="/ModulusCheck"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="GetBankIP">
<http:operation location="/GetBankIP"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckIP">
<http:operation location="/ModulusCheckIP"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="ModulusCheckX">
<http:operation location="/ModulusCheckX"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
<wsdl:operation name="IsBankHoliday">
<http:operation location="/IsBankHoliday"/>
<wsdl:input>
<mime:content type="application/x-www-form-urlencoded"/>
</wsdl:input>
<wsdl:output>
<mime:mimeXml part="Body"/>
</wsdl:output>
</wsdl:operation>
</wsdl:binding>
<wsdl:service name="BankCheck">
<wsdl:documentation xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/"> BankCheck web-service provides functions to perform validation of sort codes and bank account numbers. To keep the method calls tidy, the service makes use of SoapHeaders for authentication. Set up your SoapHeader with your CustomerId and Password provided at the time of purchase of your licence. </wsdl:documentation>
<wsdl:port name="BankCheckSoap" binding="tns:BankCheckSoap">
<soap:address location="https://www.mosaicsoftware.co.uk/services/bankcheck/bankcheck.asmx"/>
</wsdl:port>
<wsdl:port name="BankCheckSoap12" binding="tns:BankCheckSoap12">
<soap12:address location="https://www.mosaicsoftware.co.uk/services/bankcheck/bankcheck.asmx"/>
</wsdl:port>
<wsdl:port name="BankCheckHttpGet" binding="tns:BankCheckHttpGet">
<http:address location="https://www.mosaicsoftware.co.uk/services/bankcheck/bankcheck.asmx"/>
</wsdl:port>
<wsdl:port name="BankCheckHttpPost" binding="tns:BankCheckHttpPost">
<http:address location="https://www.mosaicsoftware.co.uk/services/bankcheck/bankcheck.asmx"/>
</wsdl:port>
</wsdl:service>
</wsdl:definitions>