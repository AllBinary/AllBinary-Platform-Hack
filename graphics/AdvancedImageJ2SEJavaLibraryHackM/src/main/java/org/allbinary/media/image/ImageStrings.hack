// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageStrings extends \java\lang\Object_ {
    public dynamic $PNG = null;
    public dynamic $PNG_EXTENSION = null;
    public static bool $jci_ImageStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageStrings) {
            return;
        }
        self::$jci_ImageStrings = true;
        self::$instance = (new \org\allbinary\media\image\ImageStrings())->jinit_ImageStrings_0();
    }

    public function initFields_ImageStrings(): this {
        $this->PNG = 'PNG';
        $this->PNG_EXTENSION = '.png';
        return $this;
    }

    public function jinit_ImageStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageStrings(): void {
    \org\allbinary\media\image\ImageStrings::jclinit();
}

