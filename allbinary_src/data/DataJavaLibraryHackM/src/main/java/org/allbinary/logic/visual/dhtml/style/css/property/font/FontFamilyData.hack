// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css\property\font;

class FontFamilyData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $VALUE = null;
    public static bool $jci_FontFamilyData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FontFamilyData) {
            return;
        }
        self::$jci_FontFamilyData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\css\property\font\FontFamilyData())->jinit_FontFamilyData_0();
    }

    public function initFields_FontFamilyData(): this {
        $this->NAME = 'FONT_FAMILY_NAME';
        $this->VALUE = 'font-family';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FontFamilyData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FontFamilyData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_FontFamilyData(): void {
    \org\allbinary\logic\visual\dhtml\style\css\property\font\FontFamilyData::jclinit();
}

