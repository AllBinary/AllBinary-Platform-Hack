// Generated Code Do Not Modify
namespace org\allbinary\business\user\address;

class StreetAddress extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $id = null;
    public dynamic $name = null;
    public dynamic $street = null;
    public dynamic $city = null;
    public dynamic $state = null;
    public dynamic $code = null;
    public dynamic $country = null;
    public bool $isDefault = false;
    public static bool $jci_StreetAddress = false;

    public static function jclinit(): void {
        if (self::$jci_StreetAddress) {
            return;
        }
        self::$jci_StreetAddress = true;
    }

    public function initFields_StreetAddress(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->isDefault = false;
        return $this;
    }
    public function jinit_StreetAddress_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddress();
        return $this;
    }
    public function jinit_StreetAddress_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddress();
        $nameNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$NAME, $node->getChildNodes_0());
        $this->name = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($nameNode);
        $streetNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$STREET, $node->getChildNodes_0());
        $this->street = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($streetNode);
        $cityNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$CITY, $node->getChildNodes_0());
        $this->city = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($cityNode);
        $stateNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$STATE, $node->getChildNodes_0());
        $this->state = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($stateNode);
        $codeNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$CODE, $node->getChildNodes_0());
        $this->code = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($codeNode);
        $countryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$COUNTRY, $node->getChildNodes_0());
        $this->country = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($countryNode);
        $this->log_0();
        return $this;
    }
    public function jinit_StreetAddress_1_StreetAddress(dynamic $streetAddress): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddress();
        $this->id = $streetAddress->getId_0();
        $this->name = $streetAddress->getName_0();
        $this->street = $streetAddress->getStreet_0();
        $this->city = $streetAddress->getCity_0();
        $this->state = $streetAddress->getState_0();
        $this->code = $streetAddress->getCode_0();
        $this->country = $streetAddress->getCountry_0();
        $this->isDefault = $streetAddress->isDefault_0();
        $this->log_0();
        return $this;
    }
    public function jinit_StreetAddress_1_HttpServletRequest(dynamic $request): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddress();
        $this->setId_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$ID));
        $this->setName_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$NAME));
        $this->setStreet_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$STREET));
        $this->setCity_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$CITY));
        $this->setState_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$STATE));
        $this->setCode_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$CODE));
        $this->setCountry_1($request->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$COUNTRY));
        $this->log_0();
        return $this;
    }
    public function jinit_StreetAddress_6(dynamic $name, dynamic $street, dynamic $city, dynamic $state, dynamic $code, dynamic $country): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddress();
        $this->name = $name;
        $this->street = $street;
        $this->city = $city;
        $this->state = $state;
        $this->code = $code;
        $this->country = $country;
        $this->log_0();
        return $this;
    }
    public function jinit_StreetAddress_1_HashMap(dynamic $address): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddress();
        $this->id = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$ID);
        $this->name = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$NAME);
        $this->street = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$STREET);
        $this->city = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$CITY);
        $this->state = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$STATE);
        $this->code = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$CODE);
        $this->country = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$COUNTRY);
        $def = $address->get_1(\org\allbinary\business\user\address\StreetAddressData::$DEFAULT);
        if ((($def !== null) && (\JS::compareTo_1($def, \org\allbinary\business\user\address\StreetAddressData::$DEFAULT) == 0))) {
            $this->isDefault = true;
        } else {
            $this->isDefault = false;
        }
        $this->log_0();
        return $this;
    }
    public function log_0(): void {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
            $this->logUtil->putF_3(("Created Address: \n" . \JR::str($this->toHashMap_0())), $this, 'log');
        }
    }
    public function setId_1(dynamic $id): void {
        $this->id = $id;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function setStreet_1(dynamic $value): void {
        $this->street = $value;
    }
    public function setCity_1(dynamic $value): void {
        $this->city = $value;
    }
    public function setState_1(dynamic $value): void {
        $this->state = $value;
    }
    public function setCode_1(dynamic $value): void {
        $this->code = $value;
    }
    public function setCountry_1(dynamic $value): void {
        $this->country = $value;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getStreet_0(): dynamic {
        return $this->street;
    }
    public function getCity_0(): dynamic {
        return $this->city;
    }
    public function getState_0(): dynamic {
        return $this->state;
    }
    public function getCode_0(): dynamic {
        return $this->code;
    }
    public function getCountry_0(): dynamic {
        return $this->country;
    }
    public function getId_0(): dynamic {
        return $this->id;
    }
    public function isDefault_0(): bool {
        return $this->isDefault;
    }
    public function isEmpty_0(): dynamic {
        $EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        if ((((((((((((($this->getName_0() === null) && (\JS::compareTo_1($this->getName_0(), $EMPTY_STRING) == 0)) && ($this->getStreet_0() === null)) && (\JS::compareTo_1($this->getStreet_0(), $EMPTY_STRING) == 0)) && ($this->getCity_0() === null)) && (\JS::compareTo_1($this->getCity_0(), $EMPTY_STRING) == 0)) && ($this->getState_0() === null)) && (\JS::compareTo_1($this->getState_0(), $EMPTY_STRING) == 0)) && ($this->getCode_0() === null)) && (\JS::compareTo_1($this->getCode_0(), $EMPTY_STRING) == 0)) && ($this->getCountry_0() === null)) && (\JS::compareTo_1($this->getCountry_0(), $EMPTY_STRING) == 0))) {
            return true;
        }
        return false;
    }
    public function isValid_0(): dynamic {
        $EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        if ((((((((((((($this->getName_0() === null) || (\JS::compareTo_1($this->getName_0(), $EMPTY_STRING) == 0)) || ($this->getStreet_0() === null)) || (\JS::compareTo_1($this->getStreet_0(), $EMPTY_STRING) == 0)) || ($this->getCity_0() === null)) || (\JS::compareTo_1($this->getCity_0(), $EMPTY_STRING) == 0)) || ($this->getState_0() === null)) || (\JS::compareTo_1($this->getState_0(), $EMPTY_STRING) == 0)) || ($this->getCode_0() === null)) || (\JS::compareTo_1($this->getCode_0(), $EMPTY_STRING) == 0)) || ($this->getCountry_0() === null)) || (\JS::compareTo_1($this->getCountry_0(), $EMPTY_STRING) == 0))) {
            return false;
        }
        return true;
    }
    public function validationInfo_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Address Failed To Validate - All fields must contain data.<br></br>');
        $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
        if ((!$stringValidationUtil->isValidRequired_3($this->getName_0(), \org\allbinary\business\user\address\StreetAddressData::$MIN, \org\allbinary\business\user\address\StreetAddressData::$MAX))) {
            $stringBuffer->append_1('Please enter a valid name');
            $stringBuffer->append_1('<br></br>');
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->getStreet_0(), \org\allbinary\business\user\address\StreetAddressData::$MIN, \org\allbinary\business\user\address\StreetAddressData::$MAX))) {
            $stringBuffer->append_1('Please enter a valid street');
            $stringBuffer->append_1('<br></br>');
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->getCity_0(), \org\allbinary\business\user\address\StreetAddressData::$MIN, \org\allbinary\business\user\address\StreetAddressData::$MAX))) {
            $stringBuffer->append_1('Please enter a valid city');
            $stringBuffer->append_1('<br></br>');
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->getState_0(), \org\allbinary\business\user\address\StreetAddressData::$MIN, \org\allbinary\business\user\address\StreetAddressData::$MAX))) {
            $stringBuffer->append_1('Please enter a valid state');
            $stringBuffer->append_1('<br></br>');
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->getCode_0(), \org\allbinary\business\user\address\StreetAddressData::$MIN, \org\allbinary\business\user\address\StreetAddressData::$MAX))) {
            $stringBuffer->append_1('Please enter a valid zipcode');
            $stringBuffer->append_1('<br></br>');
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->getCountry_0(), \org\allbinary\business\user\address\StreetAddressData::$MIN, \org\allbinary\business\user\address\StreetAddressData::$MAX))) {
            $stringBuffer->append_1('Please enter a valid country');
            $stringBuffer->append_1('<br></br>');
        }
        return $stringBuffer->toString_0();
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        try {
            $node = $document->createElement_1(\org\allbinary\business\user\address\StreetAddressData::$FORM);
            $node->appendChild_1($this->toXmlNode_1($document));
            return $node;
        } catch (\Throwable $jxN78220) {
            $jcN78220 = \JR::caught($jxN78220);
            if (($jcN78220 is \java\lang\Exception)) {
                $e = $jcN78220;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'toValidationInfoNode', $e);
            }
            return null;
            } else {
                throw $jxN78220;
            }
        }
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$ID, $this->id);
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$NAME, $this->name);
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$STREET, $this->street);
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$CITY, $this->city);
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$STATE, $this->state);
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$CODE, $this->code);
        $hashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$COUNTRY, $this->country);
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $hashMap = $this->toHashMap_0();
        $keySet = $hashMap->keySet_0();
        $keyArray = $keySet->toArray_0();
        $size = \JR::alen($keyArray);
        $node = $document->createElement_1(\org\allbinary\business\user\address\StreetAddressData::$ADDRESS);
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $name = $keyArray->a[$i];
            $value = $stringUtil->getNonNull_1($hashMap->get_1($name));
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
        }
        return $node;
    }
    public function jinit_StreetAddress_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_StreetAddress_1_Node($a1);
        }
        if ((\JR::isA($a1, 'StreetAddress') || $a1 === null)) {
            return $this->jinit_StreetAddress_1_StreetAddress($a1);
        }
        if ((\JR::isA($a1, 'HttpServletRequest') || $a1 === null)) {
            return $this->jinit_StreetAddress_1_HttpServletRequest($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_StreetAddress_1_HashMap($a1);
        }
        return $this->jinit_StreetAddress_1_Node($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_StreetAddress(): void {
    \org\allbinary\business\user\address\StreetAddress::jclinit();
}

