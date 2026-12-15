// Generated Code Do Not Modify
namespace views\admin\inventory\listings;

class InventoryViewFactory extends \java\lang\Object_ {
    public static bool $jci_InventoryViewFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InventoryViewFactory) {
            return;
        }
        self::$jci_InventoryViewFactory = true;
    }

    public function initFields_InventoryViewFactory(): this {
        return $this;
    }
    public function jinit_InventoryViewFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventoryViewFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $searchRequest): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \views\generic\inventory\InventorySearch())->jinit_InventorySearch_1($searchRequest);
        } catch (\Throwable $jxN69701) {
            $jcN69701 = \JR::caught($jxN69701);
            if (($jcN69701 is \java\lang\Exception)) {
                $e = $jcN69701;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, 'InventoryViewFactory', 'getInstance(SearchRequest)', $e);
            }
            return null;
            } else {
                throw $jxN69701;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryViewFactory(): void {
    \views\admin\inventory\listings\InventoryViewFactory::jclinit();
}

