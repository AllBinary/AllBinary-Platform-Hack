// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialAnalogRightGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialAnalogRightGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnalogRightGameInputProcessor) {
            return;
        }
        self::$jci_SpecialAnalogRightGameInputProcessor = true;
    }

    public function initFields_SpecialAnalogRightGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialAnalogRightGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialAnalogRightGameInputProcessor();
        return $this;
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $xAnalogValue): void {
        $this->collidableDestroyableDamageableLayer->rightAnalog_1($xAnalogValue);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnalogRightGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialAnalogRightGameInputProcessor::jclinit();
}

