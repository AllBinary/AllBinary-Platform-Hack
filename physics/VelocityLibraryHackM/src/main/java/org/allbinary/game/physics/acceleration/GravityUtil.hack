// Generated Code Do Not Modify
namespace org\allbinary\game\physics\acceleration;

class GravityUtil extends \java\lang\Object_ {
    public int $GAME_GRAVITY_VELOCITY = 0;
    public int $MAX_GAME_VELOCITY = 0;
    public static bool $jci_GravityUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GravityUtil) {
            return;
        }
        self::$jci_GravityUtil = true;
        self::$instance = (new \org\allbinary\game\physics\acceleration\GravityUtil())->jinit_GravityUtil_0();
    }

    public function initFields_GravityUtil(): this {
        $this->GAME_GRAVITY_VELOCITY = 1800;
        $this->MAX_GAME_VELOCITY = 18000;
        return $this;
    }

    public function jinit_GravityUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GravityUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_2(dynamic $velocityProperties, int $customGravity): void {
        $velocityProperties->getVelocityYBasicDecimalP_0()->addint_1($customGravity);
    }
}

<<__DynamicallyCallable>>
function jclinit_GravityUtil(): void {
    \org\allbinary\game\physics\acceleration\GravityUtil::jclinit();
}

