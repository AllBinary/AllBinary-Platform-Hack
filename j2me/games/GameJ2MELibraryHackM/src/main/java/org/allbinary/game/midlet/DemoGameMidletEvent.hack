// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class DemoGameMidletEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $demoGameMidletState = null;
    public static bool $jci_DemoGameMidletEvent = false;

    public static function jclinit(): void {
        if (self::$jci_DemoGameMidletEvent) {
            return;
        }
        self::$jci_DemoGameMidletEvent = true;
    }

    public function initFields_DemoGameMidletEvent(): this {
        return $this;
    }
    public function jinit_DemoGameMidletEvent_2(dynamic $anyType, dynamic $demoGameMidletState): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_DemoGameMidletEvent();
        $this->demoGameMidletState = $demoGameMidletState;
        return $this;
    }
    public function init_1(dynamic $anyType): void {
        $this->setSource_1($anyType);
    }
    public function setDemoGameMidletState_1(dynamic $demoGameMidletState): void {
        $this->demoGameMidletState = $demoGameMidletState;
    }
    public function getDemoGameMidletState_0(): dynamic {
        return $this->demoGameMidletState;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameMidletEvent(): void {
    \org\allbinary\game\midlet\DemoGameMidletEvent::jclinit();
}

