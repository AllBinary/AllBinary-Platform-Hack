// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class CurrentDisplayableFactory extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public dynamic $canvasStrings = null;
    public dynamic $stringUtil = null;
    public dynamic $SET_DISPLAYABLE = null;
    public dynamic $SET_RUNNABLE = null;
    public dynamic $CLEAR_RUNNABLE = null;
    public dynamic $SET_USED_RUNNABLE = null;
    public dynamic $RUNNABLE = null;
    public dynamic $RUNNABLE_WAS_ALREADY_IN_USE = null;
    public dynamic $DEFAULT_CHILD_NAME_LIST = null;
    public dynamic $displayable = null;
    public dynamic $openGlReadydisplayable = null;
    public dynamic $runnable = null;
    public dynamic $usedRunnable = null;
    public static bool $jci_CurrentDisplayableFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CurrentDisplayableFactory) {
            return;
        }
        self::$jci_CurrentDisplayableFactory = true;
        self::$instance = (new \org\allbinary\graphics\opengles\CurrentDisplayableFactory())->jinit_CurrentDisplayableFactory_0();
    }

    public function initFields_CurrentDisplayableFactory(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->canvasStrings = \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->SET_DISPLAYABLE = 'setDisplayable';
        $this->SET_RUNNABLE = 'setRunnable';
        $this->CLEAR_RUNNABLE = 'clearRunnable';
        $this->SET_USED_RUNNABLE = 'setUsedRunnable';
        $this->RUNNABLE = 'Runnable: ';
        $this->RUNNABLE_WAS_ALREADY_IN_USE = 'Runnable was already in use: ';
        $this->DEFAULT_CHILD_NAME_LIST = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->displayable = \org\allbinary\game\displayable\canvas\NullDisplayable::getInstance_0();
        $this->openGlReadydisplayable = \org\allbinary\game\displayable\canvas\NullDisplayable::getInstance_0();
        $this->runnable = \org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0();
        $this->usedRunnable = \org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CurrentDisplayableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CurrentDisplayableFactory();
        $this->DEFAULT_CHILD_NAME_LIST->add_1($this->canvasStrings->ABOUT);
        $this->DEFAULT_CHILD_NAME_LIST->add_1($this->canvasStrings->OPTIONS);
        $this->DEFAULT_CHILD_NAME_LIST->add_1(\org\allbinary\game\displayable\canvas\GameInputMappingCanvas::$NAME);
        $this->DEFAULT_CHILD_NAME_LIST->add_1(\org\allbinary\game\displayable\canvas\GameInputMappingInstructionsCanvas::$NAME);
        $this->DEFAULT_CHILD_NAME_LIST->add_1(\org\allbinary\game\score\displayable\HighScoresCanvas::$NAME);
        return $this;
    }
    public function setMyCanvas_1(dynamic $displayable): void {
        if (($this->displayable is \org\allbinary\graphics\displayable\MyCanvas)) {
            if ($displayable->hasChild_1($this->displayable)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Child Displayable is already set for: ')->append_1($this->stringUtil->toString_1($displayable))->toString_0(), $this, $this->SET_DISPLAYABLE);
                return;
            }
        }
        $this->setDisplayable_1($displayable);
    }
    public function setDisplayable_1(dynamic $displayable): void {
        $this->displayable = $displayable;
        $this->setOpenGlReadydisplayable_1($displayable);
    }
    public function setOpenGlReadydisplayable_1(dynamic $openGlReadydisplayable): void {
        $this->openGlReadydisplayable = $openGlReadydisplayable;
        $this->update_0();
    }
    public function getOpenGlReadydisplayable_0(): dynamic {
        return $this->openGlReadydisplayable;
    }
    public function setRunnable_1(dynamic $runnable): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1($runnable))->toString_0(), $this, $this->SET_RUNNABLE);
        $this->runnable = $runnable;
        if (($this->usedRunnable !== $this->runnable)) {
            $this->update_0();
        } else {
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->RUNNABLE_WAS_ALREADY_IN_USE)->append_1($this->stringUtil->toString_1($runnable))->toString_0(), $this, $this->SET_RUNNABLE);
        }
    }
    public function clearRunnable_0(): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1(\org\allbinary\thread\NullRunnable::getInstance_0()))->toString_0(), $this, $this->CLEAR_RUNNABLE);
        $this->setUsedRunnable_1(\org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0());
    }
    public function update_0(): void {
        {
            $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringMaker->append_1($this->stringUtil->toString_1($this->openGlReadydisplayable));
            if ((\org\allbinary\game\layer\SWTUtil::$isSWT && (!$features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)))) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringMaker->append_1($commonSeps->SPACE)->append_1(\org\allbinary\game\layer\SWTUtil::$SWT)->append_1($commonSeps->SPACE)->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1(\org\allbinary\thread\NullRunnable::getInstance_0()))->toString_0(), $this, $this->commonStrings->UPDATE);
                $this->setUsedRunnable_1(\org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0());
            } else if (\org\allbinary\J2MEUtil::isHTML_0()) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringMaker->append_1($commonSeps->SPACE)->append_1(\org\allbinary\graphics\GraphicsStrings::getInstance_0()->HTML)->append_1($commonSeps->SPACE)->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1($this->runnable))->toString_0(), $this, $this->commonStrings->UPDATE);
                $this->setUsedRunnable_1($this->runnable);
            } else if (((($this->openGlReadydisplayable is \org\allbinary\game\displayable\canvas\DemoCanvas) || ($this->openGlReadydisplayable is \org\allbinary\game\displayable\canvas\AllBinaryGameCanvas)) || $features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL))) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringMaker->append_1($commonSeps->SPACE)->append_1(\JV::toString_0(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL))->append_1($commonSeps->SPACE)->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1($this->runnable))->toString_0(), $this, $this->commonStrings->UPDATE);
                $this->setUsedRunnable_1($this->runnable);
            } else {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringMaker->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1(\org\allbinary\thread\NullRunnable::getInstance_0()))->toString_0(), $this, $this->commonStrings->UPDATE);
                $this->setUsedRunnable_1(\org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0());
            }
        }
    }
    public function getDisplayable_0(): dynamic {
        return $this->displayable;
    }
    public function getUsedRunnable_0(): dynamic {
        return $this->usedRunnable;
    }
    public function setUsedRunnable_1(dynamic $usedRunnable): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->RUNNABLE)->append_1($this->stringUtil->toString_1($this->runnable))->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->COLON_SEP)->append_1($this->stringUtil->toString_1($usedRunnable))->toString_0(), $this, $this->SET_USED_RUNNABLE);
        $this->usedRunnable = $usedRunnable;
    }
}

<<__DynamicallyCallable>>
function jclinit_CurrentDisplayableFactory(): void {
    \org\allbinary\graphics\opengles\CurrentDisplayableFactory::jclinit();
}

