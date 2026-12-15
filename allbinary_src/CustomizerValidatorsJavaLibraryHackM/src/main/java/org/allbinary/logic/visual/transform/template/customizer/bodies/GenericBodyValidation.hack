// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\bodies;

class GenericBodyValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $body = null;
    public static bool $jci_GenericBodyValidation = false;

    public static function jclinit(): void {
        if (self::$jci_GenericBodyValidation) {
            return;
        }
        self::$jci_GenericBodyValidation = true;
    }

    public function initFields_GenericBodyValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GenericBodyValidation_0(): this {
        $this->jinit_Validation_0();
        $this->initFields_GenericBodyValidation();
        $this->body = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_GenericBodyValidation_1_Document(dynamic $document): this {
        $this->jinit_Validation_0();
        $this->initFields_GenericBodyValidation();
        $nodeList = $document->getElementsByTagName_1(\org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->NAME);
        $index = 0;
        for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $aBodyNode = $nodeList->item_1($index);
            $aBodyValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\data\tree\dom\DomData::$VALUE, $aBodyNode->getChildNodes_0());
            $this->body = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($aBodyValueNode);
        }
        return $this;
    }
    public function jinit_GenericBodyValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Validation_0();
        $this->initFields_GenericBodyValidation();
        $this->getFormData_1($hashMap);
        return $this;
    }
    public function getFormData_1(dynamic $hashMap): void {
        $this->body = $hashMap->get_1(\org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->NAME);
    }
    public function isValid_0(): dynamic {
        try {
            $isValid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->IS_VALID);
            }
            if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidNotRequired_3($this->body, \org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->MIN, \org\allbinary\logic\communication\sql\AbSqlData::$MAXBLOB))) {
                $isValid = false;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('BodyValidation: ' . \JR::str($isValid)), $this, $this->commonStrings->IS_VALID);
            }
            return $isValid;
        } catch (\Throwable $jxN71823) {
            $jcN71823 = \JR::caught($jxN71823);
            if (($jcN71823 is \java\lang\Exception)) {
                $e = $jcN71823;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71823;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            {
                $stringBuffer->append_1('Error: Data submitted is < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->MIN);
                $stringBuffer->append_1(' or > ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXBLOB);
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72476) {
            $jcN72476 = \JR::caught($jxN72476);
            if (($jcN72476 is \java\lang\Exception)) {
                $e = $jcN72476;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN72476;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->NAME, $this->body);
        return $node;
    }
    public function jinit_GenericBodyValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->jinit_GenericBodyValidation_1_Document($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_GenericBodyValidation_1_HashMap($a1);
        }
        return $this->jinit_GenericBodyValidation_1_Document($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericBodyValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\bodies\GenericBodyValidation::jclinit();
}

