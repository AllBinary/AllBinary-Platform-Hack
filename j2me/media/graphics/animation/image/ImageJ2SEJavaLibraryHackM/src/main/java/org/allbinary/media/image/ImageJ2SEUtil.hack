// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageJ2SEUtil extends \java\lang\Object_ {
    public dynamic $TRANSPARENT_COLOR = null;
    public static bool $jci_ImageJ2SEUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageJ2SEUtil) {
            return;
        }
        self::$jci_ImageJ2SEUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageJ2SEUtil())->jinit_ImageJ2SEUtil_0();
    }

    public function initFields_ImageJ2SEUtil(): this {
        $this->TRANSPARENT_COLOR = (new \java\awt\Color())->jinit_Color_4(0, 0, 0, 0);
        return $this;
    }

    public function jinit_ImageJ2SEUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageJ2SEUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageJ2SEUtil(): void {
    \org\allbinary\media\image\ImageJ2SEUtil::jclinit();
}

