// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class LayerCollisionUtil extends \java\lang\Object_ {
    public dynamic $collisionProcessor = null;
    public static bool $jci_LayerCollisionUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerCollisionUtil) {
            return;
        }
        self::$jci_LayerCollisionUtil = true;
        self::$instance = (new \org\allbinary\game\collision\LayerCollisionUtil())->jinit_LayerCollisionUtil_0();
    }

    public function initFields_LayerCollisionUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LayerCollisionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LayerCollisionUtil();
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $gameFeatureFactory = \org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0();
        if ((\org\allbinary\graphics\opengles\OpenGLFeatureUtil::getInstance_0()->isAnyThreed_0() && (!$features->isFeature_1($gameFeatureFactory->COLLISIONS_FORCED_TWO_DIMENSIONAL)))) {
            $this->collisionProcessor = (new \org\allbinary\game\collision\CollisionThreedProcessor())->jinit_CollisionThreedProcessor_0();
        } else {
            $this->collisionProcessor = (new \org\allbinary\game\collision\Collision2DProcessor())->jinit_Collision2DProcessor_0();
        }
        return $this;
    }
    public function isCollision_2(dynamic $myLayer, dynamic $myLayer2): bool {
        return $this->collisionProcessor->isCollision_2($myLayer, $myLayer2);
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerCollisionUtil(): void {
    \org\allbinary\game\collision\LayerCollisionUtil::jclinit();
}

