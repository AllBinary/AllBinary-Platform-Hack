// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class OpenGLBitmap extends \org\allbinary\platform\graphics\PlatformBitmapBase {
    public dynamic $bitmap = null;
    public static bool $jci_OpenGLBitmap = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLBitmap) {
            return;
        }
        self::$jci_OpenGLBitmap = true;
    }

    public function initFields_OpenGLBitmap(): this {
        return $this;
    }
    public function jinit_OpenGLBitmap_1(dynamic $bitmap): this {
        $this->jinit_PlatformBitmapBase_0();
        $this->initFields_OpenGLBitmap();
        $this->bitmap = $bitmap;
        return $this;
    }
    public function getPixels_7(dynamic $pixels, int $offset, int $stride, int $x, int $y, int $width, int $height): void {
        $this->bitmap->getPixels_7($pixels, $offset, $stride, $x, $y, $width, $height);
    }
    public function setPixels_7(dynamic $pixels, int $offset, int $stride, int $x, int $y, int $width, int $height): void {
        $this->bitmap->setPixels_7($pixels, $offset, $stride, $x, $y, $width, $height);
    }
    public function getWidth_0(): int {
        return $this->bitmap->getWidth_0();
    }
    public function getHeight_0(): int {
        return $this->bitmap->getHeight_0();
    }
    public function recycle_0(): void {
        $this->bitmap->recycle_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLBitmap(): void {
    \org\allbinary\graphics\OpenGLBitmap::jclinit();
}

