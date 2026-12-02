// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageSwtUtil extends \java\lang\Object_ {
    public static bool $jci_ImageSwtUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageSwtUtil) {
            return;
        }
        self::$jci_ImageSwtUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageSwtUtil())->jinit_ImageSwtUtil_0();
    }

    public function initFields_ImageSwtUtil(): this {
        return $this;
    }

    public function jinit_ImageSwtUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageSwtUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageSwtUtil(): void {
    \org\allbinary\media\image\ImageSwtUtil::jclinit();
}

