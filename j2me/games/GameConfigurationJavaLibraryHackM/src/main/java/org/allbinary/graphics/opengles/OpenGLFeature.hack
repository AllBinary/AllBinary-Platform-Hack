// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLFeature extends \org\allbinary\game\configuration\feature\Feature {
    public static bool $jci_OpenGLFeature = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLFeature) {
            return;
        }
        self::$jci_OpenGLFeature = true;
    }

    public function initFields_OpenGLFeature(): this {
        return $this;
    }
    public function jinit_OpenGLFeature_1(dynamic $name): this {
        $this->jinit_Feature_1($name);
        $this->initFields_OpenGLFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLFeature(): void {
    \org\allbinary\graphics\opengles\OpenGLFeature::jclinit();
}

