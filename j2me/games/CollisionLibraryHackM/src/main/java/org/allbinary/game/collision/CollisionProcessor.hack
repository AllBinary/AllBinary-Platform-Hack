// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollisionProcessor extends \java\lang\Object_ {
    public static bool $jci_CollisionProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_CollisionProcessor) {
            return;
        }
        self::$jci_CollisionProcessor = true;
    }

    public function initFields_CollisionProcessor(): this {
        return $this;
    }

    public function jinit_CollisionProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CollisionProcessor();
        return $this;
    }
    public function isCollision_2(dynamic $myLayer, dynamic $myLayer2): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollisionProcessor(): void {
    \org\allbinary\game\collision\CollisionProcessor::jclinit();
}

