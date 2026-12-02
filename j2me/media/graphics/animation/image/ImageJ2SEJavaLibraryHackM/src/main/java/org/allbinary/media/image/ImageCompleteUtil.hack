// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageCompleteUtil extends \java\lang\Object_ {
    public static bool $jci_ImageCompleteUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageCompleteUtil) {
            return;
        }
        self::$jci_ImageCompleteUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageCompleteUtil())->jinit_ImageCompleteUtil_0();
    }

    public function initFields_ImageCompleteUtil(): this {
        return $this;
    }

    public function jinit_ImageCompleteUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageCompleteUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function waitForImage_2(dynamic $image, dynamic $name): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCompleteUtil(): void {
    \org\allbinary\media\image\ImageCompleteUtil::jclinit();
}

