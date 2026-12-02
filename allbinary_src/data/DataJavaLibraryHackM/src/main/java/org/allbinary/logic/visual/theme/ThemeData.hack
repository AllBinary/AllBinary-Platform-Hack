// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\theme;

class ThemeData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $PATH = null;
    public dynamic $PREVIEW_IMAGE_NAME = null;
    public dynamic $PREVIEW_IMAGE_PATH = null;
    public static bool $jci_ThemeData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThemeData) {
            return;
        }
        self::$jci_ThemeData = true;
        self::$instance = (new \org\allbinary\logic\visual\theme\ThemeData())->jinit_ThemeData_0();
    }

    public function initFields_ThemeData(): this {
        $this->NAME = 'THEME_NAME';
        $this->PATH = 'THEME_PATH';
        $this->PREVIEW_IMAGE_NAME = 'THEME_PREVIEW_IMAGE_NAME';
        $this->PREVIEW_IMAGE_PATH = 'THEME_PREVIEW_IMAGE_PATH';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ThemeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThemeData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThemeData(): void {
    \org\allbinary\logic\visual\theme\ThemeData::jclinit();
}

