// Generated Code Do Not Modify
namespace org\allbinary\game\resource;

class ResourceRelativeRelationshipFactory extends \java\lang\Object_ implements \org\allbinary\game\resource\ResourceRelativeRelationshipFactoryInterface {
    public dynamic $basicArrayListUtil = null;
    public dynamic $hashtable = null;
    public bool $initialized = false;
    public static bool $jci_ResourceRelativeRelationshipFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ResourceRelativeRelationshipFactory) {
            return;
        }
        self::$jci_ResourceRelativeRelationshipFactory = true;
    }

    public function initFields_ResourceRelativeRelationshipFactory(): this {
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }

    public function jinit_ResourceRelativeRelationshipFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ResourceRelativeRelationshipFactory();
        return $this;
    }
    public function init_1(int $level): void {
        $this->setInitialized_1(true);
    }
    public function getResourceRelativeRelationshipList_1(dynamic $resource): dynamic {
        $listCanBeNull = $this->hashtable->get_1($resource);
        if (($listCanBeNull === null)) {
            return $this->basicArrayListUtil->getImmutableInstance_0();
        }
        return $listCanBeNull;
    }
    public function addResourceRelativeRelationship_2(dynamic $resource, dynamic $hardPoint): void {
        $list = $this->getResourceRelativeRelationshipList_1($resource);
        if ((\JR::same($list, $this->basicArrayListUtil->getImmutableInstance_0()))) {
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        }
        $list->add_1($hardPoint);
        $this->hashtable->put_2($resource, $list);
    }
    public function isLoadingLevel_1(int $level): bool {
        return false;
    }
    public function isFeature_0(): bool {
        return false;
    }
    public function setInitialized_1(bool $initialized): void {
        $this->initialized = $initialized;
    }
    public function isInitialized_0(): bool {
        return $this->initialized;
    }
}

<<__DynamicallyCallable>>
function jclinit_ResourceRelativeRelationshipFactory(): void {
    \org\allbinary\game\resource\ResourceRelativeRelationshipFactory::jclinit();
}

