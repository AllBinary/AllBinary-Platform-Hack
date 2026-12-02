// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class RendererStateFactory extends \java\lang\Object_ {
    public bool $loaded = false;
    public bool $surfaceChanged = false;
    public static bool $jci_RendererStateFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RendererStateFactory) {
            return;
        }
        self::$jci_RendererStateFactory = true;
        self::$instance = (new \org\allbinary\graphics\RendererStateFactory())->jinit_RendererStateFactory_0();
    }

    public function initFields_RendererStateFactory(): this {
        $this->loaded = false;
        $this->surfaceChanged = false;
        return $this;
    }

    public function jinit_RendererStateFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RendererStateFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setLoaded_1(bool $loaded): void {
        $this->loaded = $loaded;
    }
    public function isLoaded_0(): bool {
        return $this->loaded;
    }
    public function setSurfaceChanged_1(bool $initialized): void {
        $this->surfaceChanged = $initialized;
    }
    public function isSurfaceChanged_0(): bool {
        return $this->surfaceChanged;
    }
}

<<__DynamicallyCallable>>
function jclinit_RendererStateFactory(): void {
    \org\allbinary\graphics\RendererStateFactory::jclinit();
}

