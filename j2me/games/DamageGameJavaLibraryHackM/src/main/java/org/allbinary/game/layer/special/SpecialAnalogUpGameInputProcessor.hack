// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialAnalogUpGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialAnalogUpGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnalogUpGameInputProcessor) {
            return;
        }
        self::$jci_SpecialAnalogUpGameInputProcessor = true;
    }

    public function initFields_SpecialAnalogUpGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialAnalogUpGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialAnalogUpGameInputProcessor();
        return $this;
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $yAnalogValue): void {
        $this->collidableDestroyableDamageableLayer->upAnalog_1($yAnalogValue);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnalogUpGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialAnalogUpGameInputProcessor::jclinit();
}

