
import 'package:flutter/material.dart';

@immutable
abstract class LayoutState {}

class LayoutInitial extends LayoutState {}

class ChangeIndex extends LayoutState {}

class LayoutLoading extends LayoutState {}

class LayoutSuccess extends LayoutState {}

class LayoutError extends LayoutState {
  final String error;

  LayoutError(this.error);
}

class ThemeSuccess extends LayoutState {}
class ChangeThemeSuccess extends LayoutState {}
class updateLangSuccess extends LayoutState {}

class ChangeThemeDarkSuccess extends LayoutState {
  final ThemeMode themeMode;

  ChangeThemeDarkSuccess(this.themeMode);

}

class ThemeDarkSuccess extends LayoutState {
  final ThemeMode themeMode;
  ThemeDarkSuccess(this.themeMode);
}
