// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHistoryRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_OrderHistoryRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryRequestHelperFactory) {
            return;
        }
        self::$jci_OrderHistoryRequestHelperFactory = true;
    }

    public function initFields_OrderHistoryRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderHistoryRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_OrderHistoryRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\OrderHistoryRequestHelper())->jinit_OrderHistoryRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68484) {
            $jcN68484 = \JR::caught($jxN68484);
            if (($jcN68484 is \java\lang\Exception)) {
                $e = $jcN68484;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68484;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryRequestHelperFactory(): void {
    \admin\taghelpers\OrderHistoryRequestHelperFactory::jclinit();
}

