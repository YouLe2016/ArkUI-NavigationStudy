@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  private pathStack: NavPathStack = new NavPathStack();

  build() {
    Navigation(this.pathStack) {
      Row() {
        Column() {
          Text(this.message)
            .fontSize(50)
            .fontWeight(FontWeight.Bold)
          Button(
            'router to pageOne',
            {
              stateEffect: true,
              type: ButtonType.Capsule,
              buttonStyle: ButtonStyleMode.NORMAL
            },
          )
            .width('80%')
            .height(40)
            .margin(20)
            .onClick(() => {
              this.pathStack.pushPathByName('PageOne', null)
            })
        }
        .width('100%')
      }
      .height('100%')
    }
    .title("Navigation")
    .mode(NavigationMode.Stack)
    .backgroundColor(Color.Orange)
  }
}