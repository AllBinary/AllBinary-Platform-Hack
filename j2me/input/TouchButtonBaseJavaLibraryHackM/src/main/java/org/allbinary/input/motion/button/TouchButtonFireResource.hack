// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonFireResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonFireResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonFireResource) {
            return;
        }
        self::$jci_TouchButtonFireResource = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchButtonFireResource())->jinit_TouchButtonFireResource_0();
    }

    public function initFields_TouchButtonFireResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonFireResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_fire_64_by_64.png', '/touch_button_fire_hint_64_by_64.png');
        $this->initFields_TouchButtonFireResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonFireResource(): void {
    \org\allbinary\input\motion\button\TouchButtonFireResource::jclinit();
}

