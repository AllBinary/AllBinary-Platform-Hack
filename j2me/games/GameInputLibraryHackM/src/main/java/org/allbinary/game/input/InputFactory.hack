// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class InputFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $KEY_CODE_LABEL = null;
    public dynamic $DEVICE_ID_LABEL = null;
    public int $MAX = 0;
    public dynamic $inputIntegerArray = null;
    public dynamic $NO_INPUT = null;
    public static bool $jci_InputFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InputFactory) {
            return;
        }
        self::$jci_InputFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_InputFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->KEY_CODE_LABEL = 'KeyCode: ';
        $this->DEVICE_ID_LABEL = 'DeviceId: ';
        $this->MAX = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getMin_0();
        $this->inputIntegerArray = \JR::newArray($this->MAX, null);
        $this->NO_INPUT = (new \org\allbinary\game\input\Input())->jinit_Input_2(0, $this->commonStrings->UNKNOWN);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\input\InputFactory())->jinit_InputFactory_0();
        }
        return self::$instance;
    }
    public function jinit_InputFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputFactory();
        $size = \JR::alen($this->inputIntegerArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->inputIntegerArray->a[$index] = $this->NO_INPUT;
        }
        return $this;
    }
    public function add_2(int $id, dynamic $input): void {
        $this->inputIntegerArray->a[$id] = $input;
    }
    public function getInstanceById_1(int $id): dynamic {
        if (($id < 0)) {
            $id = \JR::i32(-$id);
        }
        if (($id > \JR::alen($this->inputIntegerArray))) {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Warning id: ')->appendint_1($id)->toString_0(), $this, $this->commonStrings->GET_INSTANCE);
            return $this->NO_INPUT;
        }
        return $this->inputIntegerArray->a[$id];
    }
}

<<__DynamicallyCallable>>
function jclinit_InputFactory(): void {
    \org\allbinary\game\input\InputFactory::jclinit();
}

