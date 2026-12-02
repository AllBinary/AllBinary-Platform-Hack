// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\widgets\title;

class TitleData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $TEXT = null;
    public dynamic $VIEWNAMEKEY = null;
    public int $MAXLEN = 0;
    public static bool $jci_TitleData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TitleData) {
            return;
        }
        self::$jci_TitleData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData())->jinit_TitleData_0();
    }

    public function initFields_TitleData(): this {
        $this->NAME = 'TITLE_NAME';
        $this->TEXT = 'TITLE_TEXT';
        $this->VIEWNAMEKEY = 'Title';
        $this->MAXLEN = 255;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TitleData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TitleData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleData(): void {
    \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::jclinit();
}

