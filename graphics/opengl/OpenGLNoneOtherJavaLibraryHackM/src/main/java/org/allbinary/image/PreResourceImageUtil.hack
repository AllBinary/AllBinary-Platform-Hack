// Generated Code Do Not Modify
namespace org\allbinary\image;

class PreResourceImageUtil extends \java\lang\Object_ {
    public static bool $jci_PreResourceImageUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PreResourceImageUtil) {
            return;
        }
        self::$jci_PreResourceImageUtil = true;
        self::$instance = (new \org\allbinary\image\PreResourceImageUtil())->jinit_PreResourceImageUtil_0();
    }

    public function initFields_PreResourceImageUtil(): this {
        return $this;
    }

    public function jinit_PreResourceImageUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PreResourceImageUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function encapsulate_1(dynamic $image): dynamic {
        return $image;
    }
    public function updateGL_2(dynamic $gl, dynamic $image): void {
    }
    public function update_2(dynamic $graphics, dynamic $image): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_PreResourceImageUtil(): void {
    \org\allbinary\image\PreResourceImageUtil::jclinit();
}

