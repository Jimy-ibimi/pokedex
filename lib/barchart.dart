import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class BarChartSample7 extends StatefulWidget {
  const BarChartSample7({super.key});

  final shadowColor = const Color(0xFFCCCCCC);

  @override
  State<BarChartSample7> createState() => _BarChartSample7State();
}

class _BarChartSample7State extends State<BarChartSample7> {
  BarChartGroupData generateBarGroup(
    int x,
    Color color,
    double value,
    double shadowValue,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(toY: value, color: color, width: 6),
        BarChartRodData(toY: shadowValue, color: widget.shadowColor, width: 6),
      ],
      showingTooltipIndicators: touchedGroupIndex == x ? [0] : [],
    );
  }

  int touchedGroupIndex = -1;

  int rotationTurns = 1;

  @override
  Widget build(BuildContext context) {
    final pokemon = Provider.of<ProviderPokemon>(
      context,
    ).les_pokemons[Provider.of<ProviderPokemon>(context).indexpokemon];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Container()),
              Text(
                'Statistiques De Base',
                style: TextStyle(
                  color: Color(pokemon['color'].hashCode).withOpacity(1.0),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Tooltip(
                    message: 'Rotate the chart 90 degrees (cw)',
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          rotationTurns += 1;
                        });
                      },
                      icon: RotatedBox(
                        quarterTurns: rotationTurns - 1,
                        child: const Icon(Icons.rotate_90_degrees_cw),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          AspectRatio(
            aspectRatio: 1.4,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceBetween,
                rotationQuarterTurns: rotationTurns,
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  leftTitles: const AxisTitles(
                    drawBelowEverything: true,
                    sideTitles: SideTitles(showTitles: false, reservedSize: 30),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 36,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        final nomcapacite = pokemon['stats'][index]['name'];
                        return SideTitleWidget(
                          meta: meta,
                          child: _IconWidget(
                            color: Color(
                              pokemon['color'].hashCode,
                            ).withOpacity(1.0),
                            isSelected: touchedGroupIndex == index,
                            namestat: nomcapacite,
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(),
                  topTitles: const AxisTitles(),
                ),
                gridData: FlGridData(
                  show: false,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Color(pokemon['color'].hashCode).withOpacity(1.0),
                    strokeWidth: 1,
                  ),
                ),
                barGroups: pokemon['stats']
                    .asMap()
                    .entries
                    .map((e) {
                      print("la valeur est : ${e.value}");
                      final index = e.key;
                      final data = e.value;
                      return generateBarGroup(
                        index,
                        Color(pokemon['color'].hashCode).withOpacity(1.0),

                        data['base_stat'].toDouble() /
                            10, // Utilise 'value' à la place de data.value
                        0.0, // Utilise 'value' à la place de data.value
                      );
                    })
                    .toList()
                    .cast<BarChartGroupData>(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconWidget extends ImplicitlyAnimatedWidget {
  const _IconWidget({
    required this.color,
    required this.isSelected,
    required this.namestat,
  }) : super(duration: const Duration(milliseconds: 300));
  final Color color;
  final bool isSelected;
  final String namestat;

  @override
  ImplicitlyAnimatedWidgetState<ImplicitlyAnimatedWidget> createState() =>
      _IconWidgetState(namestat: namestat);
}

class _IconWidgetState extends AnimatedWidgetBaseState<_IconWidget> {
  _IconWidgetState({required this.namestat}) : super();
  final String namestat;
  Tween<double>? _rotationTween;

  @override
  Widget build(BuildContext context) {
    final rotation = math.pi * 4 * _rotationTween!.evaluate(animation);
    final scale = 1 + _rotationTween!.evaluate(animation) * 0.5;

    return Transform(
      transform: Matrix4.rotationZ(
        rotation,
      ).scaledByDouble(scale, scale, scale, 1.0),
      origin: const Offset(14, 14),
      child: Text(
        namestat.length > 4 ? namestat.substring(0, 4) : namestat,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _rotationTween =
        visitor(
              _rotationTween,
              widget.isSelected ? 1.0 : 0.0,
              (dynamic value) => Tween<double>(
                begin: value as double,
                end: widget.isSelected ? 1.0 : 0.0,
              ),
            )
            as Tween<double>?;
  }
}
