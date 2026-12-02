// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonUpResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonUpResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonUpResource) {
            return;
        }
        self::$jci_TouchButtonUpResource = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchButtonUpResource())->jinit_TouchButtonUpResource_0();
    }

    public function initFields_TouchButtonUpResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonUpResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_up_arrow_64_by_64.png', '/touch_button_up_arrow_hint_64_by_64.png');
        $this->initFields_TouchButtonUpResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonUpResource(): void {
    \org\allbinary\input\motion\button\TouchButtonUpResource::jclinit();
}

