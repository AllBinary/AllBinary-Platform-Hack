// Generated Code Do Not Modify
namespace taghelpers;

class ValidationViewHelper extends \taghelpers\ViewHelper implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $viewInterface = null;
    public static bool $jci_ValidationViewHelper = false;

    public static function jclinit(): void {
        if (self::$jci_ValidationViewHelper) {
            return;
        }
        self::$jci_ValidationViewHelper = true;
    }

    public function initFields_ValidationViewHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ValidationViewHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ViewHelper_2($hashMap, $pageContext);
        $this->initFields_ValidationViewHelper();
        $this->viewInterface = $this->getViewObject_0();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3('Started', $this, $this->commonStrings->IS_VALID);
            }
            return $this->viewInterface->isValid_0();
        } catch (\Throwable $jxN70794) {
            $jcN70794 = \JR::caught($jxN70794);
            if (($jcN70794 is \java\lang\Exception)) {
                $e = $jcN70794;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70794;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            return $this->viewInterface->validationInfo_0();
        } catch (\Throwable $jxN71165) {
            $jcN71165 = \JR::caught($jxN71165);
            if (($jcN71165 is \java\lang\Exception)) {
                $e = $jcN71165;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'validationInfo()', $e);
            }
            return 'Unknown Validation Error';
            } else {
                throw $jxN71165;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        try {
            return $this->viewInterface->toValidationInfoDoc_0();
        } catch (\Throwable $jxN71395) {
            $jcN71395 = \JR::caught($jxN71395);
            if (($jcN71395 is \java\lang\Exception)) {
                $e = $jcN71395;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toValidationInfoDoc()', $e);
            }
            return null;
            } else {
                throw $jxN71395;
            }
        }
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        try {
            return $this->viewInterface->toValidationInfoNode_1($document);
        } catch (\Throwable $jxN71624) {
            $jcN71624 = \JR::caught($jxN71624);
            if (($jcN71624 is \java\lang\Exception)) {
                $e = $jcN71624;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toValidationInfoNode()', $e);
            }
            return null;
            } else {
                throw $jxN71624;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidationViewHelper(): void {
    \taghelpers\ValidationViewHelper::jclinit();
}

