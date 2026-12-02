// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialUpGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialUpGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialUpGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialUpGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialUpGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialUpGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialUpGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->up_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialUpGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialUpGameInputInterfaceProcessor::jclinit();
}

