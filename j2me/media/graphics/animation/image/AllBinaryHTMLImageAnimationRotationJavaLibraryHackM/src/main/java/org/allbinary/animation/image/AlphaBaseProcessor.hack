// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AlphaBaseProcessor extends \java\lang\Object_ {
    public static bool $jci_AlphaBaseProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AlphaBaseProcessor) {
            return;
        }
        self::$jci_AlphaBaseProcessor = true;
        self::$instance = (new \org\allbinary\animation\image\AlphaBaseProcessor())->jinit_AlphaBaseProcessor_0();
    }

    public function initFields_AlphaBaseProcessor(): this {
        return $this;
    }

    public function jinit_AlphaBaseProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AlphaBaseProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setAlpha_4(dynamic $imageModifierUtil, dynamic $originalImage, dynamic $imageToShow, int $alpha): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AlphaBaseProcessor(): void {
    \org\allbinary\animation\image\AlphaBaseProcessor::jclinit();
}

