// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\bodies\title;

class TitleBodyValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $body = null;
    public dynamic $titleValidation = null;
    public static bool $jci_TitleBodyValidation = false;

    public static function jclinit(): void {
        if (self::$jci_TitleBodyValidation) {
            return;
        }
        self::$jci_TitleBodyValidation = true;
    }

    public function initFields_TitleBodyValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TitleBodyValidation_0(): this {
        $this->jinit_Validation_0();
        $this->initFields_TitleBodyValidation();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->body = $stringUtil->EMPTY_STRING;
        $this->titleValidation = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleNotRequiredValidation())->jinit_TitleNotRequiredValidation_0();
        return $this;
    }
    public function jinit_TitleBodyValidation_1_Document(dynamic $document): this {
        $this->jinit_Validation_0();
        $this->initFields_TitleBodyValidation();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, 'Constructor(document)');
        }
        $nodeList = $document->getElementsByTagName_1(\org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->NAME);
        $index = 0;
        for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $aBodyNode = $nodeList->item_1($index);
            $aBodyValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\data\tree\dom\DomData::$VALUE, $aBodyNode->getChildNodes_0());
            $this->body = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($aBodyValueNode);
            $titleNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->NAME, $aBodyNode->getChildNodes_0());
            $this->titleValidation = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleNotRequiredValidation())->jinit_TitleNotRequiredValidation_1($titleNode);
            if (($index > 1)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('To Many Body Nodes', $this, $this->commonStrings->CONSTRUCTOR);
                }
            }
        }
        return $this;
    }
    public function jinit_TitleBodyValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Validation_0();
        $this->initFields_TitleBodyValidation();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'Constructor(hashmap)');
        }
        $this->getFormData_1($hashMap);
        return $this;
    }
    public function getFormData_1(dynamic $hashMap): void {
        $this->body = $hashMap->get_1(\org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->NAME);
        $this->titleValidation = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleNotRequiredValidation())->jinit_TitleNotRequiredValidation_1($hashMap);
    }
    public function isValid_0(): dynamic {
        try {
            $isValid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('TitleBodyValidation', $this, $this->commonStrings->IS_VALID);
            }
            if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidNotRequired_3($this->body, \org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->MIN, \org\allbinary\logic\communication\sql\AbSqlData::$MAXBLOB))) {
                $isValid = false;
            }
            if ((!\JV::booleanValue_0($this->titleValidation->isValid_0()))) {
                $isValid = false;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('TitleBodyValidation: ' . \JR::str($isValid)), $this, $this->commonStrings->IS_VALID);
            }
            return $isValid;
        } catch (\Throwable $jxN72920) {
            $jcN72920 = \JR::caught($jxN72920);
            if (($jcN72920 is \java\lang\Exception)) {
                $e = $jcN72920;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN72920;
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
        } catch (\Throwable $jxN73634) {
            $jcN73634 = \JR::caught($jxN73634);
            if (($jcN73634 is \java\lang\Exception)) {
                $e = $jcN73634;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN73634;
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
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Title Body: ' . \JR::s($this->body)), $this, 'toXmlNode(document)');
        }
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::getInstance_0()->NAME, $this->body);
        $node->appendChild_1($this->titleValidation->toXmlNode_1($document));
        return $node;
    }
    public function jinit_TitleBodyValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->jinit_TitleBodyValidation_1_Document($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_TitleBodyValidation_1_HashMap($a1);
        }
        return $this->jinit_TitleBodyValidation_1_Document($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleBodyValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\bodies\title\TitleBodyValidation::jclinit();
}

