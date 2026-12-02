// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImage extends \javax\microedition\lcdui\Image implements \org\allbinary\image\opengles\OpenGLSurfaceChangedInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $textureFactory = null;
    public dynamic $openGLBitmap = null;
    public dynamic $imageProcessor = null;
    public dynamic $openGLESImageTranslate = null;
    public dynamic $openGLESImageProperties = null;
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
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->imageProcessor = \org\allbinary\image\opengles\OpenGLESImageProcessor::getInstance_0();
        $this->openGLESImageTranslate = \org\allbinary\image\opengles\OpenGLESImageTranslate::getInstance_0();
        $this->openGLESImageProperties = (new \org\allbinary\image\opengles\OpenGLESImageProperties())->jinit_OpenGLESImageProperties_0();
        return $this;
    }
    public function jinit_OpenGLESImage_3(dynamic $image, dynamic $bitmapFactory, dynamic $textureFactory): this {
        $this->jinit_Image_2($image->getName_0(), \javax\microedition\lcdui\PostLoadImageProcessor::$NULL_POST_LOAD_IMAGE_PROCESSOR);
        $this->initFields_OpenGLESImage();
        $this->openGLBitmap = $bitmapFactory->createBitmap_1($image);
        $this->textureFactory = $textureFactory;
        \org\allbinary\image\opengles\OpenGLImageCacheFactory::getInstance_0()->init_1($this);
        $this->platformImage = \javax\microedition\lcdui\OpenGLESPostLoadPlatformImage::getInstance_0();
        return $this;
    }
    public function getHeight_0(): int {
        return \JR::d2i((($this->openGLBitmap->getHeight_0() * $this->openGLESImageProperties->scaleY2)));
    }
    public function getWidth_0(): int {
        return \JR::d2i((($this->openGLBitmap->getWidth_0() * $this->openGLESImageProperties->scaleX2)));
    }
    public function set_1(dynamic $gl): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function initTexture_1(dynamic $gl): bool {
        if ((!\JV::contains_1(self::$texture2dList, $this))) {
            self::$texture2dList->add_1($this);
            $textures = \JR::newArray(1, 0);
            $gl->glEnable_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D);
            if (($this->openGLESImageProperties->textureID != -1)) {
                $textures->a[0] = $this->openGLESImageProperties->textureID;
                $gl->glDeleteTextures_3(1, $textures, 0);
            }
            $gl->glGenTextures_3(1, $textures, 0);
            $this->openGLESImageProperties->textureID = $textures->a[0];
            $gl->glBindTexture_2(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, $this->openGLESImageProperties->textureID);
            $gl->glTexParameterf_3(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_MIN_FILTER, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_NEAREST);
            $gl->glTexParameterf_3(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_WRAP_S, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_CLAMP_TO_EDGE);
            $gl->glTexParameterf_3(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_WRAP_T, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_CLAMP_TO_EDGE);
            return true;
        }
        return false;
    }
    public function drawRegion_9(dynamic $gl, int $viewHeight, num $x_src, num $y_src, num $width, num $height, int $x, int $y, int $z): void {
    }
    public function draw_4(dynamic $gl, int $x, int $y, int $z): void {
    }
    public function getType_0(): int {
        return self::$TYPE;
    }
    public function toString_0(): dynamic {
        $graphicsStrings = \org\allbinary\graphics\GraphicsStrings::getInstance_0();
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->getName_0())->append_1(parent::toString_0())->append_1($graphicsStrings->OPACITY)->appendfloat_1($this->openGLESImageProperties->alphaf)->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImage(): void {
    \org\allbinary\image\opengles\OpenGLESImage::jclinit();
}

