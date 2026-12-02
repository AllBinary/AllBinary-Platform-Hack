// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components;

class Component extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_Component = false;

    public static function jclinit(): void {
        if (self::$jci_Component) {
            return;
        }
        self::$jci_Component = true;
    }

    public function initFields_Component(): this {
        return $this;
    }
    public function jinit_Component_1(dynamic $componentName): this {
        $this->jinit_Object_0();
        $this->initFields_Component();
        $this->name = $componentName;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_Component(): void {
    \org\allbinary\logic\system\hardware\components\Component::jclinit();
}

