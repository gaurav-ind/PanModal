//
//  PanModalPresentable+Defaults.swift
//  PanModal
//
//  Copyright © 2018 Tiny Speck, Inc. All rights reserved.
//

#if os(iOS)
import UIKit

/**
 Default values for the PanModalPresentable.
 */
public extension PanModalPresentable where Self: UIViewController {

    var topOffset: CGFloat {
        var offset = topLayoutOffset + 21.0
        
        // Add space for close button if enabled
        if closeButtonConfig.isEnabled {
            offset += closeButtonConfig.size.height + closeButtonConfig.distanceFromPresentedView
        }
        
        return offset
    }

    var shortFormHeight: PanModalHeight {
        return longFormHeight
    }

    var longFormHeight: PanModalHeight {

        guard let scrollView = panScrollable
            else { return .maxHeight }

        // called once during presentation and stored
        scrollView.layoutIfNeeded()
        return .contentHeight(scrollView.contentSize.height)
    }

    var cornerRadius: CGFloat {
        return 8.0
    }

    var springDamping: CGFloat {
        return 0.8
    }

    var transitionDuration: Double {
        return PanModalAnimator.Constants.defaultTransitionDuration
    }

    var transitionAnimationOptions: UIView.AnimationOptions {
        return [.curveEaseInOut, .allowUserInteraction, .beginFromCurrentState]
    }

    var panModalBackgroundColor: UIColor {
        return UIColor.black.withAlphaComponent(0.7)
    }

    var dragIndicatorBackgroundColor: UIColor {
        return UIColor.lightGray
    }

    var scrollIndicatorInsets: UIEdgeInsets {
        let top = shouldRoundTopCorners ? cornerRadius : 0
        return UIEdgeInsets(top: CGFloat(top), left: 0, bottom: bottomLayoutOffset, right: 0)
    }

    var anchorModalToLongForm: Bool {
        return true
    }

    var allowsExtendedPanScrolling: Bool {

        guard let scrollView = panScrollable
            else { return false }

        scrollView.layoutIfNeeded()
        return scrollView.contentSize.height > (scrollView.frame.height - bottomLayoutOffset)
    }

    var allowsDragToDismiss: Bool {
        return true
    }

    var allowsTapToDismiss: Bool {
        return true
    }

    var isUserInteractionEnabled: Bool {
        return true
    }

    var isHapticFeedbackEnabled: Bool {
        return true
    }

    var shouldRoundTopCorners: Bool {
        return isPanModalPresented
    }

    var showDragIndicator: Bool {
        return shouldRoundTopCorners
    }

    var panModalWidthRatio: CGFloat {
        return PanModalDefaults.widthRatio(self)
    }

    var closeButtonConfig: CloseButtonConfig {
        return .default
    }

    func shouldRespond(to panModalGestureRecognizer: UIPanGestureRecognizer) -> Bool {
        return true
    }

    func willRespond(to panModalGestureRecognizer: UIPanGestureRecognizer) {

    }

    func shouldTransition(to state: PanModalPresentationController.PresentationState) -> Bool {
        return true
    }

    func shouldPrioritize(panModalGestureRecognizer: UIPanGestureRecognizer) -> Bool {
        return false
    }

    func willTransition(to state: PanModalPresentationController.PresentationState) {

    }

    func panModalWillDismiss() {

    }

    func panModalDidDismiss() {

    }
}

/**
 App-wide defaults for presentables that don't override the matching property.
 */
public enum PanModalDefaults {
    /// Width ratio for presentables that don't override `panModalWidthRatio`. Re-read on every
    /// layout pass, so it can follow the current traits (e.g. a foldable switching screens).
    /// Default: half width, centred, on iPad; full width elsewhere.
    public static var widthRatio: (UIViewController) -> CGFloat = { _ in
        UIDevice.current.userInterfaceIdiom == .pad ? 0.5 : 1.0
    }

    /// Whether presenting calls `beginAppearanceTransition`/`endAppearanceTransition` on the
    /// presenting controller (its viewWillDisappear/viewDidDisappear, and the appear pair on
    /// dismissal). Receives the presenting controller; read once per presentation. Default true.
    /// While a controller is in that "disappeared" state UIKit stops delivering safe-area updates
    /// to it, so a size or trait change with a sheet open (rotation, a foldable switching screens)
    /// leaves the page behind with stale insets until dismissal. UIKit's own non-fullscreen styles
    /// (sheets, overFullScreen) don't make these calls; returning false matches them.
    public static var callsPresenterAppearanceTransitions: (UIViewController) -> Bool = { _ in true }
}
#endif
