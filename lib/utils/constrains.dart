class Constrains {
  // Machine image size
  static const double mImgSize = 56.0;
  // Space below image: status bar (3) + gap (2) + label text (~13) = 18
  static const double mLabelArea = 18.0;
  // Total machine widget height
  static const double mTotalH = mImgSize + mLabelArea; // 74
  // Horizontal margin per side
  static const double mMargH = 4.0;
  // Bay padding
  static const double machineRowPadH = 8.0;
  static const double machineRowPadV = 8.0;
  // bayH = _mTotalH + 2*_bayPadV = 90
  static const double machineRowH = mTotalH + 2 * machineRowPadV;
  // leftColW = 4 × (_mImgSize + 2*_mMargH) + 2*_bayPadH = 272
  static const double leftColW = 4 * (mImgSize + 2 * mMargH) + 2 * machineRowPadH;
  // Corridor sizes
  static const double hCorH = 28.0;
  static const double vCorW = 44.0;
}
