// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\order;

class OrderItemsEntityFactory extends \java\lang\Object_ {
    public static bool $jci_OrderItemsEntityFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OrderItemsEntityFactory) {
            return;
        }
        self::$jci_OrderItemsEntityFactory = true;
    }

    public function initFields_OrderItemsEntityFactory(): this {
        return $this;
    }
    public function jinit_OrderItemsEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderItemsEntityFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntity())->jinit_OrderItemsEntity_0();
        } catch (\Throwable $jxN71277) {
            $jcN71277 = \JR::caught($jxN71277);
            if (($jcN71277 is \java\lang\Exception)) {
                $e = $jcN71277;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $logUtil->put_4($commonStrings->EXCEPTION, 'OrderItemsEntityFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71277;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderItemsEntityFactory(): void {
    \org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntityFactory::jclinit();
}

