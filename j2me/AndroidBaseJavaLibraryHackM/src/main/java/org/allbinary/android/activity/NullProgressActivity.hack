// Generated Code Do Not Modify
namespace org\allbinary\android\activity;

class NullProgressActivity extends \java\lang\Object_ implements \org\allbinary\android\activity\ProgressActivityInterface {
    public static bool $jci_NullProgressActivity = false;
    public static dynamic $NULL_PROGRESS_ACTIVITY = null;

    public static function jclinit(): void {
        if (self::$jci_NullProgressActivity) {
            return;
        }
        self::$jci_NullProgressActivity = true;
        self::$NULL_PROGRESS_ACTIVITY = (new \org\allbinary\android\activity\NullProgressActivity())->jinit_NullProgressActivity_0();
    }

    public function initFields_NullProgressActivity(): this {
        return $this;
    }

    public function jinit_NullProgressActivity_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullProgressActivity();
        return $this;
    }
    public function runOnUiThread_1(dynamic $action): void {
    }
    public function onDismissTitleProgressBar_0(): void {
    }
    public function onShowTitleProgressBar_2(int $value, bool $indeterminate): void {
    }
    public function onTitleProgressBarSetProgress_1(int $value): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullProgressActivity(): void {
    \org\allbinary\android\activity\NullProgressActivity::jclinit();
}

