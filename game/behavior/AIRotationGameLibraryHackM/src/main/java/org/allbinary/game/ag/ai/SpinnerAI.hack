// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class SpinnerAI extends \org\allbinary\game\ai\BasicAI {
    public bool $isEven = false;
    public dynamic $direction = null;
    public static bool $jci_SpinnerAI = false;

    public static function jclinit(): void {
        if (self::$jci_SpinnerAI) {
            return;
        }
        self::$jci_SpinnerAI = true;
    }

    public function initFields_SpinnerAI(): this {
        return $this;
    }
    public function jinit_SpinnerAI_3(dynamic $direction, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_SpinnerAI();
        $this->direction = $direction;
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        if ($this->isEven) {
            parent::processKeyAI_1($this->direction->a[0]);
            $this->isEven = false;
        } else {
            parent::processKeyAI_1(\javax\microedition\lcdui\Canvas::$KEY_NUM1);
            $this->isEven = true;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SpinnerAI(): void {
    \org\allbinary\game\ag\ai\SpinnerAI::jclinit();
}

