// Generated Code Do Not Modify
namespace taghelpers;

class OrderHistoryHelperFactory extends \java\lang\Object_ {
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
        $this->jinit_Object_0();
        $this->initFields_OrderHistoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \taghelpers\OrderHistoryHelper())->jinit_OrderHistoryHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69547) {
            $jcN69547 = \JR::caught($jxN69547);
            if (($jcN69547 is \java\lang\Exception)) {
                $e = $jcN69547;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69547;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryHelperFactory(): void {
    \taghelpers\OrderHistoryHelperFactory::jclinit();
}

