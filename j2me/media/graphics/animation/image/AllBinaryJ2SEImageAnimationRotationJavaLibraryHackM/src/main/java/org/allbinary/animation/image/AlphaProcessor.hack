// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AlphaProcessor extends \org\allbinary\animation\image\ModifierBaseProcessor {
    public static bool $jci_AlphaProcessor = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_AlphaProcessor) {
            return;
        }
        self::$jci_AlphaProcessor = true;
        self::$instanceC = (new \org\allbinary\animation\image\AlphaProcessor())->jinit_AlphaProcessor_0();
    }

    public function initFields_AlphaProcessor(): this {
        return $this;
    }

    public function jinit_AlphaProcessor_0(): this {
        $this->jinit_ModifierBaseProcessor_0();
        $this->initFields_AlphaProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function updateAlpha_5(dynamic $imageModifierUtil, dynamic $originalImage, dynamic $imageToShow, int $index, int $alpha): void {
        $imageModifierUtil->setAlpha_4($originalImage, $imageToShow, $index, $alpha);
    }
}

<<__DynamicallyCallable>>
function jclinit_AlphaProcessor(): void {
    \org\allbinary\animation\image\AlphaProcessor::jclinit();
}

