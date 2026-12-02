// Generated Code Do Not Modify
namespace org\allbinary\logic\control\validate;

class ValidatorBase extends \java\lang\Object_ implements \org\allbinary\logic\control\validate\ValidatorBaseInterface {
    public static bool $jci_ValidatorBase = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ValidatorBase) {
            return;
        }
        self::$jci_ValidatorBase = true;
        self::$instance = (new \org\allbinary\logic\control\validate\ValidatorBase())->jinit_ValidatorBase_0();
    }

    public function initFields_ValidatorBase(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ValidatorBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ValidatorBase();
        return $this;
    }
    public function isValid_0(): dynamic {
        return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
    }
    public function validationInfo_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function toHashtable_0(): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
    public function toList_0(): dynamic {
        return \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidatorBase(): void {
    \org\allbinary\logic\control\validate\ValidatorBase::jclinit();
}

