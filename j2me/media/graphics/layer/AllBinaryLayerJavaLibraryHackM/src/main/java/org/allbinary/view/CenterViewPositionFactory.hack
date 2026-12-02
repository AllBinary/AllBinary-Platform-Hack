// Generated Code Do Not Modify
namespace org\allbinary\view;

class CenterViewPositionFactory extends \org\allbinary\view\CenterStaticViewPositionFactory {
    public static bool $jci_CenterViewPositionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CenterViewPositionFactory) {
            return;
        }
        self::$jci_CenterViewPositionFactory = true;
    }

    public function initFields_CenterViewPositionFactory(): this {
        return $this;
    }

    public function jinit_CenterViewPositionFactory_0(): this {
        $this->jinit_CenterStaticViewPositionFactory_0();
        $this->initFields_CenterViewPositionFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CenterViewPositionFactory(): void {
    \org\allbinary\view\CenterViewPositionFactory::jclinit();
}

