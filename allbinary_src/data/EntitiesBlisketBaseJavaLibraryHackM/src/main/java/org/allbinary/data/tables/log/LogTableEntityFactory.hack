// Generated Code Do Not Modify
namespace org\allbinary\data\tables\log;

class LogTableEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_LogTableEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogTableEntityFactory) {
            return;
        }
        self::$jci_LogTableEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\log\LogTableEntityFactory())->jinit_LogTableEntityFactory_0();
    }

    public function initFields_LogTableEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogTableEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogTableEntityFactory();
        return $this;
    }
    public function getLogTableEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\log\LogTableEntity())->jinit_LogTableEntity_0();
        } catch (\Throwable $jxN71101) {
            $jcN71101 = \JR::caught($jxN71101);
            if (($jcN71101 is \java\lang\Exception)) {
                $e = $jcN71101;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71101;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LogTableEntityFactory(): void {
    \org\allbinary\data\tables\log\LogTableEntityFactory::jclinit();
}

