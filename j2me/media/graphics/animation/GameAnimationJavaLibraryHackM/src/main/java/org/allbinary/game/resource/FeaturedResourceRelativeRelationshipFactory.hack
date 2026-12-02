// Generated Code Do Not Modify
namespace org\allbinary\game\resource;

class FeaturedResourceRelativeRelationshipFactory extends \org\allbinary\game\resource\FeaturedResourceFactory {
    public dynamic $basicArrayListUtil = null;
    public static bool $jci_FeaturedResourceRelativeRelationshipFactory = false;
    public static dynamic $INSTANCE = null;

    public static function jclinit(): void {
        if (self::$jci_FeaturedResourceRelativeRelationshipFactory) {
            return;
        }
        self::$jci_FeaturedResourceRelativeRelationshipFactory = true;
        self::$INSTANCE = (new \org\allbinary\game\resource\FeaturedResourceRelativeRelationshipFactory())->jinit_FeaturedResourceRelativeRelationshipFactory_0();
    }

    public function initFields_FeaturedResourceRelativeRelationshipFactory(): this {
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        return $this;
    }
    public function jinit_FeaturedResourceRelativeRelationshipFactory_0(): this {
        $this->jinit_FeaturedResourceFactory_0();
        $this->initFields_FeaturedResourceRelativeRelationshipFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$INSTANCE;
    }
    public function getRelativeRelationshipList_2(dynamic $resource, dynamic $layer): dynamic {
        $featureReleaseList = $this->getList_0();
        $size = $this->getList_0()->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $featureInterface = $featureReleaseList->objectArray->a[$index];
            if ($featureInterface->isFeature_0()) {
                $list = $featureInterface->getResourceRelativeRelationshipList_1($resource);
                if ((!\JR::same($list, $this->basicArrayListUtil->getImmutableInstance_0()))) {
                    return $this->duplicate_2($list, $layer);
                }
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Not available for current feature selection or Resource: ')->append_1($resource)->toString_0()));
    }
    public function duplicate_2(dynamic $list, dynamic $layer): dynamic {
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $newList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $relativeRelationship = $list->objectArray->a[$index];
            $newList->add_1((new \org\allbinary\layer\relationship\RelativeLayerRelationship())->jinit_RelativeLayerRelationship_3($layer, $pointFactory->createXY_2($relativeRelationship->getX_0(), $relativeRelationship->getY_0()), \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0()));
        }
        return $newList;
    }
}

<<__DynamicallyCallable>>
function jclinit_FeaturedResourceRelativeRelationshipFactory(): void {
    \org\allbinary\game\resource\FeaturedResourceRelativeRelationshipFactory::jclinit();
}

