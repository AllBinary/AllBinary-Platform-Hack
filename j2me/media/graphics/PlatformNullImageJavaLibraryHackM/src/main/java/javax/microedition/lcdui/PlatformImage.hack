// Generated Code Do Not Modify
namespace javax\microedition\lcdui;

class PlatformImage extends \java\lang\Object_ {
    public static bool $jci_PlatformImage = false;

    public static function jclinit(): void {
        if (self::$jci_PlatformImage) {
            return;
        }
        self::$jci_PlatformImage = true;
    }

    public function initFields_PlatformImage(): this {
        return $this;
    }

    public function jinit_PlatformImage_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlatformImage();
        return $this;
    }
    public function getImage_1(dynamic $graphicsSurface2): dynamic {
        return \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
    }
    public function getSurfaceWidth_2(dynamic $graphicsSurface2, int $width): int {
        return $width;
    }
    public function getSurfaceHeight_2(dynamic $graphicsSurface2, int $height): int {
        return $height;
    }
    public function getWidth_2(dynamic $image, int $width): int {
        return $width;
    }
    public function getHeight_2(dynamic $image, int $height): int {
        return $height;
    }
    public function getGraphics_4(dynamic $graphicsSurface, int $width, int $height, dynamic $image): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function drawImage_6(dynamic $image, int $x, int $y, int $anchor, dynamic $g2, dynamic $g): void {
    }
    public function drawRegion_10(dynamic $image, int $x_src, int $y_src, int $width, int $height, int $transform, int $x_dst, int $y_dst, int $anchor, dynamic $g): void {
    }
    public function getRGB_8(dynamic $argb, int $offset, int $scanlength, int $x, int $y, int $width, int $height, dynamic $image): void {
    }
    public function setRGB_8(dynamic $argb, int $offset, int $scanlength, int $x, int $y, int $width, int $height, dynamic $image): void {
    }
    public function getData_1(dynamic $image): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformImage(): void {
    \javax\microedition\lcdui\PlatformImage::jclinit();
}

