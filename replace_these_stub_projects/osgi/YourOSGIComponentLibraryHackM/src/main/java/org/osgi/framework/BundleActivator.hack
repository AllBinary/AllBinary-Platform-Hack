// Generated Code Do Not Modify
namespace org\osgi\framework;

interface BundleActivator {
}

class BundleActivator_jstatics {
    public static bool $jci_BundleActivator = false;

    public static function jclinit(): void {
        if (self::$jci_BundleActivator) {
            return;
        }
        self::$jci_BundleActivator = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_BundleActivator(): void {
    \org\osgi\framework\BundleActivator_jstatics::jclinit();
}

