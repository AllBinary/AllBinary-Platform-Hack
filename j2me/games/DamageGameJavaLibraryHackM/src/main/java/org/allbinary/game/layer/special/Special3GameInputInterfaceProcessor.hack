// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special3GameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_Special3GameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special3GameInputInterfaceProcessor) {
            return;
        }
        self::$jci_Special3GameInputInterfaceProcessor = true;
    }

    public function initFields_Special3GameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_Special3GameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special3GameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->special3_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special3GameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\Special3GameInputInterfaceProcessor::jclinit();
}

