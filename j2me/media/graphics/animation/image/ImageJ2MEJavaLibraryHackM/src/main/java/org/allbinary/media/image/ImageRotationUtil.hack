// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageRotationUtil extends \java\lang\Object_ {
    public int $anchor = 0;
    public static bool $jci_ImageRotationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageRotationUtil) {
            return;
        }
        self::$jci_ImageRotationUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageRotationUtil())->jinit_ImageRotationUtil_0();
    }

    public function initFields_ImageRotationUtil(): this {
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageRotationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageRotationUtil();
        return $this;
    }
    public function createRotatedImage_2(dynamic $originalImage, int $rotationInDegrees): dynamic {
        return $originalImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageRotationUtil(): void {
    \org\allbinary\media\image\ImageRotationUtil::jclinit();
}

