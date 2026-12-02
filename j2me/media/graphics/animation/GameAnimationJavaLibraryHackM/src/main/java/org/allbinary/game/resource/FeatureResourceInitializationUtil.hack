// Generated Code Do Not Modify
namespace org\allbinary\game\resource;

class FeatureResourceInitializationUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_FeatureResourceInitializationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FeatureResourceInitializationUtil) {
            return;
        }
        self::$jci_FeatureResourceInitializationUtil = true;
        self::$instance = (new \org\allbinary\game\resource\FeatureResourceInitializationUtil())->jinit_FeatureResourceInitializationUtil_0();
    }

    public function initFields_FeatureResourceInitializationUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_FeatureResourceInitializationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FeatureResourceInitializationUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_1(int $level): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3($commonStrings->START, $this, $commonStrings->INIT);
        $featuredResourceFactory = \org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0();
        $featuredResourceFactory->init_1($level);
        \org\allbinary\game\resource\FeaturedResourceRelativeRelationshipFactory::getInstance_0()->init_1($level);
    }
}

<<__DynamicallyCallable>>
function jclinit_FeatureResourceInitializationUtil(): void {
    \org\allbinary\game\resource\FeatureResourceInitializationUtil::jclinit();
}

