import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../database/app_database.dart';
import '../../app/di.dart';

class DatabaseErrorDialog extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onRetry;

  const DatabaseErrorDialog({
    super.key,
    required this.errorMessage,
    required this.onRetry,
  });

  static Future<void> show(
    BuildContext context, {
    required String errorMessage,
    required VoidCallback onRetry,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          DatabaseErrorDialog(errorMessage: errorMessage, onRetry: onRetry),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: const Icon(Icons.error_outline, color: AppColors.primary, size: 48),
      title: const Text('Error de Base de Datos'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(errorMessage, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.primaryLight),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Solución',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Si el problema persiste, puedes resetear la base de datos. '
                  'Esto eliminará el caché local pero no afectará tus compras.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cerrar'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onRetry();
          },
          child: const Text('Reintentar'),
        ),
        ElevatedButton(
          onPressed: () async {
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Confirmar Reset'),
                content: const Text(
                  '¿Estás seguro de que quieres resetear la base de datos? '
                  'Esto eliminará el caché local.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancelar'),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text('Resetear'),
                  ),
                ],
              ),
            );

            if (confirmed == true && context.mounted) {
              await getIt<AppDatabase>().resetDatabase();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Base de datos reseteada correctamente'),
                    backgroundColor: Colors.green,
                  ),
                );
                onRetry();
              }
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
          child: const Text('Resetear BD'),
        ),
      ],
    );
  }
}
