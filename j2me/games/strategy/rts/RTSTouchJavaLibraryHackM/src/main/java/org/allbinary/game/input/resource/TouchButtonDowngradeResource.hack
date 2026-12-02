// Generated Code Do Not Modify
namespace org\allbinary\game\input\resource;

class TouchButtonDowngradeResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonDowngradeResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonDowngradeResource) {
            return;
        }
        self::$jci_TouchButtonDowngradeResource = true;
        self::$instance = (new \org\allbinary\game\input\resource\TouchButtonDowngradeResource())->jinit_TouchButtonDowngradeResource_0();
    }

    public function initFields_TouchButtonDowngradeResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonDowngradeResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_downgrade_64_by_64.png', '/touch_button_downgrade_hint_64_by_64.png');
        $this->initFields_TouchButtonDowngradeResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonDowngradeResource(): void {
    \org\allbinary\game\input\resource\TouchButtonDowngradeResource::jclinit();
}

