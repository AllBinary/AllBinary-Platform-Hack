// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ScaleBaseProcessor extends \java\lang\Object_ {
    public static bool $jci_ScaleBaseProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ScaleBaseProcessor) {
            return;
        }
        self::$jci_ScaleBaseProcessor = true;
        self::$instance = (new \org\allbinary\animation\image\ScaleBaseProcessor())->jinit_ScaleBaseProcessor_0();
    }

    public function initFields_ScaleBaseProcessor(): this {
        return $this;
    }

    public function jinit_ScaleBaseProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScaleBaseProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function update_8(dynamic $originalImage, dynamic $originalImageArray, dynamic $imageToShowArray, int $index, num $scaleX, num $scaleY, num $maxScaleX, num $maxScaleY): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ScaleBaseProcessor(): void {
    \org\allbinary\animation\image\ScaleBaseProcessor::jclinit();
}

