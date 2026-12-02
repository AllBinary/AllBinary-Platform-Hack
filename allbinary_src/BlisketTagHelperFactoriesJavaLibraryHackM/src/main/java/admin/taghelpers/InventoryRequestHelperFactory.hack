// Generated Code Do Not Modify
namespace admin\taghelpers;

class InventoryRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_InventoryRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InventoryRequestHelperFactory) {
            return;
        }
        self::$jci_InventoryRequestHelperFactory = true;
    }

    public function initFields_InventoryRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InventoryRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_InventoryRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\InventoryRequestHelper())->jinit_InventoryRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69092) {
            $jcN69092 = \JR::caught($jxN69092);
            if (($jcN69092 is \java\lang\Exception)) {
                $e = $jcN69092;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69092;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryRequestHelperFactory(): void {
    \admin\taghelpers\InventoryRequestHelperFactory::jclinit();
}

