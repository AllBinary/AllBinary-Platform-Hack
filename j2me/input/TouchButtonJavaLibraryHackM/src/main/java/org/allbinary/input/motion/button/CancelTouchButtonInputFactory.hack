// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class CancelTouchButtonInputFactory extends \java\lang\Object_ {
    public dynamic $cancelInputArray = null;
    public static bool $jci_CancelTouchButtonInputFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CancelTouchButtonInputFactory) {
            return;
        }
        self::$jci_CancelTouchButtonInputFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_CancelTouchButtonInputFactory(): this {
        $this->cancelInputArray = \JR::newArray(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\button\CancelTouchButtonInputFactory())->jinit_CancelTouchButtonInputFactory_0();
        }
        return self::$instance;
    }
    public function jinit_CancelTouchButtonInputFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CancelTouchButtonInputFactory();
        $basicTouchInputFactory = \org\allbinary\input\motion\button\BasicTouchInputFactory::getInstance_0();
        $index = \JR::i32(\JR::alen($this->cancelInputArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->cancelInputArray->a[$index] = $basicTouchInputFactory->NONE;
        }
        $this->cancelInputArray->a[$basicTouchInputFactory->UP->getSourceId_0()] = $basicTouchInputFactory->DOWN;
        $this->cancelInputArray->a[$basicTouchInputFactory->DOWN->getSourceId_0()] = $basicTouchInputFactory->UP;
        $this->cancelInputArray->a[$basicTouchInputFactory->LEFT->getSourceId_0()] = $basicTouchInputFactory->RIGHT;
        $this->cancelInputArray->a[$basicTouchInputFactory->RIGHT->getSourceId_0()] = $basicTouchInputFactory->LEFT;
        return $this;
    }
    public function getCancel_1(dynamic $touchButtonInput): dynamic {
        return $this->cancelInputArray->a[$touchButtonInput->getSourceId_0()];
    }
}

<<__DynamicallyCallable>>
function jclinit_CancelTouchButtonInputFactory(): void {
    \org\allbinary\input\motion\button\CancelTouchButtonInputFactory::jclinit();
}

