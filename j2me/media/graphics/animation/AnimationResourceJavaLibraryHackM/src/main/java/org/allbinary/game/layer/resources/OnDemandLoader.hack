// Generated Code Do Not Modify
namespace org\allbinary\game\layer\resources;

class OnDemandLoader extends \java\lang\Object_ {
    public dynamic $onDemandResourcesFactory = null;
    public dynamic $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = null;
    public dynamic $resourceAnimationInterfaceFactoryInterfaceFactory = null;
    public static bool $jci_OnDemandLoader = false;

    public static function jclinit(): void {
        if (self::$jci_OnDemandLoader) {
            return;
        }
        self::$jci_OnDemandLoader = true;
    }

    public function initFields_OnDemandLoader(): this {
        return $this;
    }
    public function jinit_OnDemandLoader_3(dynamic $onDemandResourcesFactory, dynamic $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, dynamic $resourceAnimationInterfaceFactoryInterfaceFactory): this {
        $this->jinit_Object_0();
        $this->initFields_OnDemandLoader();
        $this->onDemandResourcesFactory = $onDemandResourcesFactory;
        $this->gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        $this->resourceAnimationInterfaceFactoryInterfaceFactory = $resourceAnimationInterfaceFactoryInterfaceFactory;
        return $this;
    }
    public function init_3(dynamic $imageCache, int $level, dynamic $loadingString): void {
        $resourceLoadingLevelFactory = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0();
        if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->LOAD_ALL)) {
            if ($this->resourceAnimationInterfaceFactoryInterfaceFactory->isInitialized_0()) {
                return;
            }
            $this->initAll_2($imageCache, $loadingString);
        } else if (($level != $resourceLoadingLevelFactory->LOAD_ALL->getLevel_0())) {
            $layerPlacementInterfaceBasicArrayListFactoryInterface = $this->gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory->getInstance_1($level);
            $this->initLevel_4($layerPlacementInterfaceBasicArrayListFactoryInterface, $imageCache, $level, $loadingString);
        }
    }
    public function initAll_2(dynamic $imageCache, dynamic $loadingString): void {
        $index = 0;
        $portion = 120;
        $onDemandResources = \JR::nul();
        $onDemandIndex = $this->onDemandResourcesFactory->size_0();
        for (; (\JR::preIncI(inout $onDemandIndex, -1, 'INT') >= 0); ) {
            $onDemandResources = $this->onDemandResourcesFactory->remove_1($onDemandIndex);
            if ((!\JR::same($onDemandResources, \org\allbinary\game\layer\resources\OnDemandResources::$NULL_ON_DEMAND_RESOURCES))) {
                $index = $onDemandResources->initAt_5($imageCache, $this->resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index);
            }
        }
    }
    public function initLevel_4(dynamic $layerPlacementInterfaceBasicArrayListFactoryInterface, dynamic $imageCache, int $level, dynamic $loadingString): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $portion = 120;
        $index = 0;
        $onDemandArray = $layerPlacementInterfaceBasicArrayListFactoryInterface->getOnDemandResources_0();
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($commonStrings->START)->appendint_1(\JR::alen($onDemandArray))->toString_0(), $this, 'initLevel');
        $onDemandResources = \JR::nul();
        $onDemandIndex = \JR::alen($onDemandArray);
        for (; (\JR::preIncI(inout $onDemandIndex, -1, 'INT') >= 0); ) {
            $onDemandResources = $this->onDemandResourcesFactory->remove_1($onDemandArray->a[$onDemandIndex]);
            if ((!\JR::same($onDemandResources, \org\allbinary\game\layer\resources\OnDemandResources::$NULL_ON_DEMAND_RESOURCES))) {
                $index = $onDemandResources->initAt_5($imageCache, $this->resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OnDemandLoader(): void {
    \org\allbinary\game\layer\resources\OnDemandLoader::jclinit();
}

