// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESGL10ImageFactory extends \org\allbinary\image\opengles\OpenGLImageFactory {
    public static bool $jci_OpenGLESGL10ImageFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESGL10ImageFactory) {
            return;
        }
        self::$jci_OpenGLESGL10ImageFactory = true;
    }

    public function initFields_OpenGLESGL10ImageFactory(): this {
        return $this;
    }

    public function jinit_OpenGLESGL10ImageFactory_0(): this {
        $this->jinit_OpenGLImageFactory_0();
        $this->initFields_OpenGLESGL10ImageFactory();
        return $this;
    }
    public function getInstance_3(dynamic $image, dynamic $bitmapFactory, dynamic $textureFactory): dynamic {
        return (new \org\allbinary\image\opengles\OpenGLESGL10Image())->jinit_OpenGLESGL10Image_3($image, $bitmapFactory, $textureFactory);
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESGL10ImageFactory(): void {
    \org\allbinary\image\opengles\OpenGLESGL10ImageFactory::jclinit();
}

