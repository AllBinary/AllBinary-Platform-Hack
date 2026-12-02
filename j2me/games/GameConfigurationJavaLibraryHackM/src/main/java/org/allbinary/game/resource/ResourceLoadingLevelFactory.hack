// Generated Code Do Not Modify
namespace org\allbinary\game\resource;

class ResourceLoadingLevelFactory extends \java\lang\Object_ {
    public dynamic $LOAD_EARLY = null;
    public dynamic $LOAD_TOUCH = null;
    public dynamic $LOAD_GAME = null;
    public dynamic $LEVEL = null;
    public dynamic $MAX_LEVEL = null;
    public dynamic $LOAD_ALL = null;
    public dynamic $RESOURCE_LOADING_LEVEL_ARRAY = null;
    public static bool $jci_ResourceLoadingLevelFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ResourceLoadingLevelFactory) {
            return;
        }
        self::$jci_ResourceLoadingLevelFactory = true;
        self::$instance = (new \org\allbinary\game\resource\ResourceLoadingLevelFactory())->jinit_ResourceLoadingLevelFactory_0();
    }

    public function initFields_ResourceLoadingLevelFactory(): this {
        $this->LOAD_EARLY = (new \org\allbinary\game\resource\ResourceLoadingLevel())->jinit_ResourceLoadingLevel_2('Load Early', \java\lang\Integer::$MAX_VALUE);
        $this->LOAD_TOUCH = (new \org\allbinary\game\resource\ResourceLoadingLevel())->jinit_ResourceLoadingLevel_2('Load Touch', \JR::i32(\java\lang\Integer::$MAX_VALUE - 1));
        $this->LOAD_GAME = (new \org\allbinary\game\resource\ResourceLoadingLevel())->jinit_ResourceLoadingLevel_2('Load Game', \JR::i32(\java\lang\Integer::$MAX_VALUE - 2));
        $this->LEVEL = (new \org\allbinary\game\resource\ResourceLoadingLevel())->jinit_ResourceLoadingLevel_2('Level', \JR::i32(\java\lang\Integer::$MAX_VALUE - 99));
        $this->MAX_LEVEL = (new \org\allbinary\game\resource\ResourceLoadingLevel())->jinit_ResourceLoadingLevel_2('Max Level', \JR::i32(\java\lang\Integer::$MAX_VALUE - 100));
        $this->LOAD_ALL = (new \org\allbinary\game\resource\ResourceLoadingLevel())->jinit_ResourceLoadingLevel_2('Load All', -1);
        $this->RESOURCE_LOADING_LEVEL_ARRAY = \JR::arr(vec[$this->LOAD_ALL, $this->MAX_LEVEL, $this->LEVEL, $this->LOAD_GAME, $this->LOAD_TOUCH, $this->LOAD_EARLY]);
        return $this;
    }

    public function jinit_ResourceLoadingLevelFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ResourceLoadingLevelFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getLevelString_1(int $level): dynamic {
        $index = 0;
        for (; ($index < \JR::alen($this->RESOURCE_LOADING_LEVEL_ARRAY)); $index = \JR::i32($index + 1)) {
            if (($level == $this->RESOURCE_LOADING_LEVEL_ARRAY->a[$index]->getLevel_0())) {
                return $this->RESOURCE_LOADING_LEVEL_ARRAY->a[$index]->getName_0();
            }
        }
        return \java\lang\Integer::toString_1($level);
    }
}

<<__DynamicallyCallable>>
function jclinit_ResourceLoadingLevelFactory(): void {
    \org\allbinary\game\resource\ResourceLoadingLevelFactory::jclinit();
}

