// Generated Code Do Not Modify
namespace org\allbinary\direction;

class DirectionFactory extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $DOWN = null;
    public dynamic $UP = null;
    public dynamic $UP_LEFT = null;
    public dynamic $UP_RIGHT = null;
    public dynamic $DOWN_LEFT = null;
    public dynamic $DOWN_RIGHT = null;
    public dynamic $NOT_BORDERED_WITH = null;
    public dynamic $NO_DIRECTION = null;
    public dynamic $TOP = null;
    public dynamic $BOTTOM = null;
    public dynamic $ALL_DIRECTION = null;
    public static bool $jci_DirectionFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DirectionFactory) {
            return;
        }
        self::$jci_DirectionFactory = true;
        self::$instance = (new \org\allbinary\direction\DirectionFactory())->jinit_DirectionFactory_0();
    }

    public function initFields_DirectionFactory(): this {
        $this->NAME = 'DIRECTION';
        $this->LEFT = (new \org\allbinary\direction\Direction())->jinit_Direction_4(\org\allbinary\string\CommonPhoneStrings::getInstance_0()->LEFT, 'WEST', 0, 1);
        $this->RIGHT = (new \org\allbinary\direction\Direction())->jinit_Direction_4(\org\allbinary\string\CommonPhoneStrings::getInstance_0()->RIGHT, 'EAST', 1, 0);
        $this->DOWN = (new \org\allbinary\direction\Direction())->jinit_Direction_4(\org\allbinary\string\CommonPhoneStrings::getInstance_0()->DOWN, 'SOUTH', 2, 0);
        $this->UP = (new \org\allbinary\direction\Direction())->jinit_Direction_4(\org\allbinary\string\CommonPhoneStrings::getInstance_0()->UP, 'NORTH', 3, 0);
        $this->NOT_BORDERED_WITH = (new \org\allbinary\direction\Direction())->jinit_Direction_4('NOT_BORDERED_WITH', 'NOT_BORDERED_WITH', 8, 0);
        $this->NO_DIRECTION = (new \org\allbinary\direction\Direction())->jinit_Direction_4('NO_DIRECTION', 'NO_DIRECTION', 9, 0);
        $this->TOP = (new \org\allbinary\direction\Direction())->jinit_Direction_4('TOP', 'TOP', 10, 0);
        $this->BOTTOM = (new \org\allbinary\direction\Direction())->jinit_Direction_4('BOTTOM', 'BOTTOM', 11, 0);
        $this->ALL_DIRECTION = (new \org\allbinary\direction\Direction())->jinit_Direction_4('ALL_DIRECTION', 'ALL_DIRECTION', 12, 0);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DirectionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DirectionFactory();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->UP_LEFT = (new \org\allbinary\direction\Direction())->jinit_Direction_4('UP LEFT', $stringBuffer->append_1($this->UP->getOtherName_0())->append_1($commonSeps->SPACE)->append_1($this->LEFT->getOtherName_0())->toString_0(), 4, 0);
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $this->UP_RIGHT = (new \org\allbinary\direction\Direction())->jinit_Direction_4('UP RIGHT', $stringBuffer->append_1($this->UP->getOtherName_0())->append_1($commonSeps->SPACE)->append_1($this->RIGHT->getOtherName_0())->toString_0(), 5, 0);
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $this->DOWN_LEFT = (new \org\allbinary\direction\Direction())->jinit_Direction_4('DOWN LEFT', $stringBuffer->append_1($this->DOWN->getOtherName_0())->append_1($commonSeps->SPACE)->append_1($this->LEFT->getOtherName_0())->toString_0(), 6, 0);
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $this->DOWN_RIGHT = (new \org\allbinary\direction\Direction())->jinit_Direction_4('DOWN RIGHT', $stringBuffer->append_1($this->DOWN->getOtherName_0())->append_1($commonSeps->SPACE)->append_1($this->RIGHT->getOtherName_0())->toString_0(), 7, 0);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DirectionFactory(): void {
    \org\allbinary\direction\DirectionFactory::jclinit();
}

