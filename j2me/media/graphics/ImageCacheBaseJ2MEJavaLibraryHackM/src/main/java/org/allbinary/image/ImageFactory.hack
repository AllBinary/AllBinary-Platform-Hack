// Generated Code Do Not Modify
namespace org\allbinary\image;

class ImageFactory extends \java\lang\Object_ {
    public static bool $jci_ImageFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageFactory) {
            return;
        }
        self::$jci_ImageFactory = true;
        self::$instance = (new \org\allbinary\image\ImageFactory())->jinit_ImageFactory_0();
    }

    public function initFields_ImageFactory(): this {
        return $this;
    }

    public function jinit_ImageFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function createImageUrl_1(dynamic $url): dynamic {
        return \javax\microedition\lcdui\Image::createImage_1($url);
    }
    public function createImage_3(dynamic $caller, int $width, int $height): dynamic {
        return \org\allbinary\MIDPUtil::getInstance_0()->createImageWH_2($width, $height);
    }
    public function createImageFromInputStream_2(dynamic $key, dynamic $inputStream): dynamic {
        $image = \org\allbinary\MIDPUtil::getInstance_0()->createImageFromInputStream_1($inputStream);
        return $image;
    }
    public function createImageFromInputStream_1(dynamic $inputStream): dynamic {
        return \org\allbinary\MIDPUtil::getInstance_0()->createImageFromInputStream_1($inputStream);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageFactory(): void {
    \org\allbinary\image\ImageFactory::jclinit();
}

