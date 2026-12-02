// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SensorActionFactory extends \java\lang\Object_ {
    public dynamic $ATTACK = null;
    public dynamic $EVADE = null;
    public static bool $jci_SensorActionFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SensorActionFactory) {
            return;
        }
        self::$jci_SensorActionFactory = true;
        self::$instance = (new \org\allbinary\game\layer\SensorActionFactory())->jinit_SensorActionFactory_0();
    }

    public function initFields_SensorActionFactory(): this {
        $this->ATTACK = (new \org\allbinary\game\layer\SensorAction())->jinit_SensorAction_1('Attack');
        $this->EVADE = (new \org\allbinary\game\layer\SensorAction())->jinit_SensorAction_1('Evade');
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SensorActionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SensorActionFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SensorActionFactory(): void {
    \org\allbinary\game\layer\SensorActionFactory::jclinit();
}

