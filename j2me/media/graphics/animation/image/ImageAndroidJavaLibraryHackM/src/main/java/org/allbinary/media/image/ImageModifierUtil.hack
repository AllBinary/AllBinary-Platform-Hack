// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageModifierUtil extends \java\lang\Object_ {
    public dynamic $paint = null;
    public static bool $jci_ImageModifierUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ImageModifierUtil) {
            return;
        }
        self::$jci_ImageModifierUtil = true;
    }

    public function initFields_ImageModifierUtil(): this {
        $this->paint = (new \android\graphics\Paint())->jinit_Paint_1(\android\graphics\Paint::$ANTI_ALIAS_FLAG);
        return $this;
    }

    public function jinit_ImageModifierUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageModifierUtil();
        return $this;
    }
    public static function getInstanceOrCreate_0(): dynamic {
        return (new \org\allbinary\media\image\ImageModifierUtil())->jinit_ImageModifierUtil_0();
    }
    public function setColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
        $this->paint->setColorFilter_1((new \android\graphics\PorterDuffColorFilter())->jinit_PorterDuffColorFilter_2($basicColor->intValue_0(), \android\graphics\PorterDuff::$Mode->SRC_IN));
    }
    public function changeColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
        $this->paint->setColorFilter_1((new \android\graphics\PorterDuffColorFilter())->jinit_PorterDuffColorFilter_2($basicColor->intValue_0(), \android\graphics\PorterDuff::$Mode->SRC_IN));
    }
    public function setAlpha_4(dynamic $originalImage, dynamic $image, int $imageIndex, int $alphaInt): void {
        if (($alphaInt != $this->paint->getAlpha_0())) {
            $this->paint->setAlpha_1($alphaInt);
        }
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

