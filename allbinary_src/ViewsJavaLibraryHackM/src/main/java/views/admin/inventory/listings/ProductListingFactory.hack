// Generated Code Do Not Modify
namespace views\admin\inventory\listings;

class ProductListingFactory extends \java\lang\Object_ {
    public static bool $jci_ProductListingFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ProductListingFactory) {
            return;
        }
        self::$jci_ProductListingFactory = true;
    }

    public function initFields_ProductListingFactory(): this {
        return $this;
    }
    public function jinit_ProductListingFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ProductListingFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $searchRequest): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \views\admin\inventory\listings\ProductListing())->jinit_ProductListing_1($searchRequest);
        } catch (\Throwable $jxN70454) {
            $jcN70454 = \JR::caught($jxN70454);
            if (($jcN70454 is \java\lang\Exception)) {
                $e = $jcN70454;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, 'ProductListingFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN70454;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ProductListingFactory(): void {
    \views\admin\inventory\listings\ProductListingFactory::jclinit();
}

