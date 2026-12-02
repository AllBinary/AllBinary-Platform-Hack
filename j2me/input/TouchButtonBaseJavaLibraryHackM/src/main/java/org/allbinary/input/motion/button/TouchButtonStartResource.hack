// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonStartResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonStartResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonStartResource) {
            return;
        }
        self::$jci_TouchButtonStartResource = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchButtonStartResource())->jinit_TouchButtonStartResource_0();
    }

    public function initFields_TouchButtonStartResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonStartResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_start_64_by_64.png', '/touch_button_start_hint_64_by_64.png');
        $this->initFields_TouchButtonStartResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonStartResource(): void {
    \org\allbinary\input\motion\button\TouchButtonStartResource::jclinit();
}

