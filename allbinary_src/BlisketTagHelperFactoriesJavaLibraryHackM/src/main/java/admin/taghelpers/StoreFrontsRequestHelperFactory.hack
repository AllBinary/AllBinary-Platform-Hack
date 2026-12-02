// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_StoreFrontsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsRequestHelperFactory) {
            return;
        }
        self::$jci_StoreFrontsRequestHelperFactory = true;
    }

    public function initFields_StoreFrontsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_StoreFrontsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\StoreFrontsRequestHelper())->jinit_StoreFrontsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69337) {
            $jcN69337 = \JR::caught($jxN69337);
            if (($jcN69337 is \java\lang\Exception)) {
                $e = $jcN69337;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69337;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsRequestHelperFactory(): void {
    \admin\taghelpers\StoreFrontsRequestHelperFactory::jclinit();
}

