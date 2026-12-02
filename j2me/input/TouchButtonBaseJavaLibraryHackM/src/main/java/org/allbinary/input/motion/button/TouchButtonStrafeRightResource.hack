// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonStrafeRightResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonStrafeRightResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonStrafeRightResource) {
            return;
        }
        self::$jci_TouchButtonStrafeRightResource = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchButtonStrafeRightResource())->jinit_TouchButtonStrafeRightResource_0();
    }

    public function initFields_TouchButtonStrafeRightResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonStrafeRightResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_strafe_right_arrow_64_by_64.png', '/touch_button_strafe_right_arrow_hint_64_by_64.png');
        $this->initFields_TouchButtonStrafeRightResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonStrafeRightResource(): void {
    \org\allbinary\input\motion\button\TouchButtonStrafeRightResource::jclinit();
}

