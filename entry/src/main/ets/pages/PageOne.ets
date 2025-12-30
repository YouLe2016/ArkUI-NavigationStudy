@Component
struct PageOne {
  @State message: string = 'This is pageOne';
  private pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Row() {
        Column() {
          Text(this.message)
            .fontSize(50)
            .fontWeight(FontWeight.Bold)
          Button(
            'router back to Index',
            {
              stateEffect: true,
              type: ButtonType.Capsule
            }
          )
            .width('80%')
            .height(40)
            .margin(20)
            .onClick(() => {
              this.pathStack.clear()
            })
        }
        .width('100%')
      }
      .height('100%')
    }
    .onAppear(() => {
      console.info('PageOne onAppear');
    })
    .backgroundColor(Color.Pink)
    .title('PageOne')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}

@Builder
export function PageOneBuilder() {
  PageOne();
}