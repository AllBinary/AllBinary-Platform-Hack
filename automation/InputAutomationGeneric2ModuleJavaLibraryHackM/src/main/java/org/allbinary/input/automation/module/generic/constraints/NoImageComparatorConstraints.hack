// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\constraints;

class NoImageComparatorConstraints extends \org\allbinary\input\automation\module\ImageComparatorConstraints {
    public static bool $jci_NoImageComparatorConstraints = false;

    public static function jclinit(): void {
        if (self::$jci_NoImageComparatorConstraints) {
            return;
        }
        self::$jci_NoImageComparatorConstraints = true;
    }

    public function initFields_NoImageComparatorConstraints(): this {
        return $this;
    }
    public function jinit_NoImageComparatorConstraints_0(): this {
        $this->jinit_ImageComparatorConstraints_1(1);
        $this->initFields_NoImageComparatorConstraints();
        $this->setMaxNonMatchingPixelDeltas_1(\java\lang\Integer::$MAX_VALUE);
        return $this;
    }
    public function isColorAllowed_3(int $frame, dynamic $point, dynamic $color): bool {
        return true;
    }
    public function isImageValid_1(dynamic $bufferedImage): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoImageComparatorConstraints(): void {
    \org\allbinary\input\automation\module\generic\constraints\NoImageComparatorConstraints::jclinit();
}

