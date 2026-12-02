// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHistoryHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_OrderHistoryHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryHelperFactory) {
            return;
        }
        self::$jci_OrderHistoryHelperFactory = true;
    }

    public function initFields_OrderHistoryHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderHistoryHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_OrderHistoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\OrderHistoryHelper())->jinit_OrderHistoryHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69487) {
            $jcN69487 = \JR::caught($jxN69487);
            if (($jcN69487 is \java\lang\Exception)) {
                $e = $jcN69487;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69487;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryHelperFactory(): void {
    \admin\taghelpers\OrderHistoryHelperFactory::jclinit();
}

