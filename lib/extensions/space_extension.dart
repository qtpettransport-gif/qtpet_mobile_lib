import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension SP on num {
  SizedBox toSpace({
    bool vertical = true,
    bool horizontal = true,
  }) {
    return SizedBox(
      height: vertical ? h : null,
      width: horizontal ? w : null,
    );
  }
}
