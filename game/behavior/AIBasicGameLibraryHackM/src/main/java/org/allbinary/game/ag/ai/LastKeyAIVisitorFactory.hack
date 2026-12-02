// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class LastKeyAIVisitorFactory extends \java\lang\Object_ {
    public static bool $jci_LastKeyAIVisitorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LastKeyAIVisitorFactory) {
            return;
        }
        self::$jci_LastKeyAIVisitorFactory = true;
        self::$instance = (new \org\allbinary\game\ag\ai\LastKeyAIVisitor())->jinit_LastKeyAIVisitor_0();
    }

    public function initFields_LastKeyAIVisitorFactory(): this {
        return $this;
    }

    public function jinit_LastKeyAIVisitorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LastKeyAIVisitorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LastKeyAIVisitorFactory(): void {
    \org\allbinary\game\ag\ai\LastKeyAIVisitorFactory::jclinit();
}

