// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item;

class InventoryEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_InventoryEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InventoryEntityFactory) {
            return;
        }
        self::$jci_InventoryEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory())->jinit_InventoryEntityFactory_0();
    }

    public function initFields_InventoryEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_InventoryEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventoryEntityFactory();
        return $this;
    }
    public function getInventoryEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntity())->jinit_InventoryEntity_0();
        } catch (\Throwable $jxN71732) {
            $jcN71732 = \JR::caught($jxN71732);
            if (($jcN71732 is \java\lang\Exception)) {
                $e = $jcN71732;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getInventoryEntityInstance()', $e);
            }
            return null;
            } else {
                throw $jxN71732;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryEntityFactory(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::jclinit();
}

