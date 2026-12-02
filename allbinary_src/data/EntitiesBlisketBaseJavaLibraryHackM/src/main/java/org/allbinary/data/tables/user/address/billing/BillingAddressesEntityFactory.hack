// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\address\billing;

class BillingAddressesEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_BillingAddressesEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressesEntityFactory) {
            return;
        }
        self::$jci_BillingAddressesEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory())->jinit_BillingAddressesEntityFactory_0();
    }

    public function initFields_BillingAddressesEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BillingAddressesEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BillingAddressesEntityFactory();
        return $this;
    }
    public function getInstance_1(dynamic $userName): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity())->jinit_BillingAddressesEntity_1($userName);
        } catch (\Throwable $jxN71462) {
            $jcN71462 = \JR::caught($jxN71462);
            if (($jcN71462 is \java\lang\Exception)) {
                $e = $jcN71462;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71462;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressesEntityFactory(): void {
    \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::jclinit();
}

