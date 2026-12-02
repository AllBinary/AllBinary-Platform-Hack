// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class ColorFillPaintableFactory extends \java\lang\Object_ {
    public static bool $jci_ColorFillPaintableFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ColorFillPaintableFactory) {
            return;
        }
        self::$jci_ColorFillPaintableFactory = true;
        self::$instance = (new \org\allbinary\game\paint\ColorFillPaintableFactory())->jinit_ColorFillPaintableFactory_0();
    }

    public function initFields_ColorFillPaintableFactory(): this {
        return $this;
    }

    public function jinit_ColorFillPaintableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorFillPaintableFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInstance_2(dynamic $basicColor, bool $forThreedCanvas): dynamic {
        $operatingSystem = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
        if ($operatingSystem->isOverScan_0()) {
            return (new \org\allbinary\game\paint\OverScanColorFillPaintable())->jinit_OverScanColorFillPaintable_1($basicColor);
        } else {
            return (new \org\allbinary\game\paint\ColorFillPaintable())->jinit_ColorFillPaintable_1($basicColor);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorFillPaintableFactory(): void {
    \org\allbinary\game\paint\ColorFillPaintableFactory::jclinit();
}

