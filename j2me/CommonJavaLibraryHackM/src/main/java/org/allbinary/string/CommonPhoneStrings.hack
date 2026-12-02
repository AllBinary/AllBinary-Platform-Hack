// Generated Code Do Not Modify
namespace org\allbinary\string;

class CommonPhoneStrings extends \java\lang\Object_ {
    public dynamic $UP = null;
    public dynamic $DOWN = null;
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $ZERO = null;
    public dynamic $ONE = null;
    public dynamic $TWO = null;
    public dynamic $THREE = null;
    public dynamic $FOUR = null;
    public dynamic $FIVE = null;
    public dynamic $SIX = null;
    public dynamic $SEVEN = null;
    public dynamic $EIGHT = null;
    public dynamic $NINE = null;
    public dynamic $POUND = null;
    public dynamic $STAR = null;
    public dynamic $FIRE = null;
    public static bool $jci_CommonPhoneStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CommonPhoneStrings) {
            return;
        }
        self::$jci_CommonPhoneStrings = true;
        self::$instance = (new \org\allbinary\string\CommonPhoneStrings())->jinit_CommonPhoneStrings_0();
    }

    public function initFields_CommonPhoneStrings(): this {
        $this->UP = 'UP';
        $this->DOWN = 'DOWN';
        $this->LEFT = 'LEFT';
        $this->RIGHT = 'RIGHT';
        $this->ZERO = '0';
        $this->ONE = '1';
        $this->TWO = '2';
        $this->THREE = '3';
        $this->FOUR = '4';
        $this->FIVE = '5';
        $this->SIX = '6';
        $this->SEVEN = '7';
        $this->EIGHT = '8';
        $this->NINE = '9';
        $this->POUND = '#';
        $this->STAR = '*';
        $this->FIRE = 'FIRE';
        return $this;
    }

    public function jinit_CommonPhoneStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommonPhoneStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommonPhoneStrings(): void {
    \org\allbinary\string\CommonPhoneStrings::jclinit();
}

