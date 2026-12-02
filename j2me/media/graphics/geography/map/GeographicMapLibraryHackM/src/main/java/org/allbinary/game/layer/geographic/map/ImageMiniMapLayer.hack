// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geographic\map;

class ImageMiniMapLayer extends \org\allbinary\game\layer\geographic\map\MiniMapLayer {
    public dynamic $image = null;
    public int $anchor = 0;
    public static bool $jci_ImageMiniMapLayer = false;

    public static function jclinit(): void {
        if (self::$jci_ImageMiniMapLayer) {
            return;
        }
        self::$jci_ImageMiniMapLayer = true;
    }

    public function initFields_ImageMiniMapLayer(): this {
        $this->image = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_ImageMiniMapLayer_2(dynamic $geographicMapInterface, dynamic $viewPosition): this {
        $this->jinit_MiniMapLayer_2($geographicMapInterface, $viewPosition);
        $this->initFields_ImageMiniMapLayer();
        return $this;
    }
    public function init_0(): void {
        $aWidth = $this->allBinaryTiledLayer->getWidth_0();
        $aHeight = $this->allBinaryTiledLayer->getHeight_0();
        $this->image = \org\allbinary\image\PaintableToImageUtil::getImage_3($this->allBinaryTiledLayer, $aWidth, $aHeight);
    }
    public function paint_1(dynamic $graphics): void {
        $graphics->drawImage_4($this->image, $this->x, $this->y, $this->anchor);
        $this->paintDots_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageMiniMapLayer(): void {
    \org\allbinary\game\layer\geographic\map\ImageMiniMapLayer::jclinit();
}

