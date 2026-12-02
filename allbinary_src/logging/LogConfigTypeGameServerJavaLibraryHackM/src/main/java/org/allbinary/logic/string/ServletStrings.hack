// Generated Code Do Not Modify
namespace org\allbinary\logic\string;

class ServletStrings extends \java\lang\Object_ {
    public dynamic $DOPOST = null;
    public dynamic $DOGET = null;
    public dynamic $REQUEST_EXCEPTION = null;
    public static bool $jci_ServletStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ServletStrings) {
            return;
        }
        self::$jci_ServletStrings = true;
        self::$instance = (new \org\allbinary\logic\string\ServletStrings())->jinit_ServletStrings_0();
    }

    public function initFields_ServletStrings(): this {
        $this->DOPOST = 'doPost';
        $this->DOGET = 'doGet';
        $this->REQUEST_EXCEPTION = 'Request Failed';
        return $this;
    }

    public function jinit_ServletStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ServletStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ServletStrings(): void {
    \org\allbinary\logic\string\ServletStrings::jclinit();
}

