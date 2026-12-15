// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class OverlayPaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable {
    public dynamic $logUtil = null;
    public static bool $jci_OverlayPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_OverlayPaintable) {
            return;
        }
        self::$jci_OverlayPaintable = true;
    }

    public function initFields_OverlayPaintable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OverlayPaintable_0(): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_OverlayPaintable();
        return $this;
    }
    public function update_0(): void {
        try {
        } catch (\Throwable $jxN68647) {
            $jcN68647 = \JR::caught($jxN68647);
            if (($jcN68647 is \java\lang\Exception)) {
                $e = $jcN68647;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->UPDATE, $e);
            } else {
                throw $jxN68647;
            }
        }
    }
    public function paint_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OverlayPaintable(): void {
    \org\allbinary\game\displayable\canvas\OverlayPaintable::jclinit();
}

