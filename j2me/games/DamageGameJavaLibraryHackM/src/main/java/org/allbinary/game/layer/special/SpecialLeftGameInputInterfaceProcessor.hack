// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialLeftGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialLeftGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialLeftGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialLeftGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialLeftGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialLeftGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialLeftGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->left_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialLeftGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialLeftGameInputInterfaceProcessor::jclinit();
}

