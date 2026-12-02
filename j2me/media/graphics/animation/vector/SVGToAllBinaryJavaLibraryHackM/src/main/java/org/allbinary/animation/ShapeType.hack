// Generated Code Do Not Modify
namespace org\allbinary\animation;

class ShapeType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_ShapeType = false;

    public static function jclinit(): void {
        if (self::$jci_ShapeType) {
            return;
        }
        self::$jci_ShapeType = true;
    }

    public function initFields_ShapeType(): this {
        return $this;
    }
    public function jinit_ShapeType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_ShapeType();
        $this->name = $name;
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShapeType(): void {
    \org\allbinary\animation\ShapeType::jclinit();
}

