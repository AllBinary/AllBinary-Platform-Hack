// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\event;

class GameFeatureEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $whatChanged = null;
    public static bool $jci_GameFeatureEvent = false;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureEvent) {
            return;
        }
        self::$jci_GameFeatureEvent = true;
    }

    public function initFields_GameFeatureEvent(): this {
        return $this;
    }
    public function jinit_GameFeatureEvent_2(dynamic $anyType, dynamic $whatChanged): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_GameFeatureEvent();
        $this->whatChanged = $whatChanged;
        return $this;
    }
    public function getWhatChanged_0(): dynamic {
        return $this->whatChanged;
    }
    public function getGameOption_0(): dynamic {
        return $this->getSource_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureEvent(): void {
    \org\allbinary\game\configuration\event\GameFeatureEvent::jclinit();
}

