// Generated Code Do Not Modify
namespace org\allbinary\game\displayable;

class RepaintBehavior extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $NAME = null;
    public static bool $jci_RepaintBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RepaintBehavior) {
            return;
        }
        self::$jci_RepaintBehavior = true;
        self::$instance = (new \org\allbinary\game\displayable\RepaintBehavior())->jinit_RepaintBehavior_0();
    }

    public function initFields_RepaintBehavior(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->NAME = 'RepaintBehavior';
        return $this;
    }

    public function jinit_RepaintBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RepaintBehavior();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function repaint_1(dynamic $canvas): void {
    }
    public function onChangeRepaint_1(dynamic $canvas): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $openGLFeatureFactory = \org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0();
        if ($features->isFeature_1($openGLFeatureFactory->OPENGL)) {
            \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->process_0();
        } else {
            $thread = (new \java\lang\Thread())->jinit_Thread_2((new \org\allbinary\game\displayable\RepaintRunnable())->jinit_RepaintRunnable_1($canvas), $this->NAME);
            $thread->start_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_RepaintBehavior(): void {
    \org\allbinary\game\displayable\RepaintBehavior::jclinit();
}

