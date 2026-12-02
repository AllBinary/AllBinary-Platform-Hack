// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class BasePatrolAI extends \org\allbinary\game\ai\BasicAI {
    public dynamic $maxDistance = null;
    public int $currentDistance = 0;
    public int $xTotalDistance = 0;
    public int $lastKeyDirection = 0;
    public int $keyDirection = 0;
    public static bool $jci_BasePatrolAI = false;
    public static dynamic $MAX_DISTANCE = null;
    public static dynamic $DIRECTION_ARRAY = null;
    public static dynamic $FIRING_DISTANCE = null;
    public static dynamic $SPEED = null;

    public static function jclinit(): void {
        if (self::$jci_BasePatrolAI) {
            return;
        }
        self::$jci_BasePatrolAI = true;
        self::$MAX_DISTANCE = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(2);
        self::$DIRECTION_ARRAY = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(3);
        self::$FIRING_DISTANCE = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(4);
        self::$SPEED = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(5);
    }

    public function initFields_BasePatrolAI(): this {
        $this->lastKeyDirection = \javax\microedition\lcdui\Canvas::$RIGHT;
        $this->keyDirection = \javax\microedition\lcdui\Canvas::$RIGHT;
        return $this;
    }
    public function jinit_BasePatrolAI_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_BasePatrolAI();
        $this->maxDistance = $hashtable->get_1(self::$MAX_DISTANCE);
        $this->currentDistance = \JN::intValue_0($this->maxDistance);
        return $this;
    }
    public function update_0(): void {
        $this->updateTotalDistance_0();
        $this->changeDirectionIfReachedPacingAreaMax_0();
    }
    public function updateTotalDistance_0(): void {
        $velocityInterfaceCompositeInterface = $this->getOwnerLayerInterface_0();
        $velocityProperties = $velocityInterfaceCompositeInterface->getVelocityProperties_0();
        $this->xTotalDistance = \JR::i32($this->xTotalDistance + $velocityProperties->getVelocityXBasicDecimalP_0()->getScaled_0());
    }
    public function changeDirectionIfReachedPacingAreaMax_0(): void {
        $mathUtil = \org\allbinary\logic\math\MathUtil::getInstance_0();
        $totalDistance = $mathUtil->abs_1($this->xTotalDistance);
        if (($totalDistance > $this->currentDistance)) {
            $this->nextDirection_0();
        }
    }
    public function nextDirection_0(): void {
        if (($this->lastKeyDirection == \javax\microedition\lcdui\Canvas::$LEFT)) {
            $this->keyDirection = \javax\microedition\lcdui\Canvas::$RIGHT;
            $this->lastKeyDirection = $this->keyDirection;
            $this->xTotalDistance = 0;
        } else if (($this->lastKeyDirection == \javax\microedition\lcdui\Canvas::$RIGHT)) {
            $this->keyDirection = \javax\microedition\lcdui\Canvas::$LEFT;
            $this->lastKeyDirection = $this->keyDirection;
            $this->xTotalDistance = 0;
        }
    }
    public function disable_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BasePatrolAI(): void {
    \org\allbinary\game\ag\ai\scroller\BasePatrolAI::jclinit();
}

