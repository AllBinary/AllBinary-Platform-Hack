// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialDownGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialDownGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialDownGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialDownGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialDownGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialDownGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialDownGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->down_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialDownGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialDownGameInputInterfaceProcessor::jclinit();
}

