// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImage extends \javax\microedition\lcdui\Image implements \org\allbinary\image\opengles\OpenGLSurfaceChangedInterface {
    public dynamic $commonStrings = null;
    public dynamic $textureFactory = null;
    public dynamic $openGLBitmap = null;
    public dynamic $openGLESImageProperties = null;
    public dynamic $imageProcessor = null;
    public dynamic $openGLESImageTranslate = null;
    public static bool $jci_OpenGLESImage = false;
    public static dynamic $NULL_OPENGL_IMAGE = null;
    public static dynamic $texture2dList = null;
    public static int $TYPE = 4;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESImage) {
            return;
        }
        self::$jci_OpenGLESImage = true;
        self::$NULL_OPENGL_IMAGE = (new \org\allbinary\image\opengles\OpenGLESImage())->jinit_OpenGLESImage_3(\javax\microedition\lcdui\NullImage::$NULL_IMAGE, \org\allbinary\platform\graphics\PlatformBitmapBaseFactory::$NULL_PLATFORM_BITMAP_BASE_FACTORY, \org\allbinary\platform\opengles\PlatformTextureBaseFactory::$NULL_PLATFORM_TEXTURE_BASE_FACTORY);
        self::$texture2dList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }

    public function initFields_OpenGLESImage(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->openGLESImageProperties = (new \org\allbinary\image\opengles\OpenGLESImageProperties())->jinit_OpenGLESImageProperties_0();
        $this->imageProcessor = \org\allbinary\image\opengles\OpenGLESImageProcessor::getInstance_0();
        $this->openGLESImageTranslate = \org\allbinary\image\opengles\OpenGLESImageTranslate::getInstance_0();
        return $this;
    }
    public function jinit_OpenGLESImage_3(dynamic $image, dynamic $bitmapFactory, dynamic $textureFactory): this {
        $this->jinit_Image_0();
        $this->initFields_OpenGLESImage();
        $this->openGLBitmap = $bitmapFactory->createBitmap_1($image);
        $this->textureFactory = $textureFactory;
        return $this;
    }
    public function set_1(dynamic $gl): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function initTexture_1(dynamic $gl): bool {
        return false;
    }
    public function drawRegion_9(dynamic $gl, int $viewHeight, num $x_src, num $y_src, num $width, num $height, int $x, int $y, int $z): void {
    }
    public function draw_4(dynamic $gl, int $x, int $y, int $z): void {
    }
    public function getType_0(): int {
        return self::$TYPE;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImage(): void {
    \org\allbinary\image\opengles\OpenGLESImage::jclinit();
}

