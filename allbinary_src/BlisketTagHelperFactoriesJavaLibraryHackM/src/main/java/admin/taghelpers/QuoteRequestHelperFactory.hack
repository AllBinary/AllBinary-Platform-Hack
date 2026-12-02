// Generated Code Do Not Modify
namespace admin\taghelpers;

class QuoteRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_QuoteRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_QuoteRequestHelperFactory) {
            return;
        }
        self::$jci_QuoteRequestHelperFactory = true;
    }

    public function initFields_QuoteRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_QuoteRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_QuoteRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\QuoteRequestHelper())->jinit_QuoteRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69478) {
            $jcN69478 = \JR::caught($jxN69478);
            if (($jcN69478 is \java\lang\Exception)) {
                $e = $jcN69478;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69478;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteRequestHelperFactory(): void {
    \admin\taghelpers\QuoteRequestHelperFactory::jclinit();
}

