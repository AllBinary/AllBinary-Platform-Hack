// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchScreenType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_TouchScreenType = false;

    public static function jclinit(): void {
        if (self::$jci_TouchScreenType) {
            return;
        }
        self::$jci_TouchScreenType = true;
    }

    public function initFields_TouchScreenType(): this {
        return $this;
    }
    public function jinit_TouchScreenType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_TouchScreenType();
        $this->name = $name;
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function toString_0(): dynamic {
        return $this->getName_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchScreenType(): void {
    \org\allbinary\input\motion\button\TouchScreenType::jclinit();
}

