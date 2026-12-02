// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollisionType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_CollisionType = false;

    public static function jclinit(): void {
        if (self::$jci_CollisionType) {
            return;
        }
        self::$jci_CollisionType = true;
    }

    public function initFields_CollisionType(): this {
        return $this;
    }
    public function jinit_CollisionType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_CollisionType();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollisionType(): void {
    \org\allbinary\game\collision\CollisionType::jclinit();
}

