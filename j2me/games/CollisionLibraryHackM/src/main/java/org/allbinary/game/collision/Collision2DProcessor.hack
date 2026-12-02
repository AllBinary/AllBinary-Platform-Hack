// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class Collision2DProcessor extends \org\allbinary\game\collision\CollisionProcessor {
    public static bool $jci_Collision2DProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Collision2DProcessor) {
            return;
        }
        self::$jci_Collision2DProcessor = true;
    }

    public function initFields_Collision2DProcessor(): this {
        return $this;
    }

    public function jinit_Collision2DProcessor_0(): this {
        $this->jinit_CollisionProcessor_0();
        $this->initFields_Collision2DProcessor();
        return $this;
    }
    public function isCollision_2(dynamic $myLayer, dynamic $myLayer2): bool {
        if ((((($myLayer2->getXP_0() >= $myLayer->getX2_0()) || ($myLayer2->getYP_0() >= $myLayer->getY2_0())) || ($myLayer2->getX2_0() <= $myLayer->getXP_0())) || ($myLayer2->getY2_0() <= $myLayer->getYP_0()))) {
            return false;
        } else {
            return true;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_Collision2DProcessor(): void {
    \org\allbinary\game\collision\Collision2DProcessor::jclinit();
}

