// Generated Code Do Not Modify
namespace org\allbinary\data\tables\workflow;

class WorkFlowEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_WorkFlowEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowEntityFactory) {
            return;
        }
        self::$jci_WorkFlowEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\workflow\WorkFlowEntityFactory())->jinit_WorkFlowEntityFactory_0();
    }

    public function initFields_WorkFlowEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_WorkFlowEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WorkFlowEntityFactory();
        return $this;
    }
    public function create2_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\workflow\WorkFlowEntity())->jinit_WorkFlowEntity_0();
        } catch (\Throwable $jxN71169) {
            $jcN71169 = \JR::caught($jxN71169);
            if (($jcN71169 is \java\lang\Exception)) {
                $e = $jcN71169;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71169;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowEntityFactory(): void {
    \org\allbinary\data\tables\workflow\WorkFlowEntityFactory::jclinit();
}

