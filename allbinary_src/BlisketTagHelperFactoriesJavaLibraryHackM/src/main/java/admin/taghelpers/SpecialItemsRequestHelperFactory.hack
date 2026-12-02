// Generated Code Do Not Modify
namespace admin\taghelpers;

class SpecialItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_SpecialItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialItemsRequestHelperFactory) {
            return;
        }
        self::$jci_SpecialItemsRequestHelperFactory = true;
    }

    public function initFields_SpecialItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_SpecialItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_SpecialItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\SpecialItemsRequestHelper())->jinit_SpecialItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68750) {
            $jcN68750 = \JR::caught($jxN68750);
            if (($jcN68750 is \java\lang\Exception)) {
                $e = $jcN68750;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68750;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemsRequestHelperFactory(): void {
    \admin\taghelpers\SpecialItemsRequestHelperFactory::jclinit();
}

