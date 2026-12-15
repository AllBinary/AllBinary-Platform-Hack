// Generated Code Do Not Modify
namespace tags;

class XmlValidationTransformTag extends \tags\TransformTag {
    public dynamic $logUtil = null;
    public static bool $jci_XmlValidationTransformTag = false;

    public static function jclinit(): void {
        if (self::$jci_XmlValidationTransformTag) {
            return;
        }
        self::$jci_XmlValidationTransformTag = true;
    }

    public function initFields_XmlValidationTransformTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_XmlValidationTransformTag_0(): this {
        $this->jinit_TransformTag_0();
        $this->initFields_XmlValidationTransformTag();
        return $this;
    }
    public function isValid_0(): bool {
        try {
            $helperClass = \JR::getClass($this->getHelper_0());
            $method = $helperClass->getMethod_2($this->commonStrings->IS_VALID, null);
            $result = $method->invoke_2($this->getHelper_0(), null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN69732) {
            $jcN69732 = \JR::caught($jxN69732);
            if (($jcN69732 is \java\lang\Exception)) {
                $e = $jcN69732;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->IS_VALID, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69732;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            $this->setHelper_0();
            if ($this->isValid_0()) {
                parent::doStartTag_0();
                return $this->EVAL_BODY_INCLUDE;
            } else {
                parent::doStartTag_0();
                return $this->SKIP_BODY;
            }
        } catch (\Throwable $jxN70164) {
            $jcN70164 = \JR::caught($jxN70164);
            if (($jcN70164 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70164;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN70164 is \java\lang\Exception)) {
                $e = $jcN70164;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN70164;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlValidationTransformTag(): void {
    \tags\XmlValidationTransformTag::jclinit();
}

