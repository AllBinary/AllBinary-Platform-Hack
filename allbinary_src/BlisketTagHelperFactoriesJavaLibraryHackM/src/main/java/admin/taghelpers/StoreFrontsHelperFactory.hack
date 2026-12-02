// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontsHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_StoreFrontsHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsHelperFactory) {
            return;
        }
        self::$jci_StoreFrontsHelperFactory = true;
    }

    public function initFields_StoreFrontsHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontsHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_StoreFrontsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\StoreFrontsHelper())->jinit_StoreFrontsHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68676) {
            $jcN68676 = \JR::caught($jxN68676);
            if (($jcN68676 is \java\lang\Exception)) {
                $e = $jcN68676;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68676;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsHelperFactory(): void {
    \admin\taghelpers\StoreFrontsHelperFactory::jclinit();
}

