// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESGL11ExtImageFactory extends \org\allbinary\image\opengles\OpenGLImageFactory {
    public static bool $jci_OpenGLESGL11ExtImageFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESGL11ExtImageFactory) {
            return;
        }
        self::$jci_OpenGLESGL11ExtImageFactory = true;
    }

    public function initFields_OpenGLESGL11ExtImageFactory(): this {
        return $this;
    }

    public function jinit_OpenGLESGL11ExtImageFactory_0(): this {
        $this->jinit_OpenGLImageFactory_0();
        $this->initFields_OpenGLESGL11ExtImageFactory();
        return $this;
    }
    public function getInstance_3(dynamic $image, dynamic $bitmapFactory, dynamic $textureFactory): dynamic {
        return (new \org\allbinary\image\opengles\OpenGLESGL11ExtImage())->jinit_OpenGLESGL11ExtImage_3($image, $bitmapFactory, $textureFactory);
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESGL11ExtImageFactory(): void {
    \org\allbinary\image\opengles\OpenGLESGL11ExtImageFactory::jclinit();
}

