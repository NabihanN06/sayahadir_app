// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .env
final class _Env {
  static const List<int> _enviedkeycloudName = <int>[
    855575761,
    3871054516,
    1867986413,
    3128040393,
    2198910029,
    2897409722,
    2185204714,
    2013953209,
    553191283,
  ];

  static const List<int> _envieddatacloudName = <int>[
    855575733,
    3871054555,
    1867986394,
    3128040376,
    2198910069,
    2897409672,
    2185204698,
    2013953165,
    553191198,
  ];

  static final String cloudName = String.fromCharCodes(
    List<int>.generate(
      _envieddatacloudName.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatacloudName[i] ^ _enviedkeycloudName[i]),
  );

  static const List<int> _enviedkeyuploadPreset = <int>[
    2101487829,
    3176803265,
    2763709149,
    1843400494,
    2178475633,
    3536994897,
    347836833,
    1807534421,
    3409348003,
  ];

  static const List<int> _envieddatauploadPreset = <int>[
    2101487782,
    3176803232,
    2763709092,
    1843400527,
    2178475545,
    3536994864,
    347836869,
    1807534396,
    3409348049,
  ];

  static final String uploadPreset = String.fromCharCodes(
    List<int>.generate(
      _envieddatauploadPreset.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatauploadPreset[i] ^ _enviedkeyuploadPreset[i]),
  );
}
