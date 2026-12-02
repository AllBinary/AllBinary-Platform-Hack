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
        } catch (\Throwable $jxN69630) {
            $jcN69630 = \JR::caught($jxN69630);
            if (($jcN69630 is \java\lang\Exception)) {
                $e = $jcN69630;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN69630;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            return $this->viewInterface->validationInfo_0();
        } catch (\Throwable $jxN70001) {
            $jcN70001 = \JR::caught($jxN70001);
            if (($jcN70001 is \java\lang\Exception)) {
                $e = $jcN70001;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'validationInfo()', $e);
            }
            return 'Unknown Validation Error';
            } else {
                throw $jxN70001;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        try {
            return $this->viewInterface->toValidationInfoDoc_0();
        } catch (\Throwable $jxN70231) {
            $jcN70231 = \JR::caught($jxN70231);
            if (($jcN70231 is \java\lang\Exception)) {
                $e = $jcN70231;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toValidationInfoDoc()', $e);
            }
            return null;
            } else {
                throw $jxN70231;
            }
        }
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        try {
            return $this->viewInterface->toValidationInfoNode_1($document);
        } catch (\Throwable $jxN70460) {
            $jcN70460 = \JR::caught($jxN70460);
            if (($jcN70460 is \java\lang\Exception)) {
                $e = $jcN70460;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toValidationInfoNode()', $e);
            }
            return null;
            } else {
                throw $jxN70460;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidationViewHelper(): void {
    \taghelpers\ValidationViewHelper::jclinit();
}

