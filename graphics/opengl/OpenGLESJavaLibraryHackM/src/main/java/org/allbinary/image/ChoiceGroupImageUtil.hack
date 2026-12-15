// Generated Code Do Not Modify
namespace org\allbinary\image;

class ChoiceGroupImageUtil extends \java\lang\Object_ {
    public static bool $jci_ChoiceGroupImageUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ChoiceGroupImageUtil) {
            return;
        }
        self::$jci_ChoiceGroupImageUtil = true;
        self::$instance = (new \org\allbinary\image\ChoiceGroupImageUtil())->jinit_ChoiceGroupImageUtil_0();
    }

    public function initFields_ChoiceGroupImageUtil(): this {
        return $this;
    }

    public function jinit_ChoiceGroupImageUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ChoiceGroupImageUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $choiceGroupFactory = \javax\microedition\lcdui\ChoiceGroupImageFactory::getInstance_0();
        $imageArray = $choiceGroupFactory->getImageArray_0();
        if ($features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)) {
            $preResourceImageUtil = \org\allbinary\image\PreResourceImageUtil::getInstance_0();
            $size = \JR::alen($imageArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $imageArray->a[$index] = $preResourceImageUtil->encapsulate_1($imageArray->a[$index]);
            }
            $choiceGroupFactory->init_1($imageArray);
        }
    }
    public function update_1_GL(dynamic $gl): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $choiceGroupFactory = \javax\microedition\lcdui\ChoiceGroupImageFactory::getInstance_0();
        $imageArray = $choiceGroupFactory->getImageArray_0();
        if ($features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)) {
            $preResourceImageUtil = \org\allbinary\image\PreResourceImageUtil::getInstance_0();
            $size = \JR::alen($imageArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $preResourceImageUtil->updateGL_2($gl, $imageArray->a[$index]);
            }
        }
        $choiceGroupFactory->init_1($imageArray);
    }
    public function update_1_Graphics(dynamic $graphics): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $choiceGroupFactory = \javax\microedition\lcdui\ChoiceGroupImageFactory::getInstance_0();
        $imageArray = $choiceGroupFactory->getImageArray_0();
        if ($features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)) {
            $preResourceImageUtil = \org\allbinary\image\PreResourceImageUtil::getInstance_0();
            $size = \JR::alen($imageArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $preResourceImageUtil->update_2($graphics, $imageArray->a[$index]);
            }
        }
        $choiceGroupFactory->init_1($imageArray);
    }
    public function update_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'Graphics') || $a1 === null)) {
            $this->update_1_Graphics($a1); return;
        }
        $this->update_1_GL($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_ChoiceGroupImageUtil(): void {
    \org\allbinary\image\ChoiceGroupImageUtil::jclinit();
}

