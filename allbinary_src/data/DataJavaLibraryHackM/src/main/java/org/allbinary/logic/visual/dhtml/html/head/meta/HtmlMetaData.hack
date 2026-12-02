// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\head\meta;

class HtmlMetaData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $LABEL = null;
    public dynamic $VALUE = null;
    public static bool $jci_HtmlMetaData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HtmlMetaData) {
            return;
        }
        self::$jci_HtmlMetaData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaData())->jinit_HtmlMetaData_0();
    }

    public function initFields_HtmlMetaData(): this {
        $this->NAME = 'HTMLMETA_NAME';
        $this->LABEL = 'HTMLMETA_LABEL';
        $this->VALUE = 'meta';
        return $this;
    }
    public function jinit_HtmlMetaData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlMetaData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlMetaData(): void {
    \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaData::jclinit();
}

