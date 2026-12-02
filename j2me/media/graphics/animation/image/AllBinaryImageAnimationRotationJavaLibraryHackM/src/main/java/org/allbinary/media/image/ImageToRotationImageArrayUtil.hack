// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageToRotationImageArrayUtil extends \java\lang\Object_ {
    public static bool $jci_ImageToRotationImageArrayUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageToRotationImageArrayUtil) {
            return;
        }
        self::$jci_ImageToRotationImageArrayUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageToRotationImageArrayUtil())->jinit_ImageToRotationImageArrayUtil_0();
    }

    public function initFields_ImageToRotationImageArrayUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageToRotationImageArrayUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageToRotationImageArrayUtil();
        return $this;
    }
    public function generate_3(dynamic $image, int $angleIncrement, int $totalAngle): dynamic {
        $imageRotationUtil = \org\allbinary\media\image\ImageRotationUtil::getInstance_0();
        $totalFrames = \JR::idiv($totalAngle, $angleIncrement);
        $imageArray = \JR::newArray($totalFrames, null);
        $imageArray->a[0] = $image;
        $index = 1;
        for (; ($index < $totalFrames); $index = \JR::i32($index + 1)) {
            $imageArray->a[$index] = $imageRotationUtil->createRotatedImage_2($image, \JR::i32($index * $angleIncrement));
        }
        return $imageArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageToRotationImageArrayUtil(): void {
    \org\allbinary\media\image\ImageToRotationImageArrayUtil::jclinit();
}

