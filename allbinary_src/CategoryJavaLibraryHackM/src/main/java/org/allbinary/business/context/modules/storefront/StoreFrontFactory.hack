// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront;

class StoreFrontFactory extends \java\lang\Object_ {
    public static bool $jci_StoreFrontFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontFactory) {
            return;
        }
        self::$jci_StoreFrontFactory = true;
    }

    public function initFields_StoreFrontFactory(): this {
        return $this;
    }
    public function jinit_StoreFrontFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $storeName): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $storeFronts = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0();
            return $storeFronts->getStoreFrontInterface_1($storeName);
        } catch (\Throwable $jxN72619) {
            $jcN72619 = \JR::caught($jxN72619);
            if (($jcN72619 is \java\lang\Exception)) {
                $e = $jcN72619;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $logUtil->put_4($commonStrings->EXCEPTION, 'StoreFrontFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN72619;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontFactory(): void {
    \org\allbinary\business\context\modules\storefront\StoreFrontFactory::jclinit();
}

