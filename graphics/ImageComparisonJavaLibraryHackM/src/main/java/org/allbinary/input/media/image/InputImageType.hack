// Generated Code Do Not Modify
namespace org\allbinary\input\media\image;

class InputImageType extends \java\lang\Object_ {
    public dynamic $name = null;
    public int $index = 0;
    public static bool $jci_InputImageType = false;
    public static dynamic $hashMap = null;
    public static dynamic $TYPE_VECTOR = null;
    public static dynamic $CAPTURE = null;
    public static dynamic $COMPARISON = null;
    public static dynamic $MOTION = null;

    public static function jclinit(): void {
        if (self::$jci_InputImageType) {
            return;
        }
        self::$jci_InputImageType = true;
        self::$hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        self::$TYPE_VECTOR = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        self::$CAPTURE = (new \org\allbinary\input\media\image\InputImageType())->jinit_InputImageType_2('Capture', 0);
        self::$COMPARISON = (new \org\allbinary\input\media\image\InputImageType())->jinit_InputImageType_2('Comparison', 1);
        self::$MOTION = (new \org\allbinary\input\media\image\InputImageType())->jinit_InputImageType_2('Motion', 2);
    }

    public function initFields_InputImageType(): this {
        return $this;
    }
    public function jinit_InputImageType_2(dynamic $name, int $index): this {
        $this->jinit_Object_0();
        $this->initFields_InputImageType();
        $this->name = $name;
        $this->index = $index;
        self::$TYPE_VECTOR->add_1($this);
        self::$hashMap->put_2($this->getName_0(), $this);
        return $this;
    }
    public function toString_0(): dynamic {
        return ('ImageType: ' . \JR::s($this->getName_0()));
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public static function getInstance_1(dynamic $imageTypeString): dynamic {
        return self::$hashMap->get_1($imageTypeString);
    }
    public static function getAllAsVector_0(): dynamic {
        return self::$TYPE_VECTOR;
    }
    public function getIndex_0(): int {
        return $this->index;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputImageType(): void {
    \org\allbinary\input\media\image\InputImageType::jclinit();
}

