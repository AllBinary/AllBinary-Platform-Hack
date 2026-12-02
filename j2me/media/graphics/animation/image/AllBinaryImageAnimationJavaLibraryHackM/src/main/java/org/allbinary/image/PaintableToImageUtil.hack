// Generated Code Do Not Modify
namespace org\allbinary\image;

class PaintableToImageUtil extends \java\lang\Object_ {
    public static bool $jci_PaintableToImageUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PaintableToImageUtil) {
            return;
        }
        self::$jci_PaintableToImageUtil = true;
        self::$instance = (new \org\allbinary\image\PaintableToImageUtil())->jinit_PaintableToImageUtil_0();
    }

    public function initFields_PaintableToImageUtil(): this {
        return $this;
    }

    public function jinit_PaintableToImageUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaintableToImageUtil();
        return $this;
    }
    public static function getImage_3(dynamic $paintableInterface, int $width, int $height): dynamic {
        $image = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->get_3(\JR::getClass(self::$instance)->getName_0(), $width, $height);
        $graphics = $image->getGraphics_0();
        $paintableInterface->paint_1($graphics);
        return $image;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaintableToImageUtil(): void {
    \org\allbinary\image\PaintableToImageUtil::jclinit();
}

