// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\tax\modules;

class SimpleStateTaxModule extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\money\tax\modules\TaxModuleInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $streetAddress = null;
    public dynamic $storeFrontInterface = null;
    public dynamic $ALL = null;
    public dynamic $STATETAXPATH = null;
    public dynamic $STATETAXFILE = null;
    public dynamic $document = null;
    public static bool $jci_SimpleStateTaxModule = false;

    public static function jclinit(): void {
        if (self::$jci_SimpleStateTaxModule) {
            return;
        }
        self::$jci_SimpleStateTaxModule = true;
    }

    public function initFields_SimpleStateTaxModule(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->ALL = \org\allbinary\string\CommonPhoneStrings::getInstance_0()->STAR;
        $this->STATETAXPATH = '/generic/taxes/';
        $this->STATETAXFILE = 'stateTaxation.xml';
        return $this;
    }
    public function jinit_SimpleStateTaxModule_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SimpleStateTaxModule();
        return $this;
    }
    public function getTaxRate_2(dynamic $streetAddress, dynamic $storeFrontInterface): dynamic {
        $this->streetAddress = $streetAddress;
        $this->storeFrontInterface = $storeFrontInterface;
        $fileAbPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH)) . \JR::s($this->storeFrontInterface->getName_0())) . \JR::s($this->STATETAXPATH)), $this->STATETAXFILE);
        $data = (new \org\allbinary\logic\control\crypt\file\CryptFileReader())->jinit_CryptFileReader_2(\org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->UNCRYPTED_EXTENSION, \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->ENCRYPTED_EXTENSION)->get_1($fileAbPath);
        $this->document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($data);
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAX)) {
            $this->logUtil->putF_3(('Tax Doc: ' . \JR::s(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->document))), $this, 'getTaxRate');
        }
        $state = $this->streetAddress->getState_0();
        $country = $this->streetAddress->getCountry_0();
        $state = \JS::toUpperCase_0($state);
        $nodeList = $this->document->getElementsByTagName_1(\org\allbinary\business\user\commerce\money\tax\components\TaxData::$NAME);
        $index = 0;
        for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            $taxNodeChildren = $node->getChildNodes_0();
            $streetAddressNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$NAME, $taxNodeChildren);
            $taxableStreetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($streetAddressNode);
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if ((((!$stringValidationUtil->isEmpty_1($country)) && (!$stringValidationUtil->isEmpty_1($taxableStreetAddress->getCountry_0()))) && (\JS::compareTo_1($country, $taxableStreetAddress->getCountry_0()) == 0))) {
                if (((($state !== null) && ($taxableStreetAddress->getState_0() !== null)) && (\JS::compareTo_1($state, $taxableStreetAddress->getState_0()) == 0))) {
                    $rateNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\commerce\money\tax\components\TaxData::$RATE, $taxNodeChildren);
                    $taxRate = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($rateNode);
                    $taxRateFloat = \JR::box('Float', (((float) (\JN::floatValue_0(\JR::box('Float', $taxRate)))) * 0.01));
                    return $taxRateFloat;
                }
            }
        }
        return \JR::box('Float', 0);
    }
    public function isValid_2(dynamic $streetAddress, dynamic $storeFrontInterface): dynamic {
        try {
            $this->streetAddress = $streetAddress;
            $this->storeFrontInterface = $storeFrontInterface;
            $fileAbPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH)) . \JR::s($this->storeFrontInterface->getName_0())) . \JR::s($this->STATETAXPATH)), $this->STATETAXFILE);
            $data = (new \org\allbinary\logic\control\crypt\file\CryptFileReader())->jinit_CryptFileReader_2(\org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->UNCRYPTED_EXTENSION, \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->ENCRYPTED_EXTENSION)->get_1($fileAbPath);
            $this->document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($data);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAX)) {
                $this->logUtil->putF_3(('Tax Doc: ' . \JR::s(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->document))), $this, $this->commonStrings->IS_VALID);
            }
            $country = $this->streetAddress->getCountry_0();
            $rootNode = $this->document->getElementsByTagName_1(\org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->NAME)->item_1(0);
            $nodeList = $this->document->getElementsByTagName_1(\org\allbinary\business\user\commerce\money\tax\components\TaxData::$NAME);
            $index = 0;
            for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
                $node = $nodeList->item_1($index);
                $taxNodeChildren = $node->getChildNodes_0();
                $streetAddressNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\user\address\StreetAddressData::$NAME, $taxNodeChildren);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAX)) {
                    $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                    $stringBuffer->append_1('StreetAddress Node: ');
                    $stringBuffer->append_1($streetAddressNode->getNodeName_0());
                    $stringBuffer->append_1(' Value: ');
                    $stringBuffer->append_1($streetAddressNode->getNodeValue_0());
                    $stringBuffer->append_1(' Number Of Children: ');
                    $stringBuffer->appendint_1(\JR::d2i($streetAddressNode->getChildNodes_0()->getLength_0()));
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->IS_VALID);
                }
                $taxableStreetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($streetAddressNode);
                $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
                if ((((!$stringValidationUtil->isEmpty_1($country)) && (!$stringValidationUtil->isEmpty_1($taxableStreetAddress->getCountry_0()))) && (\JS::compareTo_1($taxableStreetAddress->getCountry_0(), $this->ALL) == 0))) {
                    return true;
                }
                if ((((!$stringValidationUtil->isEmpty_1($country)) && (!$stringValidationUtil->isEmpty_1($taxableStreetAddress->getCountry_0()))) && (\JS::compareTo_1($country, $taxableStreetAddress->getCountry_0()) == 0))) {
                    $state = $this->streetAddress->getState_0();
                    if (($state !== null)) {
                        return true;
                    }
                }
            }
            return false;
        } catch (\Throwable $jxN73820) {
            $jcN73820 = \JR::caught($jxN73820);
            if (($jcN73820 is \java\lang\Exception)) {
                $e = $jcN73820;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN73820;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleStateTaxModule(): void {
    \org\allbinary\business\user\commerce\money\tax\modules\SimpleStateTaxModule::jclinit();
}

