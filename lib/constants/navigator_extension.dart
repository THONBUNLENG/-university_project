import 'package:flutter/material.dart';

/// Global navigator and context helper
abstract class Go {
  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  /// Pass this key to MaterialApp.navigatorKey
  static GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  /// Access context anywhere
  static BuildContext get context => _navigatorKey.currentContext!;

  /// Navigate to a new page
  static Future<T?> to<T extends Object?>(
    Widget page, {
    bool allowSnapshotting = true,
    bool fullscreenDialog = false,
    bool maintainState = true,
    RouteSettings? settings,
  }) async {
    return navigatorKey.currentState?.push<T>(
      MaterialPageRoute(
        builder: (_) => page,
        allowSnapshotting: allowSnapshotting,
        fullscreenDialog: fullscreenDialog,
        maintainState: maintainState,
        settings: settings,
      ),
    );
  }

  /// Replace current page with a new page
  static Future<T?> toReplace<T extends Object?, TO extends Object?>(
    Widget page, {
    bool allowSnapshotting = true,
    bool fullscreenDialog = false,
    bool maintainState = true,
    RouteSettings? settings,
  }) async {
    return navigatorKey.currentState?.pushReplacement<T, TO>(
      MaterialPageRoute(
        builder: (_) => page,
        allowSnapshotting: allowSnapshotting,
        fullscreenDialog: fullscreenDialog,
        maintainState: maintainState,
        settings: settings,
      ),
    );
  }

  /// Push a page and remove previous pages until predicate returns true
  static Future<T?> toRemoveUntil<T extends Object?>(
    Widget page, {
    bool allowSnapshotting = true,
    bool fullscreenDialog = false,
    bool maintainState = true,
    RouteSettings? settings,
    bool Function(Route<dynamic>)? predicate,
  }) async {
    predicate ??= (_) => false;
    return navigatorKey.currentState?.pushAndRemoveUntil<T>(
      MaterialPageRoute(
        builder: (_) => page,
        allowSnapshotting: allowSnapshotting,
        fullscreenDialog: fullscreenDialog,
        maintainState: maintainState,
        settings: settings,
      ),
      predicate,
    );
  }

  /// Pop previous page and navigate to a new page
  static Future<void> backAndTo(Widget page) async {
    back();
    to(page);
  }

  /// Pop multiple times
  static Future<void> multiBack([int numOfBacks = 1]) async {
    for (var i = 0; i < numOfBacks; i++) {
      navigatorKey.currentState?.pop();
    }
  }

  /// Pop current page
  static Future<void> back<T extends Object?>([T? result]) async {
    return navigatorKey.currentState?.pop(result);
  }
}

/// Global context-based helpers for dialogs, snackbars, bottom sheets
abstract class GoMessenger {
  static Future<T?> dialog<T>(
    Widget content, {
    bool barrierDismissible = true,
    Color? barrierColor,
    String? barrierLabel,
    bool useSafeArea = true,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    Offset? anchorPoint,
    TraversalEdgeBehavior? traversalEdgeBehavior,
  }) {
    return showDialog<T>(
      context: Go.context,
      builder: (_) => content,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel: barrierLabel,
      useSafeArea: useSafeArea,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      anchorPoint: anchorPoint,
      traversalEdgeBehavior: traversalEdgeBehavior,
    );
  }

  static Future<T?> bottomSheet<T>(
    Widget content, {
    Color? backgroundColor,
    String? barrierLabel,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    bool isScrollControlled = false,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    bool? showDragHandle,
    bool useSafeArea = false,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
  }) {
    return showModalBottomSheet<T>(
      context: Go.context,
      builder: (_) => content,
      backgroundColor: backgroundColor,
      barrierLabel: barrierLabel,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
    );
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> snackBar(
    SnackBar snackBar, {
    AnimationStyle? snackBarAnimationStyle,
  }) {
    return ScaffoldMessenger.of(
      Go.context,
    ).showSnackBar(snackBar, snackBarAnimationStyle: snackBarAnimationStyle);
  }

  static ScaffoldFeatureController<MaterialBanner, MaterialBannerClosedReason>
  materialBanner(MaterialBanner materialBanner) {
    return ScaffoldMessenger.of(Go.context).showMaterialBanner(materialBanner);
  }
}

/// Global context utilities without passing BuildContext
abstract class GofContext {
  static ThemeData get theme => Theme.of(Go.context);

  static MediaQueryData get mediaQuery => MediaQuery.of(Go.context);

  static double get mediaQueryWidth => MediaQuery.of(Go.context).size.width;

  static double get mediaQueryHeight => MediaQuery.of(Go.context).size.height;

  static FocusNode get focus => Focus.of(Go.context);

  static FocusNode get focusScope => FocusScope.of(Go.context);

  static AssetBundle get defaultAssetBundle =>
      DefaultAssetBundle.of(Go.context);

  static MaterialLocalizations get materialLocalizations =>
      MaterialLocalizations.of(Go.context);

  static ScaffoldState get scaffold => Scaffold.of(Go.context);

  static ScaffoldMessengerState get scaffoldMessenger =>
      ScaffoldMessenger.of(Go.context);

  static NavigatorState get navigator => Navigator.of(Go.context);

  static void get dismissKeyboard =>
      FocusManager.instance.primaryFocus?.unfocus();
}
