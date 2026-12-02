// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_StoreFrontHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontHelperFactory) {
            return;
        }
        self::$jci_StoreFrontHelperFactory = true;
    }

    public function initFields_StoreFrontHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_StoreFrontHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\StoreFrontHelper())->jinit_StoreFrontHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68875) {
            $jcN68875 = \JR::caught($jxN68875);
            if (($jcN68875 is \java\lang\Exception)) {
                $e = $jcN68875;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68875;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontHelperFactory(): void {
    \admin\taghelpers\StoreFrontHelperFactory::jclinit();
}

