// Generated Code Do Not Modify
namespace org\allbinary\view;

class ViewPositionFactory extends \java\lang\Object_ implements \org\allbinary\view\ViewPositionFactoryInterface {
    public static bool $jci_ViewPositionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ViewPositionFactory) {
            return;
        }
        self::$jci_ViewPositionFactory = true;
    }

    public function initFields_ViewPositionFactory(): this {
        return $this;
    }

    public function jinit_ViewPositionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ViewPositionFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return \org\allbinary\view\ViewPosition::getInstanceD_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewPositionFactory(): void {
    \org\allbinary\view\ViewPositionFactory::jclinit();
}

