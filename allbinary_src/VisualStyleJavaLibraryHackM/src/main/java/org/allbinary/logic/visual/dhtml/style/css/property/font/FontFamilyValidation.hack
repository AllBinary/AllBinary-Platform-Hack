// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css\property\font;

class FontFamilyValidation extends \org\allbinary\logic\visual\dhtml\style\css\property\font\FontFamilyView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public dynamic $logUtil = null;
    public static bool $jci_FontFamilyValidation = false;

    public static function jclinit(): void {
        if (self::$jci_FontFamilyValidation) {
            return;
        }
        self::$jci_FontFamilyValidation = true;
    }

    public function initFields_FontFamilyValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_FontFamilyValidation_0(): this {
        $this->jinit_FontFamilyView_0();
        $this->initFields_FontFamilyValidation();
        return $this;
    }
    public function jinit_FontFamilyValidation_1(dynamic $node): this {
        $this->jinit_FontFamilyView_1($node);
        $this->initFields_FontFamilyValidation();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('FontFamilyValidation', $this, $this->commonStrings->IS_VALID);
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('CssValidation: ' . \JR::str($valid)), $this, $this->commonStrings->IS_VALID);
            }
            return $valid;
        } catch (\Throwable $jxN69241) {
            $jcN69241 = \JR::caught($jxN69241);
            if (($jcN69241 is \java\lang\Exception)) {
                $e = $jcN69241;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate data', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN69241;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Css Font Family Property Validation Error');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN69771) {
            $jcN69771 = \JR::caught($jxN69771);
            if (($jcN69771 is \java\lang\Exception)) {
                $e = $jcN69771;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation info error', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Data';
            } else {
                throw $jxN69771;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_FontFamilyValidation(): void {
    \org\allbinary\logic\visual\dhtml\style\css\property\font\FontFamilyValidation::jclinit();
}

