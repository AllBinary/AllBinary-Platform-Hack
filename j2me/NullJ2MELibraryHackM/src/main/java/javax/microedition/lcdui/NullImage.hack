// Generated Code Do Not Modify
namespace javax\microedition\lcdui;

class NullImage extends \java\lang\Object_ {
    public static bool $jci_NullImage = false;
    public static dynamic $NULL_IMAGE_ARRAY = null;
    public static dynamic $NULL_IMAGE = null;

    public static function jclinit(): void {
        if (self::$jci_NullImage) {
            return;
        }
        self::$jci_NullImage = true;
        self::$NULL_IMAGE_ARRAY = \JR::newArray(0, null);
        self::$NULL_IMAGE = (new \javax\microedition\lcdui\Image())->jinit_Image_0();
    }

    public function initFields_NullImage(): this {
        return $this;
    }

    public function jinit_NullImage_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullImage();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullImage(): void {
    \javax\microedition\lcdui\NullImage::jclinit();
}

