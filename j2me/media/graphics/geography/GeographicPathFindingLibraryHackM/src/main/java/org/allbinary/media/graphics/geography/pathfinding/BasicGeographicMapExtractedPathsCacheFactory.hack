// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class BasicGeographicMapExtractedPathsCacheFactory extends \org\allbinary\logic\util\cache\BaseBasicArrayListCache {
    public int $maxConcurrentPaths = 0;
    public int $maxPaths = 0;
    public static bool $jci_BasicGeographicMapExtractedPathsCacheFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicGeographicMapExtractedPathsCacheFactory) {
            return;
        }
        self::$jci_BasicGeographicMapExtractedPathsCacheFactory = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\pathfinding\BasicGeographicMapExtractedPathsCacheFactory())->jinit_BasicGeographicMapExtractedPathsCacheFactory_0();
    }

    public function initFields_BasicGeographicMapExtractedPathsCacheFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicGeographicMapExtractedPathsCacheFactory_0(): this {
        $this->jinit_BaseBasicArrayListCache_0();
        $this->initFields_BasicGeographicMapExtractedPathsCacheFactory();
        return $this;
    }
    public function init_2(int $maxConcurrentPaths, int $maxPaths): void {
        if (($maxConcurrentPaths != $this->maxConcurrentPaths)) {
            $index = $maxConcurrentPaths;
            for (; ($index >= $this->maxConcurrentPaths); $index = \JR::i32($index - 1)) {
                $this->list->add_1((new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1($maxPaths));
            }
            $this->maxConcurrentPaths = $maxConcurrentPaths;
        }
        $this->maxPaths = $maxPaths;
    }
    public function getPaths_0(): dynamic {
        if (($this->list->size_0() > 0)) {
            return $this->list->removeAt_1(0);
        } else {
            return (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1($this->maxPaths);
        }
    }
    public function release_1(dynamic $list): void {
        $index = \JR::i32($list->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            \org\allbinary\media\graphics\geography\pathfinding\BasicGeographicMapExtractedPathCacheFactory::getInstance_0()->release_1($list->get_1($index));
        }
        $list->clear_0();
        $this->list->add_1($list);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGeographicMapExtractedPathsCacheFactory(): void {
    \org\allbinary\media\graphics\geography\pathfinding\BasicGeographicMapExtractedPathsCacheFactory::jclinit();
}

