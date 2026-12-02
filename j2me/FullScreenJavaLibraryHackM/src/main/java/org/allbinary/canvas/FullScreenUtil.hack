// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class FullScreenUtil extends \java\lang\Object_ {
    public static bool $jci_FullScreenUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FullScreenUtil) {
            return;
        }
        self::$jci_FullScreenUtil = true;
        self::$instance = (new \org\allbinary\canvas\FullScreenUtil())->jinit_FullScreenUtil_0();
    }

    public function initFields_FullScreenUtil(): this {
        return $this;
    }

    public function jinit_FullScreenUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FullScreenUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function initOnRun_2(dynamic $fullScreenInterface, dynamic $commandListener): void {
        ($fullScreenInterface)->waitOnNotify_1(0);
        if (($commandListener !== null)) {
            $this->init_1($fullScreenInterface);
        }
    }
    public function init_1(dynamic $fullScreenInterface): void {
        $mainFeatureFactory = \org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0();
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if ($features->isFeature_1($mainFeatureFactory->FULL_SCREEN)) {
            $fullScreenInterface->setFullScreenMode_1(true);
        } else {
            $fullScreenInterface->setFullScreenMode_1(false);
        }
    }
    public function isScreenChange_1(bool $isFullScreen): bool {
        $mainFeatureFactory = \org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0();
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if (($features->isFeature_1($mainFeatureFactory->FULL_SCREEN) != $isFullScreen)) {
            return true;
        }
        return false;
    }
    public function isScreenChangeCanvas_1(dynamic $fullScreenInterface): bool {
        return $this->isScreenChange_1($fullScreenInterface->isFullScreenMode_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_FullScreenUtil(): void {
    \org\allbinary\canvas\FullScreenUtil::jclinit();
}

