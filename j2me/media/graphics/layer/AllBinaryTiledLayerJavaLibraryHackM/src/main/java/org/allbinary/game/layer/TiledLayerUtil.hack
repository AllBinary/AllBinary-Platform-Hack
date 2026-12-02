// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class TiledLayerUtil extends \java\lang\Object_ {
    public static bool $jci_TiledLayerUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TiledLayerUtil) {
            return;
        }
        self::$jci_TiledLayerUtil = true;
        self::$instance = (new \org\allbinary\game\layer\TiledLayerUtil())->jinit_TiledLayerUtil_0();
    }

    public function initFields_TiledLayerUtil(): this {
        return $this;
    }

    public function jinit_TiledLayerUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TiledLayerUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function keepOnBorderdMapX_4(dynamic $terrainTiledLayer, int $x, int $width, int $mapBorderBufferWidth): int {
        $newX = $x;
        $maxRight = \JR::i32(\JR::i32($terrainTiledLayer->getWidth_0() - $width) - $mapBorderBufferWidth);
        if ((\JR::i32($x + $width) > $maxRight)) {
            $newX = $maxRight;
        }
        if (($x < $mapBorderBufferWidth)) {
            $newX = $mapBorderBufferWidth;
        }
        return $newX;
    }
    public function keepOnBorderdMapY_4(dynamic $terrainTiledLayer, int $y, int $height, int $mapBorderBufferHeight): int {
        $newY = $y;
        $maxBottom = \JR::i32(\JR::i32($terrainTiledLayer->getHeight_0() - $height) - $mapBorderBufferHeight);
        if ((\JR::i32($y + $height) > $maxBottom)) {
            $newY = $maxBottom;
        }
        if (($y < $mapBorderBufferHeight)) {
            $newY = $mapBorderBufferHeight;
        }
        return $newY;
    }
    public function keepOnMapX_3(dynamic $terrainTiledLayer, int $x, int $width): int {
        $newX = $x;
        $maxRight = \JR::i32($terrainTiledLayer->getWidth_0() - $width);
        if (($x >= $maxRight)) {
            $newX = $maxRight;
        }
        if (($x < 0)) {
            $newX = 0;
        }
        return $newX;
    }
    public function keepOnMapY_3(dynamic $terrainTiledLayer, int $y, int $height): int {
        $newY = $y;
        $maxBottom = \JR::i32($terrainTiledLayer->getHeight_0() - $height);
        if (($y >= $maxBottom)) {
            $newY = $maxBottom;
        }
        if (($y < 0)) {
            $newY = 0;
        }
        return $newY;
    }
}

<<__DynamicallyCallable>>
function jclinit_TiledLayerUtil(): void {
    \org\allbinary\game\layer\TiledLayerUtil::jclinit();
}

