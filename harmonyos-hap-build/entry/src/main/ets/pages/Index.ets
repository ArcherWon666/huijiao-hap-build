import { webview } from '@kit.ArkWeb';
import { picker } from '@kit.CoreFileKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  private controller: webview.WebviewController = new webview.WebviewController();

  private openDocumentPicker(event: FileSelectorEvent): void {
    const options = new picker.DocumentSelectOptions();
    options.maxSelectNumber = 1;
    const documentPicker = new picker.DocumentViewPicker();
    documentPicker.select(options)
      .then((uris: string[]) => {
        if (uris.length > 0) {
          event.result.handleFileList([uris[0]]);
        }
      })
      .catch((err: BusinessError) => {
        console.error(`[Huijiao] file picker failed: ${err.code} ${err.message}`);
      });
  }

  build() {
    Column() {
      Web({
        src: $rawfile('huijiao.html'),
        controller: this.controller
      })
        .javaScriptAccess(true)
        .domStorageAccess(true)
        .fileAccess(true)
        .mixedMode(MixedMode.All)
        .zoomAccess(true)
        .overviewModeAccess(true)
        .width('100%')
        .height('100%')
        .onShowFileSelector((event: FileSelectorEvent) => {
          this.openDocumentPicker(event);
          return true;
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
  }
}
