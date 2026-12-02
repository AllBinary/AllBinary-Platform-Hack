// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollisionTypeFactory extends \java\lang\Object_ {
    public dynamic $NONE = null;
    public dynamic $DAMAGE = null;
    public dynamic $PICKUP = null;
    public dynamic $COLLISION = null;
    public static bool $jci_CollisionTypeFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_CollisionTypeFactory) {
            return;
        }
        self::$jci_CollisionTypeFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\collision\CollisionTypeFactory())->jinit_CollisionTypeFactory_0();
    }

    public function initFields_CollisionTypeFactory(): this {
        $this->NONE = (new \org\allbinary\game\collision\CollisionType())->jinit_CollisionType_1('None');
        $this->DAMAGE = (new \org\allbinary\game\collision\CollisionType())->jinit_CollisionType_1('Damage');
        $this->PICKUP = (new \org\allbinary\game\collision\CollisionType())->jinit_CollisionType_1('Pickup');
        $this->COLLISION = (new \org\allbinary\game\collision\CollisionType())->jinit_CollisionType_1('Collision');
        return $this;
    }

    public function jinit_CollisionTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CollisionTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollisionTypeFactory(): void {
    \org\allbinary\game\collision\CollisionTypeFactory::jclinit();
}

