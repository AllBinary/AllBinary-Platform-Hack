// Generated Code Do Not Modify
namespace org\allbinary\game\input\resource;

class TouchButtonUpgradeResource extends \org\allbinary\input\motion\button\TouchButtonResource {
    public static bool $jci_TouchButtonUpgradeResource = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonUpgradeResource) {
            return;
        }
        self::$jci_TouchButtonUpgradeResource = true;
        self::$instance = (new \org\allbinary\game\input\resource\TouchButtonUpgradeResource())->jinit_TouchButtonUpgradeResource_0();
    }

    public function initFields_TouchButtonUpgradeResource(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchButtonUpgradeResource_0(): this {
        $this->jinit_TouchButtonResource_2('/touch_button_upgrade_64_by_64.png', '/touch_button_upgrade_hint_64_by_64.png');
        $this->initFields_TouchButtonUpgradeResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonUpgradeResource(): void {
    \org\allbinary\game\input\resource\TouchButtonUpgradeResource::jclinit();
}

