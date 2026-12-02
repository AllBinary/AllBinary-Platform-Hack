// Generated Code Do Not Modify
namespace org\allbinary\input\media\image;

class InputImageIOInterfaceFactory extends \java\lang\Object_ {
    public static bool $jci_InputImageIOInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InputImageIOInterfaceFactory) {
            return;
        }
        self::$jci_InputImageIOInterfaceFactory = true;
    }

    public function initFields_InputImageIOInterfaceFactory(): this {
        return $this;
    }
    public function jinit_InputImageIOInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputImageIOInterfaceFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $imageType): dynamic {
        if ((\JR::same($imageType, \org\allbinary\input\media\image\InputImageType::$CAPTURE))) {
            return (new \org\allbinary\input\media\image\capture\CapturedImageInputOutput())->jinit_CapturedImageInputOutput_0();
        } else if ((\JR::same($imageType, \org\allbinary\input\media\image\InputImageType::$COMPARISON))) {
            return (new \org\allbinary\media\image\comparison\ComparisonImageInputOutput())->jinit_ComparisonImageInputOutput_0();
        } else if ((\JR::same($imageType, \org\allbinary\input\media\image\InputImageType::$MOTION))) {
            return (new \org\allbinary\media\image\comparison\motion\MotionRectanglesImageInputOutput())->jinit_MotionRectanglesImageInputOutput_0();
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No ImageIOInterface for: ' . \JR::s($imageType->toString_0()))));
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InputImageIOInterfaceFactory(): void {
    \org\allbinary\input\media\image\InputImageIOInterfaceFactory::jclinit();
}

