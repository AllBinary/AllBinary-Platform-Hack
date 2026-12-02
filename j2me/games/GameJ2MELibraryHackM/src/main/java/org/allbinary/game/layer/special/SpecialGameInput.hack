// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialGameInput extends \java\lang\Object_ implements \org\allbinary\game\layer\special\SpecialGameInputInterface {
    public static bool $jci_SpecialGameInput = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialGameInput) {
            return;
        }
        self::$jci_SpecialGameInput = true;
    }

    public function initFields_SpecialGameInput(): this {
        return $this;
    }

    public function jinit_SpecialGameInput_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SpecialGameInput();
        return $this;
    }
    public function up_0(): void {
    }
    public function down_0(): void {
    }
    public function right_0(): void {
    }
    public function left_0(): void {
    }
    public function strafeLeft_0(): void {
    }
    public function strafeRight_0(): void {
    }
    public function fire_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special1_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special2_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special3_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special4_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special5_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialGameInput(): void {
    \org\allbinary\game\layer\special\SpecialGameInput::jclinit();
}

