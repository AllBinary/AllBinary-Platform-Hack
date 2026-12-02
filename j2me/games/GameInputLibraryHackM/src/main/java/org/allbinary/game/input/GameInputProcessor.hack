// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInputProcessor extends \java\lang\Object_ {
    public static bool $jci_GameInputProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameInputProcessor) {
            return;
        }
        self::$jci_GameInputProcessor = true;
        self::$instance = (new \org\allbinary\game\input\GameInputProcessor())->jinit_GameInputProcessor_0();
    }

    public function initFields_GameInputProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GameInputProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
    }
    public function processReleasedEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $analogValue): void {
    }
    public function process_2(dynamic $allbinaryLayerManager, dynamic $keyAsInteger): void {
    }
    public function processReleased_2(dynamic $allbinaryLayerManager, dynamic $keyAsInteger): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputProcessor(): void {
    \org\allbinary\game\input\GameInputProcessor::jclinit();
}

