from kivy.app import App
from kivy.properties import NumericProperty
from kivy.core.window import Window

Window.clearcolor = (0.05, 0.08, 0.12, 1)


class QuickCounterApp(App):
    count = NumericProperty(0)

    def increment(self):
        self.count += 1

    def decrement(self):
        self.count = max(0, self.count - 1)

    def reset(self):
        self.count = 0


if __name__ == "__main__":
    QuickCounterApp().run()
