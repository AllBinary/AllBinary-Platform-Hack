// Generated Code Do Not Modify
namespace org\allbinary\logic\util\event;

class AllBinaryEventObject extends \java\lang\Object_ {
    public dynamic $source = null;
    public static bool $jci_AllBinaryEventObject = false;
    public static dynamic $NULL_EVENT = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryEventObject) {
            return;
        }
        self::$jci_AllBinaryEventObject = true;
        self::$NULL_EVENT = (new \org\allbinary\logic\util\event\AllBinaryEventObject())->jinit_AllBinaryEventObject_1(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }

    public function initFields_AllBinaryEventObject(): this {
        return $this;
    }
    public function jinit_AllBinaryEventObject_1(dynamic $anyType): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryEventObject();
        $this->source = $anyType;
        return $this;
    }
    public function getSource_0(): dynamic {
        return $this->source;
    }
    public function setSource_1(dynamic $source): void {
        $this->source = $source;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryEventObject(): void {
    \org\allbinary\logic\util\event\AllBinaryEventObject::jclinit();
}

