// Generated Code Do Not Modify
namespace org\allbinary\business\page;

class PageData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_PageData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PageData) {
            return;
        }
        self::$jci_PageData = true;
        self::$instance = (new \org\allbinary\business\page\PageData())->jinit_PageData_0();
    }

    public function initFields_PageData(): this {
        $this->NAME = 'PAGE_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PageData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PageData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PageData(): void {
    \org\allbinary\business\page\PageData::jclinit();
}

