class AnimationModel {
  final bool isForward;
  final bool showNavigationBar; //Animated
  final bool showBoxListTransactions;
  final bool showListTransactions;
  final double transitionOffsetY;
  final bool showCounter;
  final bool showAd;
  final bool showAdText;
  final bool showAdIcon;
  final bool showMainOperations;
  final bool showPerfil;

  AnimationModel({
    this.isForward = false,
    this.showNavigationBar = false,
    this.showBoxListTransactions = false,
    this.showListTransactions = false,
    this.showCounter = false,
    this.transitionOffsetY = 0,
    this.showAd = false,
    this.showAdText = false,
    this.showAdIcon = false,
    this.showMainOperations = false,
    this.showPerfil = false,
  });

  AnimationModel copyWith({
    bool? isForward,
    bool? showNavigationBar,
    bool? showBoxListTransactions,
    bool? showListTransactions,
    bool? showCounter,
    bool? showAd,
    bool? showAdText,
    bool? showAdIcon,
    bool? showMainOperations,
    bool? showPerfil,
  }) {
    return AnimationModel(
      isForward: isForward ?? this.isForward,
      showNavigationBar: showNavigationBar ?? this.showNavigationBar,
      showBoxListTransactions:
          showBoxListTransactions ?? this.showBoxListTransactions,
      showListTransactions: showListTransactions ?? this.showListTransactions,
      showCounter: showCounter ?? this.showCounter,
      showAd: showAd ?? this.showAd,
      showAdText: showAdText ?? this.showAdText,
      showAdIcon: showAdIcon ?? this.showAdIcon,
      showMainOperations: showMainOperations ?? this.showMainOperations,
      showPerfil: showPerfil ?? this.showPerfil,
    );
  }
}
