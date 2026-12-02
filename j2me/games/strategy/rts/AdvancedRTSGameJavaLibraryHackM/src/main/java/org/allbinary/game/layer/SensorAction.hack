// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SensorAction extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_SensorAction = false;

    public static function jclinit(): void {
        if (self::$jci_SensorAction) {
            return;
        }
        self::$jci_SensorAction = true;
    }

    public function initFields_SensorAction(): this {
        return $this;
    }
    public function jinit_SensorAction_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_SensorAction();
        $this->name = $name;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SensorAction(): void {
    \org\allbinary\game\layer\SensorAction::jclinit();
}

