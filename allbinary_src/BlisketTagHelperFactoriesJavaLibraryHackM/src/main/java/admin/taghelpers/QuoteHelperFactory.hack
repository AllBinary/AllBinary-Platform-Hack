// Generated Code Do Not Modify
namespace admin\taghelpers;

class QuoteHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_QuoteHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_QuoteHelperFactory) {
            return;
        }
        self::$jci_QuoteHelperFactory = true;
    }

    public function initFields_QuoteHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_QuoteHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_QuoteHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\QuoteHelper())->jinit_QuoteHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69311) {
            $jcN69311 = \JR::caught($jxN69311);
            if (($jcN69311 is \java\lang\Exception)) {
                $e = $jcN69311;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69311;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteHelperFactory(): void {
    \admin\taghelpers\QuoteHelperFactory::jclinit();
}

