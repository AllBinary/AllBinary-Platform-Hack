// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class CurrentlyPressedTouchButtonSingletonDebug extends \org\allbinary\input\motion\button\CurrentlyPressedTouchButtonSingleton {
    public dynamic $string = null;
    public dynamic $listString = null;
    public dynamic $appendText = null;
    public dynamic $PRESSED_AND_FIRED = null;
    public dynamic $PRESSED_AND_NOT_FIRED = null;
    public dynamic $ASSOCIATED_RELEASED_AND_FIRED = null;
    public dynamic $RELEASED_AND_FIRED = null;
    public dynamic $RELEASED_AND_FIRED_2 = null;
    public dynamic $RELEASED_AND_NOT_FIRED = null;
    public static bool $jci_CurrentlyPressedTouchButtonSingletonDebug = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_CurrentlyPressedTouchButtonSingletonDebug) {
            return;
        }
        self::$jci_CurrentlyPressedTouchButtonSingletonDebug = true;
        self::$instanceC = (new \org\allbinary\input\motion\button\CurrentlyPressedTouchButtonSingletonDebug())->jinit_CurrentlyPressedTouchButtonSingletonDebug_0();
    }

    public function initFields_CurrentlyPressedTouchButtonSingletonDebug(): this {
        $this->string = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->listString = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->appendText = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->PRESSED_AND_FIRED = 'pressed & fired';
        $this->PRESSED_AND_NOT_FIRED = 'pressed in button but not fired';
        $this->ASSOCIATED_RELEASED_AND_FIRED = 'assoc. rel & fired';
        $this->RELEASED_AND_FIRED = 'rel & fired 1';
        $this->RELEASED_AND_FIRED_2 = 'rel & fired 2';
        $this->RELEASED_AND_NOT_FIRED = 'rel & not fired';
        return $this;
    }

    public function jinit_CurrentlyPressedTouchButtonSingletonDebug_0(): this {
        $this->jinit_CurrentlyPressedTouchButtonSingleton_0();
        $this->initFields_CurrentlyPressedTouchButtonSingletonDebug();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function appendTouchButtonInput_2(dynamic $append, dynamic $touchButtonInput): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($touchButtonInput->toString_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1($append);
        $this->appendText = $stringBuffer->toString_0();
        $this->string = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->listString)->append_1($this->appendText)->toString_0();
    }
    public function append_1(dynamic $append): void {
        $this->appendText = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->appendText)->append_1($append)->toString_0();
        $this->string = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->listString)->append_1($this->appendText)->toString_0();
    }
    public function clearLog_2(int $x, int $y): void {
        $this->appendText = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\graphics\GPoint::toStringStatic_3($x, $y, 0))->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->toString_0();
        $this->string = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->listString)->append_1($this->appendText)->toString_0();
    }
    public function releaseAndNotFired_0(): void {
        $this->append_1($this->RELEASED_AND_NOT_FIRED);
    }
    public function releaseAndFired_1(dynamic $touchButtonInput): void {
        $this->appendTouchButtonInput_2($this->RELEASED_AND_FIRED, $touchButtonInput);
    }
    public function releaseAndFired2_1(dynamic $touchButtonInput): void {
        $this->appendTouchButtonInput_2($this->RELEASED_AND_FIRED_2, $touchButtonInput);
    }
    public function releaseAndFiredAssociated_1(dynamic $touchButtonInput): void {
        $this->appendTouchButtonInput_2($this->ASSOCIATED_RELEASED_AND_FIRED, $touchButtonInput);
    }
    public function pressedAndFired_1(dynamic $touchButtonInput): void {
        $this->appendTouchButtonInput_2($this->PRESSED_AND_FIRED, $touchButtonInput);
    }
    public function pressedAndNotFired_1(dynamic $touchButtonInput): void {
        $this->appendTouchButtonInput_2($this->PRESSED_AND_NOT_FIRED, $touchButtonInput);
    }
    public function removeAt_1(int $index): dynamic {
        $touchButtonInput = parent::removeAt_1($index);
        $this->listString = \JV::toString_0($this->list);
        $this->string = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->listString)->append_1($this->appendText)->toString_0();
        return $touchButtonInput;
    }
    public function remove_1(dynamic $touchButtonInput): bool {
        $isRemoved = parent::remove_1($touchButtonInput);
        $this->listString = \JV::toString_0($this->list);
        $this->string = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->listString)->append_1($this->appendText)->toString_0();
        return $isRemoved;
    }
    public function add_1(dynamic $touchButtonInput): void {
        parent::add_1($touchButtonInput);
        $this->listString = \JV::toString_0($this->list);
        $this->string = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->listString)->append_1($this->appendText)->toString_0();
    }
    public function toString_0(): dynamic {
        return $this->string;
    }
}

<<__DynamicallyCallable>>
function jclinit_CurrentlyPressedTouchButtonSingletonDebug(): void {
    \org\allbinary\input\motion\button\CurrentlyPressedTouchButtonSingletonDebug::jclinit();
}

