// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicGroupItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_BasicGroupItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGroupItemsRequestHelperFactory) {
            return;
        }
        self::$jci_BasicGroupItemsRequestHelperFactory = true;
    }

    public function initFields_BasicGroupItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicGroupItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_BasicGroupItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\BasicGroupItemsRequestHelper())->jinit_BasicGroupItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68775) {
            $jcN68775 = \JR::caught($jxN68775);
            if (($jcN68775 is \java\lang\Exception)) {
                $e = $jcN68775;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68775;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGroupItemsRequestHelperFactory(): void {
    \admin\taghelpers\BasicGroupItemsRequestHelperFactory::jclinit();
}

