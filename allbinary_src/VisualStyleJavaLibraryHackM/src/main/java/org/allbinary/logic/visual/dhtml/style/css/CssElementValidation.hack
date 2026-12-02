// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css;

class CssElementValidation extends \org\allbinary\logic\visual\dhtml\style\css\CssElementView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public dynamic $logUtil = null;
    public static bool $jci_CssElementValidation = false;

    public static function jclinit(): void {
        if (self::$jci_CssElementValidation) {
            return;
        }
        self::$jci_CssElementValidation = true;
    }

    public function initFields_CssElementValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CssElementValidation_0(): this {
        $this->jinit_CssElementView_0();
        $this->initFields_CssElementValidation();
        return $this;
    }
    public function jinit_CssElementValidation_1(dynamic $node): this {
        $this->jinit_CssElementView_1($node);
        $this->initFields_CssElementValidation();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('CssElementValidation', $this, $this->commonStrings->IS_VALID);
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('CssElementValidation: ' . \JR::str($valid)), $this, $this->commonStrings->IS_VALID);
            }
            return $valid;
        } catch (\Throwable $jxN69208) {
            $jcN69208 = \JR::caught($jxN69208);
            if (($jcN69208 is \java\lang\Exception)) {
                $e = $jcN69208;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate data', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN69208;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->getValue_0());
            $stringBuffer->append_1(' Css Style is not valid.');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN69727) {
            $jcN69727 = \JR::caught($jxN69727);
            if (($jcN69727 is \java\lang\Exception)) {
                $e = $jcN69727;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation info error', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Data';
            } else {
                throw $jxN69727;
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
function jclinit_CssElementValidation(): void {
    \org\allbinary\logic\visual\dhtml\style\css\CssElementValidation::jclinit();
}

