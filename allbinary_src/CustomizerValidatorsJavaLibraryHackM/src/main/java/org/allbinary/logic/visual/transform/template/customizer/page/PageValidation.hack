// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\page;

class PageValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $title = null;
    public static bool $jci_PageValidation = false;

    public static function jclinit(): void {
        if (self::$jci_PageValidation) {
            return;
        }
        self::$jci_PageValidation = true;
    }

    public function initFields_PageValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PageValidation_0(): this {
        $this->jinit_Validation_0();
        $this->initFields_PageValidation();
        $this->title = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation())->jinit_TitleValidation_0();
        return $this;
    }
    public function jinit_PageValidation_1_Document(dynamic $document): this {
        $this->jinit_Validation_0();
        $this->initFields_PageValidation();
        $node = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->NAME, $document->getElementsByTagName_1(\org\allbinary\business\page\PageData::getInstance_0()->NAME));
        $this->title = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation())->jinit_TitleValidation_1($node);
        return $this;
    }
    public function jinit_PageValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Validation_0();
        $this->initFields_PageValidation();
        $this->getFormData_1($hashMap);
        return $this;
    }
    public function getFormData_1(dynamic $hashMap): void {
        $this->title = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation())->jinit_TitleValidation_1($hashMap);
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('PageValidation', $this, $this->commonStrings->IS_VALID);
            }
            if ((!\JV::booleanValue_0($this->title->isValid_0()))) {
                $valid = false;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('PageValidation: ' . \JR::str($valid)), $this, $this->commonStrings->IS_VALID);
            }
            return $valid;
        } catch (\Throwable $jxN71160) {
            $jcN71160 = \JR::caught($jxN71160);
            if (($jcN71160 is \java\lang\Exception)) {
                $e = $jcN71160;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71160;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((!\JV::booleanValue_0($this->title->isValid_0()))) {
                $stringBuffer->append_1($this->title->validationInfo_0());
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71747) {
            $jcN71747 = \JR::caught($jxN71747);
            if (($jcN71747 is \java\lang\Exception)) {
                $e = $jcN71747;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN71747;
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
        $node = $document->createElement_1(\org\allbinary\business\page\PageData::getInstance_0()->NAME);
        $node->appendChild_1($this->title->toXmlNode_1($document));
        return $node;
    }
    public function jinit_PageValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->jinit_PageValidation_1_Document($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_PageValidation_1_HashMap($a1);
        }
        return $this->jinit_PageValidation_1_Document($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_PageValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\page\PageValidation::jclinit();
}

