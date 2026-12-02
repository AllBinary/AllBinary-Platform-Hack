// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class SetColorProcessor extends \org\allbinary\animation\image\ModifierBaseProcessor {
    public static bool $jci_SetColorProcessor = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_SetColorProcessor) {
            return;
        }
        self::$jci_SetColorProcessor = true;
        self::$instanceC = (new \org\allbinary\animation\image\SetColorProcessor())->jinit_SetColorProcessor_0();
    }

    public function initFields_SetColorProcessor(): this {
        return $this;
    }

    public function jinit_SetColorProcessor_0(): this {
        $this->jinit_ModifierBaseProcessor_0();
        $this->initFields_SetColorProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function updateColor_5(dynamic $imageModifierUtil, dynamic $originalImage, dynamic $imageToShow, int $index, dynamic $basicColor): void {
        $imageModifierUtil->setColor_4($originalImage, $imageToShow, $index, $basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_SetColorProcessor(): void {
    \org\allbinary\animation\image\SetColorProcessor::jclinit();
}

