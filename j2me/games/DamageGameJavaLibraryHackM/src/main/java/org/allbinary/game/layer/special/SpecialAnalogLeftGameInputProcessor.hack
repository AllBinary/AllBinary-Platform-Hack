// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialAnalogLeftGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialAnalogLeftGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnalogLeftGameInputProcessor) {
            return;
        }
        self::$jci_SpecialAnalogLeftGameInputProcessor = true;
    }

    public function initFields_SpecialAnalogLeftGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialAnalogLeftGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialAnalogLeftGameInputProcessor();
        return $this;
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $xAnalogValue): void {
        $this->collidableDestroyableDamageableLayer->leftAnalog_1($xAnalogValue);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnalogLeftGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialAnalogLeftGameInputProcessor::jclinit();
}

