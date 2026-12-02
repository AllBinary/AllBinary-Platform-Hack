// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class BasicTouchButtonsBuilder extends \org\allbinary\input\motion\button\BaseTouchInput {
    public dynamic $logUtil = null;
    public static bool $jci_BasicTouchButtonsBuilder = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_BasicTouchButtonsBuilder) {
            return;
        }
        self::$jci_BasicTouchButtonsBuilder = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\button\BasicTouchButtonsBuilder())->jinit_BasicTouchButtonsBuilder_0();
    }

    public function initFields_BasicTouchButtonsBuilder(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_BasicTouchButtonsBuilder_0(): this {
        $this->jinit_BaseTouchInput_0();
        $this->initFields_BasicTouchButtonsBuilder();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function getList_0(): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->GET_LIST);
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            return $list;
        } catch (\Throwable $jxN68044) {
            $jcN68044 = \JR::caught($jxN68044);
            if (($jcN68044 is \java\lang\Exception)) {
                $e = $jcN68044;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_LIST, $e);
            return \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
            } else {
                throw $jxN68044;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTouchButtonsBuilder(): void {
    \org\allbinary\input\motion\button\BasicTouchButtonsBuilder::jclinit();
}

