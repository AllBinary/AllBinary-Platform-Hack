// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonTurnLeftResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonTurnLeftResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonTurnLeftResource) {
            return;
        }
        self::$jci_TouchButtonTurnLeftResource = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchButtonTurnLeftResource())->jinit_TouchButtonTurnLeftResource_0();
    }

    public function initFields_TouchButtonTurnLeftResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonTurnLeftResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_turn_left_arrow_64_by_64.png', '/touch_button_turn_left_arrow_hint_64_by_64.png');
        $this->initFields_TouchButtonTurnLeftResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonTurnLeftResource(): void {
    \org\allbinary\input\motion\button\TouchButtonTurnLeftResource::jclinit();
}

