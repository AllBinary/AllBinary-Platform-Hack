// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ModifierBaseProcessor extends \java\lang\Object_ {
    public static bool $jci_ModifierBaseProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ModifierBaseProcessor) {
            return;
        }
        self::$jci_ModifierBaseProcessor = true;
        self::$instance = (new \org\allbinary\animation\image\ModifierBaseProcessor())->jinit_ModifierBaseProcessor_0();
    }

    public function initFields_ModifierBaseProcessor(): this {
        return $this;
    }

    public function jinit_ModifierBaseProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ModifierBaseProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function updateColor_5(dynamic $imageModifierUtil, dynamic $originalImage, dynamic $imageToShow, int $index, dynamic $basicColor): void {
    }
    public function updateAlpha_5(dynamic $imageModifierUtil, dynamic $originalImage, dynamic $imageToShow, int $index, int $alpha): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ModifierBaseProcessor(): void {
    \org\allbinary\animation\image\ModifierBaseProcessor::jclinit();
}

