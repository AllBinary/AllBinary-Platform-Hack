// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageModifierUtil extends \java\lang\Object_ {
    public static bool $jci_ImageModifierUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageModifierUtil) {
            return;
        }
        self::$jci_ImageModifierUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageModifierUtil())->jinit_ImageModifierUtil_0();
    }

    public function initFields_ImageModifierUtil(): this {
        return $this;
    }

    public function jinit_ImageModifierUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageModifierUtil();
        return $this;
    }
    public static function getInstanceOrCreate_0(): dynamic {
        return self::$instance;
    }
    public function setColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
    }
    public function changeColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
    }
    public function setAlpha_4(dynamic $originalImage, dynamic $image, int $imageIndex, int $alphaInt): void {
    }
    public function getImageArray_1(dynamic $originalImageArray): dynamic {
        return $originalImageArray;
    }
    public function handleImage_3(dynamic $imageArray, int $index, dynamic $image): void {
    }
    public function reset_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageModifierUtil(): void {
    \org\allbinary\media\image\ImageModifierUtil::jclinit();
}

