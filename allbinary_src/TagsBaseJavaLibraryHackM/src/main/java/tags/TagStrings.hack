// Generated Code Do Not Modify
namespace tags;

class TagStrings extends \java\lang\Object_ {
    public dynamic $DO_START_TAG = null;
    public static bool $jci_TagStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TagStrings) {
            return;
        }
        self::$jci_TagStrings = true;
        self::$instance = (new \tags\TagStrings())->jinit_TagStrings_0();
    }

    public function initFields_TagStrings(): this {
        $this->DO_START_TAG = 'doStartTag';
        return $this;
    }

    public function jinit_TagStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TagStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_TagStrings(): void {
    \tags\TagStrings::jclinit();
}

