// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item\options;

class BasicOptionItemsEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_BasicOptionItemsEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicOptionItemsEntityFactory) {
            return;
        }
        self::$jci_BasicOptionItemsEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\commerce\inventory\item\options\BasicOptionItemsEntityFactory())->jinit_BasicOptionItemsEntityFactory_0();
    }

    public function initFields_BasicOptionItemsEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicOptionItemsEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicOptionItemsEntityFactory();
        return $this;
    }
    public function getBasicOptionItemsEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\commerce\inventory\item\options\BasicOptionItemsEntity())->jinit_BasicOptionItemsEntity_0();
        } catch (\Throwable $jxN71307) {
            $jcN71307 = \JR::caught($jxN71307);
            if (($jcN71307 is \java\lang\Exception)) {
                $e = $jcN71307;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71307;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicOptionItemsEntityFactory(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\options\BasicOptionItemsEntityFactory::jclinit();
}

