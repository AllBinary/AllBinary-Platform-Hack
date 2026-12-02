// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class OpenGLBitmap extends \org\allbinary\platform\graphics\PlatformBitmapBase {
    public dynamic $image = null;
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
        $this->image = $bitmap;
        return $this;
    }
    public function getImage_0(): dynamic {
        return $this->image;
    }
    public function getDepth_0(): int {
        if ($this->image->isMutable_0()) {
            $mutableImage = $this->image;
            return $mutableImage->getDepth_0();
        } else {
            $immutableImage = $this->image;
            return $immutableImage->getDepth_0();
        }
    }
    public function getPixels_7(dynamic $pixels, int $offset, int $stride, int $x, int $y, int $width, int $height): void {
        if ($this->image->isMutable_0()) {
            $mutableImage = $this->image;
            $mutableImage->getRGB_7($pixels, $offset, $stride, $x, $y, $width, $height);
        } else {
            $immutableImage = $this->image;
            $immutableImage->getRGB_7($pixels, $offset, $stride, $x, $y, $width, $height);
        }
    }
    public function setPixels_7(dynamic $pixels, int $offset, int $stride, int $x, int $y, int $width, int $height): void {
        $this->image->setRGB2_7($pixels, $offset, $height, $x, $y, $width, $height);
    }
    public function getWidth_0(): int {
        return $this->image->getWidth_0();
    }
    public function getHeight_0(): int {
        return $this->image->getHeight_0();
    }
    public function recycle_0(): void {
        \org\allbinary\DisposalUtil::getInstance_0()->disposeImage_1($this->image);
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLBitmap(): void {
    \org\allbinary\graphics\OpenGLBitmap::jclinit();
}

