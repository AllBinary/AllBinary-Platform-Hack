// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\address\shipping;

class ShippingAddressesEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ShippingAddressesEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressesEntityFactory) {
            return;
        }
        self::$jci_ShippingAddressesEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory())->jinit_ShippingAddressesEntityFactory_0();
    }

    public function initFields_ShippingAddressesEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ShippingAddressesEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShippingAddressesEntityFactory();
        return $this;
    }
    public function getInstance_1(dynamic $userName): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($userName);
        } catch (\Throwable $jxN71462) {
            $jcN71462 = \JR::caught($jxN71462);
            if (($jcN71462 is \java\lang\Exception)) {
                $e = $jcN71462;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getShippingAddressesEntityInstance()', $e);
            }
            return null;
            } else {
                throw $jxN71462;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressesEntityFactory(): void {
    \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::jclinit();
}

