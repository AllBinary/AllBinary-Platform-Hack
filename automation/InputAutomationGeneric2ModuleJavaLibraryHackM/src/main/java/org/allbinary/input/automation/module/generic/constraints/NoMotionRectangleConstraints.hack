// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\constraints;

class NoMotionRectangleConstraints extends \org\allbinary\input\automation\module\MotionRectangleConstraints {
    public static bool $jci_NoMotionRectangleConstraints = false;

    public static function jclinit(): void {
        if (self::$jci_NoMotionRectangleConstraints) {
            return;
        }
        self::$jci_NoMotionRectangleConstraints = true;
    }

    public function initFields_NoMotionRectangleConstraints(): this {
        return $this;
    }
    public function jinit_NoMotionRectangleConstraints_0(): this {
        $this->jinit_MotionRectangleConstraints_0();
        $this->initFields_NoMotionRectangleConstraints();
        $this->setMinDimension_1((new \org\allbinary\input\automation\module\generic\constraints\Dimension())->jinit_Dimension_2(0, 0));
        $this->setMinArea_1(0);
        $this->setMaxDimension_1((new \org\allbinary\input\automation\module\generic\constraints\Dimension())->jinit_Dimension_2(\java\lang\Integer::$MAX_VALUE, \java\lang\Integer::$MAX_VALUE));
        $this->setMaxMotionRectangles_1(\java\lang\Integer::$MAX_VALUE);
        return $this;
    }
    public function isValid_3(dynamic $frame, dynamic $bufferedImage, dynamic $rectangle): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoMotionRectangleConstraints(): void {
    \org\allbinary\input\automation\module\generic\constraints\NoMotionRectangleConstraints::jclinit();
}

