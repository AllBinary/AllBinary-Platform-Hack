// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special1GameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_Special1GameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special1GameInputInterfaceProcessor) {
            return;
        }
        self::$jci_Special1GameInputInterfaceProcessor = true;
    }

    public function initFields_Special1GameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_Special1GameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special1GameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->special1_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special1GameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\Special1GameInputInterfaceProcessor::jclinit();
}

