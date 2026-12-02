// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class Orientation extends \java\lang\Object_ {
    public dynamic $yaw = null;
    public dynamic $pitch = null;
    public dynamic $roll = null;
    public static bool $jci_Orientation = false;
    public static dynamic $NONE = null;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_Orientation) {
            return;
        }
        self::$jci_Orientation = true;
        self::$NONE = (new \org\allbinary\logic\math\Orientation())->jinit_Orientation_3(0, 0, 0);
        self::$SINGLETON = (new \org\allbinary\logic\math\Orientation())->jinit_Orientation_3(0, 0, 0);
    }

    public function initFields_Orientation(): this {
        $this->yaw = (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1(0);
        $this->pitch = (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1(0);
        $this->roll = (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1(0);
        return $this;
    }
    public static function getInstance_3(int $yaw, int $pitch, int $roll): dynamic {
        self::$SINGLETON->yaw->setint_1($yaw);
        self::$SINGLETON->pitch->setint_1($pitch);
        self::$SINGLETON->roll->setint_1($roll);
        return self::$SINGLETON;
    }
    public function jinit_Orientation_3(int $yaw, int $pitch, int $roll): this {
        $this->jinit_Object_0();
        $this->initFields_Orientation();
        $this->yaw->setint_1($yaw);
        $this->pitch->setint_1($pitch);
        $this->roll->setint_1($roll);
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Y: ');
        $stringBuffer->append_1($this->yaw->toString_0());
        $stringBuffer->append_1(' P: ');
        $stringBuffer->append_1($this->pitch->toString_0());
        $stringBuffer->append_1(' R: ');
        $stringBuffer->append_1($this->roll->toString_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_Orientation(): void {
    \org\allbinary\logic\math\Orientation::jclinit();
}

