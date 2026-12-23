// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class BaseRenderQualitySource extends \java\lang\Object_ implements \org\allbinary\graphics\opengles\RenderQualitySource {
    public static bool $jci_BaseRenderQualitySource = false;

    public static function jclinit(): void {
        if (self::$jci_BaseRenderQualitySource) {
            return;
        }
        self::$jci_BaseRenderQualitySource = true;
    }

    public function initFields_BaseRenderQualitySource(): this {
        return $this;
    }

    public function jinit_BaseRenderQualitySource_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseRenderQualitySource();
        return $this;
    }
    public function scene_0(): int {
        return \org\allbinary\graphics\opengles\FrameQuality::$NONE;
    }
    public function targetMs_0(): int {
        return 33;
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseRenderQualitySource(): void {
    \org\allbinary\graphics\opengles\BaseRenderQualitySource::jclinit();
}

