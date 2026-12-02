// Generated Code Do Not Modify
namespace org\allbinary\logic\java\bool;

class BooleanFactory extends \java\lang\Object_ {
    public dynamic $TRUE = null;
    public dynamic $FALSE = null;
    public dynamic $TRUE_STRING = null;
    public dynamic $FALSE_STRING = null;
    public dynamic $YES = null;
    public dynamic $NO = null;
    public static bool $jci_BooleanFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BooleanFactory) {
            return;
        }
        self::$jci_BooleanFactory = true;
        self::$instance = (new \org\allbinary\logic\java\bool\BooleanFactory())->jinit_BooleanFactory_0();
    }

    public function initFields_BooleanFactory(): this {
        $this->TRUE = \JR::box('Boolean', true);
        $this->FALSE = \JR::box('Boolean', false);
        $this->TRUE_STRING = \JN::toString_0($this->TRUE);
        $this->FALSE_STRING = \JN::toString_0($this->FALSE);
        $this->YES = 'yes';
        $this->NO = 'no';
        return $this;
    }

    public function jinit_BooleanFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BooleanFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function toStringb_1(bool $bool): dynamic {
        if ($bool) {
            return $this->TRUE_STRING;
        } else {
            return $this->FALSE_STRING;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BooleanFactory(): void {
    \org\allbinary\logic\java\bool\BooleanFactory::jclinit();
}

