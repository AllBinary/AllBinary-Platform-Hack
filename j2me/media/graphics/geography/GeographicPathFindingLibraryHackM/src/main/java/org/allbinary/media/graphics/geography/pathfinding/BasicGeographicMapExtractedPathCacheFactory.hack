// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class BasicGeographicMapExtractedPathCacheFactory extends \org\allbinary\logic\util\cache\BaseBasicArrayListCache {
    public int $maxConcurrentPaths = 0;
    public int $maxPaths = 0;
    public static bool $jci_BasicGeographicMapExtractedPathCacheFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicGeographicMapExtractedPathCacheFactory) {
            return;
        }
        self::$jci_BasicGeographicMapExtractedPathCacheFactory = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\pathfinding\BasicGeographicMapExtractedPathCacheFactory())->jinit_BasicGeographicMapExtractedPathCacheFactory_0();
    }

    public function initFields_BasicGeographicMapExtractedPathCacheFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicGeographicMapExtractedPathCacheFactory_0(): this {
        $this->jinit_BaseBasicArrayListCache_0();
        $this->initFields_BasicGeographicMapExtractedPathCacheFactory();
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
    public function getPath_0(): dynamic {
        if (($this->list->size_0() > 0)) {
            return $this->list->removeAt_1(0);
        } else {
            return (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1($this->maxPaths);
        }
    }
    public function release_1(dynamic $list): void {
        $list->clear_0();
        $this->list->add_1($list);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGeographicMapExtractedPathCacheFactory(): void {
    \org\allbinary\media\graphics\geography\pathfinding\BasicGeographicMapExtractedPathCacheFactory::jclinit();
}

