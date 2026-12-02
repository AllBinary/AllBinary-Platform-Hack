// Generated Code Do Not Modify
namespace admin\taghelpers;

class CustomItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_CustomItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CustomItemsRequestHelperFactory) {
            return;
        }
        self::$jci_CustomItemsRequestHelperFactory = true;
    }

    public function initFields_CustomItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CustomItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_CustomItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\CustomItemsRequestHelper())->jinit_CustomItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68735) {
            $jcN68735 = \JR::caught($jxN68735);
            if (($jcN68735 is \java\lang\Exception)) {
                $e = $jcN68735;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68735;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomItemsRequestHelperFactory(): void {
    \admin\taghelpers\CustomItemsRequestHelperFactory::jclinit();
}

