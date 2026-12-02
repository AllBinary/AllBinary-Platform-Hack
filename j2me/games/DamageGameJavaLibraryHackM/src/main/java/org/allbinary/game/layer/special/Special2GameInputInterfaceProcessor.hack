// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special2GameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_Special2GameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special2GameInputInterfaceProcessor) {
            return;
        }
        self::$jci_Special2GameInputInterfaceProcessor = true;
    }

    public function initFields_Special2GameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_Special2GameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special2GameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->special2_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special2GameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\Special2GameInputInterfaceProcessor::jclinit();
}

