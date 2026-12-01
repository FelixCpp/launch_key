import Cocoa

/// Das Fenster hinter dem Menüleisten-Symbol: rahmenlos, abgerundet und über allen anderen
/// Fenstern. Als `NSPanel` darf es Tastatureingaben annehmen, ohne ein reguläres Fenster
/// (und damit einen Dock-Eintrag) zu sein.
final class SummonPanel: NSPanel {
  /// Angelehnt an die System-Popover der Menüleiste.
  private static let cornerRadius: CGFloat = 12.0

  /// Wird gerufen, wenn der Nutzer Escape drückt. Flutter gibt die Taste an die
  /// Responder-Chain weiter, wenn Dart sie nicht selbst verarbeitet.
  var onCancel: (() -> Void)?

  init(contentViewController: NSViewController, size: NSSize) {
    super.init(
      contentRect: NSRect(origin: .zero, size: size),
      styleMask: [.borderless, .nonactivatingPanel],
      backing: .buffered,
      defer: false)

    isFloatingPanel = true
    // Über normalen Fenstern, aber unter Menüs: Das Panel gehört optisch zur Menüleiste.
    level = .popUpMenu
    // Ausgeblendet wird bewusst im `MenuBarController`, damit Dart davon erfährt und
    // offene Systemdialoge (Dateiauswahl) das Panel nicht wegreißen.
    hidesOnDeactivate = false
    isReleasedWhenClosed = false
    isMovable = false
    isOpaque = false
    backgroundColor = .clear
    hasShadow = true
    // Auf jedem Space erreichbar, ohne den Space zu wechseln.
    collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
    animationBehavior = .utilityWindow

    self.contentViewController = RoundedContainerViewController(
      child: contentViewController,
      size: size,
      cornerRadius: Self.cornerRadius)
    // `contentViewController` richtet das Fenster nach dem View aus; ohne diese Zeile
    // bliebe das rahmenlose Panel auf der Größe des (noch leeren) Containers stehen.
    setContentSize(size)
  }

  /// Rahmenlose Fenster können standardmäßig nicht Key-Window werden – ohne das hier
  /// bekämen Textfelder in Flutter keine Eingaben.
  override var canBecomeKey: Bool {
    return true
  }

  override func cancelOperation(_ sender: Any?) {
    onCancel?()
  }
}

/// Klammert den Flutter-View in eine Ebene mit abgerundeten Ecken. Der Metal-Layer von
/// Flutter lässt sich nicht selbst runden, wohl aber von einem Eltern-Layer beschneiden.
private final class RoundedContainerViewController: NSViewController {
  private let child: NSViewController
  private let size: NSSize
  private let cornerRadius: CGFloat

  init(child: NSViewController, size: NSSize, cornerRadius: CGFloat) {
    self.child = child
    self.size = size
    self.cornerRadius = cornerRadius
    super.init(nibName: nil, bundle: nil)
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) {
    fatalError("init(coder:) wird nicht verwendet")
  }

  override func loadView() {
    let container = NSView(frame: NSRect(origin: .zero, size: size))
    container.wantsLayer = true
    container.layer?.cornerRadius = cornerRadius
    container.layer?.cornerCurve = .continuous
    container.layer?.masksToBounds = true
    view = container
  }

  override func viewDidLoad() {
    super.viewDidLoad()

    addChild(child)
    let childView = child.view
    childView.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(childView)
    NSLayoutConstraint.activate([
      childView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
      childView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
      childView.topAnchor.constraint(equalTo: view.topAnchor),
      childView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
    ])
  }
}
