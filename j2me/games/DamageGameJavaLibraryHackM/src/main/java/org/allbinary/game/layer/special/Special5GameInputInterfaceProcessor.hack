// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special5GameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_Special5GameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special5GameInputInterfaceProcessor) {
            return;
        }
        self::$jci_Special5GameInputInterfaceProcessor = true;
    }

    public function initFields_Special5GameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_Special5GameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special5GameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->special5_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special5GameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\Special5GameInputInterfaceProcessor::jclinit();
}

