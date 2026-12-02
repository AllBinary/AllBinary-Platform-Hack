// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\theme;

class ThemesData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_ThemesData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThemesData) {
            return;
        }
        self::$jci_ThemesData = true;
        self::$instance = (new \org\allbinary\logic\visual\theme\ThemesData())->jinit_ThemesData_0();
    }

    public function initFields_ThemesData(): this {
        $this->NAME = 'THEMES_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ThemesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThemesData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThemesData(): void {
    \org\allbinary\logic\visual\theme\ThemesData::jclinit();
}

