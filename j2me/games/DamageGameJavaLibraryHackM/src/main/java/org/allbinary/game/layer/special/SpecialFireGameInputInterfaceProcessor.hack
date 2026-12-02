// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialFireGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialFireGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialFireGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialFireGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialFireGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialFireGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialFireGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->fire_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialFireGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialFireGameInputInterfaceProcessor::jclinit();
}

