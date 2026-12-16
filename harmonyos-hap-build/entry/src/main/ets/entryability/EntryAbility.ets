import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';

const DOMAIN = 0x5A1A;

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    hilog.info(DOMAIN, 'Huijiao', 'Ability onCreate');
  }
  onDestroy(): void {
    hilog.info(DOMAIN, 'Huijiao', 'Ability onDestroy');
  }
  onWindowStageCreate(windowStage: window.WindowStage): void {
    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        hilog.error(DOMAIN, 'Huijiao', 'Failed to load content: %{public}d', err.code);
        return;
      }
      const mainWindow = windowStage.getMainWindowSync();
      mainWindow.setWindowLayoutFullScreen(true);
    });
  }
  onWindowStageDestroy(): void {}
  onForeground(): void {}
  onBackground(): void {}
}
