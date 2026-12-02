// Generated Code Do Not Modify
namespace org\allbinary\game\layer\unit;

class UnitGameInputProcessor extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $unitLayer = null;
    public static bool $jci_UnitGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_UnitGameInputProcessor) {
            return;
        }
        self::$jci_UnitGameInputProcessor = true;
    }

    public function initFields_UnitGameInputProcessor(): this {
        return $this;
    }
    public function jinit_UnitGameInputProcessor_1(dynamic $unitLayer): this {
        $this->jinit_GameInputProcessor_0();
        $this->initFields_UnitGameInputProcessor();
        $this->unitLayer = $unitLayer;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UnitGameInputProcessor(): void {
    \org\allbinary\game\layer\unit\UnitGameInputProcessor::jclinit();
}

