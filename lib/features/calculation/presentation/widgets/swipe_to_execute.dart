import 'package:flutter/material.dart';

class SwipeToExecute extends StatefulWidget {
  const SwipeToExecute({super.key});

  @override
  State<SwipeToExecute> createState() => _SwipeToExecuteState();
}

class _SwipeToExecuteState extends State<SwipeToExecute> {
  double _dragPosition = 0.0;
  bool _isDragging = false;
  bool _isLoading = false;

  final _thumbWidth = 56.0;
  final _totalHeight = 52.5;
  final _verticalMargin = 4.75;
  final _horizontalMargin = 5.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxDragDistance =
            constraints.maxWidth - _thumbWidth - (_horizontalMargin * 2);
        return _isLoading
            ? Container(
                width: _totalHeight,
                height: _totalHeight,
                padding: .all(8),
                decoration: BoxDecoration(
                  color: colors.surfaceContainer,
                  borderRadius: .circular(_totalHeight),
                ),
                child: CircularProgressIndicator(color: colors.primary),
              )
            : Container(
                width: .infinity,
                height: _totalHeight,
                decoration: BoxDecoration(
                  borderRadius: .circular(15),
                  color: colors.surfaceContainer,
                  border: .all(color: colors.primary.withValues(alpha: 0.2)),
                ),
                child: Stack(
                  alignment: .centerLeft,
                  children: [
                    Center(
                      child: Text(
                        'SWIPE TO EXECUTE',
                        style: TextStyle(
                          height: 1.33,
                          fontSize: 11.25,
                          fontWeight: .w600,
                          letterSpacing: 2.25,
                          color: colors.primary.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    AnimatedPositioned(
                      curve: Curves.easeOutBack,
                      left: _horizontalMargin + _dragPosition,
                      duration: Duration(milliseconds: _isDragging ? 0 : 300),
                      child: GestureDetector(
                        onHorizontalDragStart: (details) {
                          if (_isLoading) return;
                          setState(() => _isDragging = true);
                        },
                        onHorizontalDragUpdate: (details) {
                          if (_isLoading) return;
                          setState(() {
                            _dragPosition += details.delta.dx;
                            _dragPosition = _dragPosition.clamp(
                              0,
                              maxDragDistance,
                            );
                          });
                        },
                        onHorizontalDragEnd: (details) {
                          setState(() {
                            _isDragging = false;

                            if (_dragPosition >= maxDragDistance * 0.8) {
                              _dragPosition = maxDragDistance;
                              _isLoading = true;

                              // TODO: Place order with broker
                              Future.delayed(
                                Duration(seconds: 2),
                                () => setState(() {
                                  _dragPosition = 0;
                                  _isLoading = false;
                                }),
                              );
                            } else {
                              _dragPosition = 0;
                            }
                          });
                        },
                        child: Container(
                          width: _thumbWidth,
                          height: _totalHeight - (_verticalMargin * 2),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: .circular(9.63),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.arrow_right_alt,
                              size: 28,
                              color: colors.surface,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
      },
    );
  }
}
