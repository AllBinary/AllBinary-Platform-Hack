// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicOptionItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_BasicOptionItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicOptionItemsRequestHelperFactory) {
            return;
        }
        self::$jci_BasicOptionItemsRequestHelperFactory = true;
    }

    public function initFields_BasicOptionItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicOptionItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_BasicOptionItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\BasicOptionItemsRequestHelper())->jinit_BasicOptionItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68777) {
            $jcN68777 = \JR::caught($jxN68777);
            if (($jcN68777 is \java\lang\Exception)) {
                $e = $jcN68777;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68777;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicOptionItemsRequestHelperFactory(): void {
    \admin\taghelpers\BasicOptionItemsRequestHelperFactory::jclinit();
}

