// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class FlagGameResources extends \org\allbinary\game\layer\resources\BasicGameResources {
    public dynamic $NAME = null;
    public dynamic $RESOURCE_ICON_ANIMATION = null;
    public dynamic $RESOURCE_ICON_BUILD = null;
    public dynamic $RESOURCE_ICON = null;
    public dynamic $ICON_SIZE = null;
    public static bool $jci_FlagGameResources = false;
    public static dynamic $ICON = '_icon';
    public static dynamic $BUILD = '_build';
    public static dynamic $DESTROY = '_destroy';
    public static dynamic $ICON_BUILD = null;

    public static function jclinit(): void {
        if (self::$jci_FlagGameResources) {
            return;
        }
        self::$jci_FlagGameResources = true;
        self::$ICON_BUILD = ('_icon' . \JR::s(self::$BUILD));
    }

    public function initFields_FlagGameResources(): this {
        $this->NAME = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->RESOURCE_ICON_ANIMATION = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->RESOURCE_ICON_BUILD = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->RESOURCE_ICON = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->ICON_SIZE = '_64_by_64.png';
        return $this;
    }
    public function jinit_FlagGameResources_0(): this {
        $this->jinit_BasicGameResources_0();
        $this->initFields_FlagGameResources();
        return $this;
    }
    public function append_2(dynamic $ROOT, dynamic $sizeString): void {
        parent::append_2($ROOT, $sizeString);
        $string = \org\allbinary\game\layer\resources\GameGraphicsResourceUtil::getInstance_0()->getName_0();
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->delete_2(0, \JV::length_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer));
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($ROOT);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1(self::$DESTROY);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($string);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($sizeString);
        $this->RESOURCE_DESTROY = \JV::toString_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->delete_2(0, \JV::length_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer));
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1(self::$ICON);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($ROOT);
        $this->RESOURCE_ICON_ANIMATION = \JV::toString_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->delete_2(0, \JV::length_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer));
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($ROOT);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1(self::$ICON);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($string);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($this->ICON_SIZE);
        $this->RESOURCE_ICON = \JV::toString_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->delete_2(0, \JV::length_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer));
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($ROOT);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1(self::$ICON_BUILD);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($string);
        \org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer->append_1($this->ICON_SIZE);
        $this->RESOURCE_ICON_BUILD = \JV::toString_0(\org\allbinary\game\layer\resources\BasicGameResources::$stringBuffer);
    }
}

<<__DynamicallyCallable>>
function jclinit_FlagGameResources(): void {
    \org\allbinary\game\layer\waypoint\FlagGameResources::jclinit();
}

