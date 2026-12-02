// Generated Code Do Not Modify
namespace admin\tags;

class QuoteRequestTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $storeName = null;
    public static bool $jci_QuoteRequestTag = false;

    public static function jclinit(): void {
        if (self::$jci_QuoteRequestTag) {
            return;
        }
        self::$jci_QuoteRequestTag = true;
    }

    public function initFields_QuoteRequestTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_QuoteRequestTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_QuoteRequestTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\QuoteHelperFactory())->jinit_QuoteHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\QuoteRequestHelperFactory())->jinit_QuoteRequestHelperFactory_0());
        return $this;
    }
    public function setStoreName_1(dynamic $storeName): void {
        $this->storeName = $storeName;
    }
    public function email_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\QuoteHelperFactory())->jinit_QuoteHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('email', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70178) {
            $jcN70178 = \JR::caught($jxN70178);
            if (($jcN70178 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70178;
            throw \JR::t($e);
            } else if (($jcN70178 is \java\lang\Exception)) {
                $e = $jcN70178;
            $error = 'Failed to send QuoteRequest emails';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'sendEmail()', $e);
            }
            return $error;
            } else {
                throw $jxN70178;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
                if ((\JV::compareTo_1($this->getCommand_0(), 'EMAIL') == 0)) {
                    $this->email_0();
                    return $this->EVAL_BODY_INCLUDE;
                } else {
                    return parent::doStartTag_0();
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN70713) {
            $jcN70713 = \JR::caught($jxN70713);
            if (($jcN70713 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70713;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN70713 is \java\lang\Exception)) {
                $e = $jcN70713;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN70713;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteRequestTag(): void {
    \admin\tags\QuoteRequestTag::jclinit();
}

