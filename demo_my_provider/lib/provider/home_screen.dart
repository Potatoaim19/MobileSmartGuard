import  'package:provider/provider.dart'

    class HomeScreen extends StatelessWidget {
      const HomeScreen({super.key});

      @override
      Widget build(BuildContext context) {
        final count = context.watch<CounterProvider>().count;
        final age = context.watch<CounterProvider>().age;
        return Material(
            home:Scaffold(
              body: Column(
                  children: (
                  Text: ("Count"),
                  Text: ("Student'age: $age"),
                  TextButton(
                      onPressed:(){
                        context.read<CounterProvider>().increase();
                      }
                      child: Text("ClickMe")
                  )
              ),
            )
        )
        ) ;
      }
    }

