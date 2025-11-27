import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = 'snackbar_screen';

  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();

    final snackbar = SnackBar(
      content: const Text('Hola, soy un Snackbar hecho por Mateo!'),
      action: SnackBarAction(label: 'Ta bien', onPressed: () {}),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }

  void openDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('¿Estás seguro?'),
        content: const Text(
          'Ex sit ea est in. Aliqua cillum amet tempor id officia tempor '
          'adipisicing amet commodo aliqua. Ut eiusmod cillum nulla sit ut non '
          'minim laboris cupidatat exercitation minim magna pariatur est. Nisi '
          'aute ea id enim sint occaecat aute adipisicing duis qui nisi. Nulla '
          'cillum nulla eiusmod enim magna sint eu dolor occaecat cupidatat.',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => context.pop(),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snackbars y Diálogos'),
        backgroundColor: Colors.deepPurple,
        elevation: 8,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  children: [
                    const Text(
                      'Aute amet dolore ipsum ex adipisicing incididunt pariatur '
                      'eiusmod ipsum duis voluptate commodo qui. Non anim nulla '
                      'enim do sunt minim anim sit nostrud sunt. Ex culpa ipsum '
                      'voluptate ut qui Lorem ad. Consequat dolor duis nulla '
                      'ipsum ea. Nostrud nulla nulla ad pariatur ullamco cupidatat '
                      'aliquip irure dolore amet deserunt nulla veniam. Id ut duis '
                      'nulla in commodo elit. Laboris ea ipsum aute excepteur quis '
                      'magna elit est incididunt veniam deserunt ad veniam.',
                    ),
                  ],
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
              ),
              child: const Text(
                'Licencias usadas',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.tonal(
              onPressed: () => openDialog(context),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
              ),
              child: const Text(
                'Mostrar diálogo',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Mostrar Snackbar'),
        icon: const Icon(Icons.remove_red_eye_outlined),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 8,
        onPressed: () => showCustomSnackbar(context),
      ),
    );
  }
}