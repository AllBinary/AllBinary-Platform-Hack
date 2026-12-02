// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ChangeColorProcessor extends \org\allbinary\animation\image\ModifierBaseProcessor {
    public static bool $jci_ChangeColorProcessor = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_ChangeColorProcessor) {
            return;
        }
        self::$jci_ChangeColorProcessor = true;
        self::$instanceC = (new \org\allbinary\animation\image\ChangeColorProcessor())->jinit_ChangeColorProcessor_0();
    }

    public function initFields_ChangeColorProcessor(): this {
        return $this;
    }

    public function jinit_ChangeColorProcessor_0(): this {
        $this->jinit_ModifierBaseProcessor_0();
        $this->initFields_ChangeColorProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function updateColor_5(dynamic $imageModifierUtil, dynamic $originalImage, dynamic $imageToShow, int $index, dynamic $basicColor): void {
        $imageModifierUtil->changeColor_4($originalImage, $imageToShow, $index, $basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_ChangeColorProcessor(): void {
    \org\allbinary\animation\image\ChangeColorProcessor::jclinit();
}

