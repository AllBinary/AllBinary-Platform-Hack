// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\hedges\heading;

class HeadingValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $title = null;
    public dynamic $logo = null;
    public static bool $jci_HeadingValidation = false;

    public static function jclinit(): void {
        if (self::$jci_HeadingValidation) {
            return;
        }
        self::$jci_HeadingValidation = true;
    }

    public function initFields_HeadingValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_HeadingValidation_0(): this {
        $this->jinit_Validation_0();
        $this->initFields_HeadingValidation();
        $this->title = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation())->jinit_TitleValidation_0();
        $this->logo = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoValidation())->jinit_LogoValidation_0();
        return $this;
    }
    public function jinit_HeadingValidation_1_Document(dynamic $document): this {
        $this->jinit_Validation_0();
        $this->initFields_HeadingValidation();
        $headingNodeList = $document->getElementsByTagName_1(\org\allbinary\logic\visual\transform\template\customizer\hedges\heading\HeadingData::$NAME);
        $titleNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->NAME, $headingNodeList->item_1(0)->getChildNodes_0());
        $logoNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoData::getInstance_0()->NAME, $headingNodeList->item_1(0)->getChildNodes_0());
        $this->title = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation())->jinit_TitleValidation_1($titleNode);
        $this->logo = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoValidation())->jinit_LogoValidation_1($logoNode);
        return $this;
    }
    public function jinit_HeadingValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Validation_0();
        $this->initFields_HeadingValidation();
        $this->getFormData_1($hashMap);
        return $this;
    }
    public function getFormData_1(dynamic $hashMap): void {
        $this->title = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation())->jinit_TitleValidation_1($hashMap);
        $this->logo = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoValidation())->jinit_LogoValidation_1($hashMap);
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            $titleValid = true;
            $logoValid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->IS_VALID);
            }
            if ((!\JV::booleanValue_0($this->title->isValid_0()))) {
                $titleValid = false;
            }
            if ((!\JV::booleanValue_0($this->logo->isValid_0()))) {
                $logoValid = false;
            } else {
                $this->logo->processLogoFile_0();
            }
            if (((!\JN::booleanValue_0($titleValid)) && (!\JN::booleanValue_0($logoValid)))) {
                $valid = false;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('HeadingValidation: ' . \JR::str($valid)), $this, $this->commonStrings->IS_VALID);
            }
            return $valid;
        } catch (\Throwable $jxN71847) {
            $jcN71847 = \JR::caught($jxN71847);
            if (($jcN71847 is \java\lang\Exception)) {
                $e = $jcN71847;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71847;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $valid = true;
            $titleValid = true;
            $logoValid = true;
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((!\JV::booleanValue_0($this->title->isValid_0()))) {
                $titleValid = false;
            }
            if ((!\JV::booleanValue_0($this->logo->isValid_0()))) {
                $logoValid = false;
            }
            if (((!\JN::booleanValue_0($titleValid)) && (!\JN::booleanValue_0($logoValid)))) {
                $valid = false;
            }
            if ((!\JN::booleanValue_0($valid))) {
                $stringBuffer->append_1('Include a title and/or logo for the header.');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72732) {
            $jcN72732 = \JR::caught($jxN72732);
            if (($jcN72732 is \java\lang\Exception)) {
                $e = $jcN72732;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN72732;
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
        $node = $document->createElement_1(\org\allbinary\logic\visual\transform\template\customizer\hedges\heading\HeadingData::$NAME);
        $node->appendChild_1($this->logo->toXmlNode_1($document));
        $node->appendChild_1($this->title->toXmlNode_1($document));
        return $node;
    }
    public function jinit_HeadingValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->jinit_HeadingValidation_1_Document($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_HeadingValidation_1_HashMap($a1);
        }
        return $this->jinit_HeadingValidation_1_Document($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_HeadingValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\hedges\heading\HeadingValidation::jclinit();
}

