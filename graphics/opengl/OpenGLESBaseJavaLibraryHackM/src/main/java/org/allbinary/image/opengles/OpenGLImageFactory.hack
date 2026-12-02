// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLImageFactory extends \java\lang\Object_ {
    public static bool $jci_OpenGLImageFactory = false;
    public static dynamic $NULL_OPENGL_IMAGE_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLImageFactory) {
            return;
        }
        self::$jci_OpenGLImageFactory = true;
        self::$NULL_OPENGL_IMAGE_FACTORY = (new \org\allbinary\image\opengles\OpenGLImageFactory())->jinit_OpenGLImageFactory_0();
    }

    public function initFields_OpenGLImageFactory(): this {
        return $this;
    }

    public function jinit_OpenGLImageFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLImageFactory();
        return $this;
    }
    public function getInstance_3(dynamic $image, dynamic $bitmapFactory, dynamic $textureFactory): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLImageFactory(): void {
    \org\allbinary\image\opengles\OpenGLImageFactory::jclinit();
}

