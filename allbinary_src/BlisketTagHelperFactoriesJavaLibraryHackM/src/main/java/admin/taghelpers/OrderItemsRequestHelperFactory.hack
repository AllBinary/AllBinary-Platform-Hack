// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_OrderItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OrderItemsRequestHelperFactory) {
            return;
        }
        self::$jci_OrderItemsRequestHelperFactory = true;
    }

    public function initFields_OrderItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_OrderItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\OrderItemsRequestHelper())->jinit_OrderItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68479) {
            $jcN68479 = \JR::caught($jxN68479);
            if (($jcN68479 is \java\lang\Exception)) {
                $e = $jcN68479;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68479;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderItemsRequestHelperFactory(): void {
    \admin\taghelpers\OrderItemsRequestHelperFactory::jclinit();
}

