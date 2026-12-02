// Generated Code Do Not Modify
namespace org\allbinary\game\layer\unit;

class Unit2DecalGameResources extends \org\allbinary\game\layer\resources\BasicGameResources {
    public static bool $jci_Unit2DecalGameResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_Unit2DecalGameResources) {
            return;
        }
        self::$jci_Unit2DecalGameResources = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_Unit2DecalGameResources(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\layer\unit\Unit2DecalGameResources())->jinit_Unit2DecalGameResources_0();
        }
        return self::$instance;
    }
    public function jinit_Unit2DecalGameResources_0(): this {
        $this->jinit_BasicGameResources_0();
        $this->initFields_Unit2DecalGameResources();
        $ROOT = '/unit_decal';
        $SMALL = '_30_by_30.png';
        $MEDIUM = $SMALL;
        $SIZE_FOUR = $SMALL;
        $SIZE_FIVE = $SMALL;
        $SIZE_SIX = $SMALL;
        $SIZE = \JR::arr(vec[$SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX]);
        parent::init_2($ROOT, $SIZE);
        return $this;
    }
    public function append_2(dynamic $ROOT, dynamic $sizeString): void {
        parent::append_2($ROOT, $sizeString);
    }
    public function getString_0(): dynamic {
        if (\org\allbinary\AndroidUtil::isAndroid_0()) {
            return \org\allbinary\game\layer\resources\GameGraphicsResourceUtil::getInstance_0()->getStringForFeature_1(\org\allbinary\game\configuration\feature\GraphicsFeatureFactory::getInstance_0()->SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return parent::getString_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_Unit2DecalGameResources(): void {
    \org\allbinary\game\layer\unit\Unit2DecalGameResources::jclinit();
}

