import 'package:flutter/material.dart';

/// Botón del menú con animación y efecto visual
///
/// Componente reutilizable para botones del menú principal con:
/// - Animación de escala al presionar
/// - Sombra dinámica
/// - Transiciones suaves
/// - Retroalimentación visual clara
class MenuButton extends StatefulWidget {
  /// Etiqueta mostrada en el botón
  final String label;

  /// Callback cuando se presiona el botón
  final VoidCallback onPressed;

  /// Icono optativo a mostrar
  final IconData? icon;

  /// Ancho del botón (por defecto 280)
  final double width;

  /// Alto del botón (por defecto 60)
  final double height;

  /// Color de fondo del botón
  final Color backgroundColor;

  /// Color del texto
  final Color textColor;

  /// Si el botón está deshabilitado
  final bool isEnabled;

  /// Constructor del botón
  const MenuButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.width = 280,
    this.height = 60,
    this.backgroundColor = const Color(0xFF2A48DF),
    this.textColor = Colors.white,
    this.isEnabled = true,
    super.key,
  });

  @override
  State<MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<MenuButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shadowAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _shadowAnimation = Tween<double>(begin: 8.0, end: 4.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handlePressDown() {
    if (widget.isEnabled) {
      _animationController.forward();
    }
  }

  void _handlePressUp() {
    if (widget.isEnabled) {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _handlePressDown(),
      onTapUp: (_) => _handlePressUp(),
      onTapCancel: _handlePressUp,
      onTap: widget.isEnabled ? widget.onPressed : null,
      child: MouseRegion(
        cursor: widget.isEnabled ? SystemMouseCursors.click : MouseCursor.defer,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: AnimatedBuilder(
            animation: _shadowAnimation,
            builder: (context, child) {
              return Container(
                width: widget.width,
                height: widget.height,
                decoration: BoxDecoration(
                  color: widget.isEnabled
                      ? widget.backgroundColor
                      : widget.backgroundColor.withAlpha(128),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: widget.backgroundColor.withAlpha(102),
                      blurRadius: _shadowAnimation.value,
                      offset: Offset(0, _shadowAnimation.value / 2),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: widget.isEnabled ? widget.onPressed : null,
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(
                              widget.icon,
                              color: widget.textColor,
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                          ],
                          Flexible(
                            child: Text(
                              widget.label,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: widget.textColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
