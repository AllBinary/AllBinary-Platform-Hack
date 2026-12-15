// Generated Code Do Not Modify
namespace admin\taghelpers;

class InventoryHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_InventoryHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InventoryHelperFactory) {
            return;
        }
        self::$jci_InventoryHelperFactory = true;
    }

    public function initFields_InventoryHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InventoryHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_InventoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\InventoryHelper())->jinit_InventoryHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69422) {
            $jcN69422 = \JR::caught($jxN69422);
            if (($jcN69422 is \java\lang\Exception)) {
                $e = $jcN69422;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69422;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryHelperFactory(): void {
    \admin\taghelpers\InventoryHelperFactory::jclinit();
}

