import 'dart:developer';

import 'package:structure/utils/basic_exports.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart' as sf;

class SliderWidget extends StatefulWidget {
  final double startVal;
  final double endVal;
  final double startPoint;
  final double endPoint;
  const SliderWidget({
    Key? key,
    required this.startVal,
    required this.endVal,
    required this.startPoint,
    required this.endPoint,
  }) : super(key: key);

  @override
  State<SliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<SliderWidget> {
  late final ValueNotifier<sf.SfRangeValues> _rangeValuesNotifier;

  @override
  void initState() {
    super.initState();
    _rangeValuesNotifier = ValueNotifier(
      sf.SfRangeValues(widget.startPoint, widget.endPoint),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<sf.SfRangeValues>(
      valueListenable: _rangeValuesNotifier,
      builder: (context, rangeValues, child) {
        return sf.SfRangeSlider(
          activeColor: context.onPrimary,
          inactiveColor: context.onPrimary.withOpacity(0.5),
          min: widget.startVal,
          max: widget.endVal,
          tickShape: const sf.SfTickShape(),
          tooltipShape: const sf.SfRectangularTooltipShape(),
          trackShape: const sf.SfTrackShape(),
          thumbShape: const sf.SfThumbShape(),
          dividerShape: const sf.SfDividerShape(),
          overlayShape: const sf.SfOverlayShape(),
          minorTickShape: const sf.SfTickShape(),
          shouldAlwaysShowTooltip: true,

          dragMode: sf.SliderDragMode.onThumb,
          labelPlacement: sf.LabelPlacement.onTicks,
          showDividers: true,
          // endThumbIcon: Image.asset(AppAssets.icon.thumbIcon),
          // startThumbIcon: Image.asset(AppAssets.icon.thumbIcon),
          values: rangeValues,
          showTicks: true,

          edgeLabelPlacement: sf.EdgeLabelPlacement.auto,
          enableTooltip: true,
          minorTicksPerInterval: 0,
          onChanged: (sf.SfRangeValues values) {
            _rangeValuesNotifier.value = values;
            log(values.toString());
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _rangeValuesNotifier.dispose();
    super.dispose();
  }
}
