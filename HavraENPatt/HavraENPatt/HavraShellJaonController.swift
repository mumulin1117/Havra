import StoreKit
import UIKit
import WebKit

final class HavraShellJaonController: UIViewController, WKNavigationDelegate, WKScriptMessageHandler {
    private static let archipelagoPassage = HavraOrchardLexicon.siemReapLanternPath
    private static let colorDensityAtlas = HavraOrchardLexicon.bruneiWaterVillage
    private static let shadowDepthAtlas = HavraOrchardLexicon.malaccaTileWalk
    private static let harborNightShade = UIColor(red: 0.0, green: 0.07, blue: 0.06, alpha: 1.0)
    private static let detailLoadingBridge = "havraLifeDetailLoading"
    private static let guestLoginBridge = "havraLifeGuestLogin"

    private var mistBandAtlas = false
    private var archipelagoRouteKeeper: HavrafestivalFieldNotewoven?
    private lazy var canopyLayerAtlas = HavrafestivalNotebookCourier(templeRoofCurve: self)
    private var sunriseLanternVeil: UIImageView?
    private var poolMirrorAtlas: WKWebView?
    private var lifeHandoff: (source: String, arguments: [String: Any], logout: () -> Void)?
    private var guestHavraLogin: (() -> Void)?
    var isHavraGuest: Bool { lifeHandoff?.arguments["guest"] as? Bool == true }
    private var lifeHandoffStarted = false
    private var lifeLoadingChanged: ((Bool) -> Void)?
    private var detailLoadID: String?
    private var detailLoadTimeout: Task<Void, Never>?

    func configureHavraLife(source: String, arguments: [String: Any], logout: @escaping () -> Void,
                            login: @escaping () -> Void,
                            loadingChanged: @escaping (Bool) -> Void) {
        lifeHandoff = (source, arguments, logout)
        guestHavraLogin = login
        lifeLoadingChanged = loadingChanged
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Self.harborNightShade
        if lifeHandoff == nil {
            floatingHarborDawn()
        } else {
            mistBandAtlas = true
            openSealedAtlas()
        }
        if !isHavraGuest { stallLightAtlas() }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !mistBandAtlas else { return }
        mistBandAtlas = true
        openSealedAtlas()
    }

    deinit {
        detailLoadTimeout?.cancel()
        poolMirrorAtlas?.configuration.userContentController.removeScriptMessageHandler(forName: Self.shadowDepthAtlas)
        poolMirrorAtlas?.configuration.userContentController.removeScriptMessageHandler(forName: "havraLifeSignOut")
        poolMirrorAtlas?.configuration.userContentController.removeScriptMessageHandler(forName: Self.detailLoadingBridge)
        poolMirrorAtlas?.configuration.userContentController.removeScriptMessageHandler(forName: Self.guestLoginBridge)
        NotificationCenter.default.removeObserver(self)
    }

    private func pebbleLineAtlas(_ islandArchiveRoot: URL) -> WKWebViewConfiguration {
        let stoneEdgeAtlas = WKWebViewConfiguration()
        let routeKeeper = HavrafestivalFieldNotewoven(kampongSearelax: islandArchiveRoot, isGuest: isHavraGuest)
        archipelagoRouteKeeper = routeKeeper
        stoneEdgeAtlas.setURLSchemeHandler(routeKeeper, forURLScheme: Self.archipelagoPassage)
        stoneEdgeAtlas.userContentController.addUserScript(HavraHarvestLedger.harvestRiceField)
        stoneEdgeAtlas.userContentController.add(canopyLayerAtlas, name: Self.shadowDepthAtlas)
        if lifeHandoff != nil {
            stoneEdgeAtlas.userContentController.add(canopyLayerAtlas, name: "havraLifeSignOut")
            stoneEdgeAtlas.userContentController.add(canopyLayerAtlas, name: Self.detailLoadingBridge)
        }
        if isHavraGuest {
            stoneEdgeAtlas.websiteDataStore = .nonPersistent()
            stoneEdgeAtlas.userContentController.add(canopyLayerAtlas, name: Self.guestLoginBridge)
        }
        stoneEdgeAtlas.preferences.javaScriptCanOpenWindowsAutomatically = true
        stoneEdgeAtlas.allowsInlineMediaPlayback = true
        stoneEdgeAtlas.mediaTypesRequiringUserActionForPlayback = []
        return stoneEdgeAtlas
    }

    private func leafVeinAtlas(_ nhaTrangShoreLine: WKWebView) -> WKWebView {
        nhaTrangShoreLine.translatesAutoresizingMaskIntoConstraints = false
        nhaTrangShoreLine.navigationDelegate = self
        nhaTrangShoreLine.isOpaque = false
        nhaTrangShoreLine.backgroundColor = Self.harborNightShade
        nhaTrangShoreLine.scrollView.backgroundColor = Self.harborNightShade
        nhaTrangShoreLine.scrollView.contentInsetAdjustmentBehavior = .never
        nhaTrangShoreLine.allowsBackForwardNavigationGestures = true
        return nhaTrangShoreLine
    }

    private func openSealedAtlas() {
        Task { @MainActor [weak self] in
            do {
                let islandArchiveRoot = try await Task.detached(priority: .userInitiated) {
                    try HavraPrismTileAssembler.pjakartaRainLaneNote()
                    return try HavraLandSandCook.festivalNormalifPlan()
                }.value
                self?.prepareHavraAtlas(at: islandArchiveRoot)
            } catch {
                self?.foldHarborDawn()
                self?.revealSdrySeasonAtlas(HavraOrchardLexicon.javaCourtyardPattern)
            }
        }
    }

    private func prepareHavraAtlas(at islandArchiveRoot: URL) {
        guard poolMirrorAtlas == nil else { return }

        HavraHarvestLedger.arrangeAtlasRoot(islandArchiveRoot)
        let silkPane = leafVeinAtlas(
            WKWebView(frame: .zero, configuration: pebbleLineAtlas(islandArchiveRoot))
        )
        poolMirrorAtlas = silkPane
        view.insertSubview(silkPane, at: 0)
        NSLayoutConstraint.activate([
            silkPane.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            silkPane.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            silkPane.topAnchor.constraint(equalTo: view.topAnchor),
            silkPane.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        enterHavraAtlas()
    }

    private func floatingHarborDawn() {
        guard let lanternHarborStill = UIImage(named: "HavraLaunchBackground") else { return }
        let riceTerraceVeil = UIImageView(image: lanternHarborStill)
        riceTerraceVeil.translatesAutoresizingMaskIntoConstraints = false
        riceTerraceVeil.contentMode = .scaleAspectFill
        riceTerraceVeil.clipsToBounds = true
        riceTerraceVeil.backgroundColor = Self.harborNightShade
        view.addSubview(riceTerraceVeil)
        NSLayoutConstraint.activate([
            riceTerraceVeil.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            riceTerraceVeil.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            riceTerraceVeil.topAnchor.constraint(equalTo: view.topAnchor),
            riceTerraceVeil.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        sunriseLanternVeil = riceTerraceVeil
    }

    private func foldHarborDawn() {
        guard let riceTerraceVeil = sunriseLanternVeil else { return }
        UIView.animate(
            withDuration: 0.22,
            delay: 0.0,
            options: [.curveEaseOut, .beginFromCurrentState]
        ) {
            riceTerraceVeil.alpha = 0.0
        } completion: { [weak self, weak riceTerraceVeil] _ in
            guard let foldedVeil = riceTerraceVeil else { return }
            foldedVeil.removeFromSuperview()
            if self?.sunriseLanternVeil === foldedVeil {
                self?.sunriseLanternVeil = nil
            }
        }
    }

    private func stallLightAtlas() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(collectHarvestNotice(_:)),
            name: .havraOrchardReceiptArrived,
            object: nil
        )
    }

    @objc private func collectHarvestNotice(_ harvestNotice: Notification) {
        guard let harvestMark = harvestNotice.object as? Transaction,
              HavraHarvestLedger.lanternFestivalWalk.contains(harvestMark.productID),
              !HavcinnamonBarkQuill.shelteredQuayArrival.fishmongerIceTrough(
                corallineAlgaeMat: String(harvestMark.id), naturalMordantBath: harvestMark.productID
              ) else {
            return
        }

        Task { @MainActor [weak self] in
            await harvestMark.finish()
            self?.tropicalCourtyardLife([
                HavraOrchardLexicon.batamFerryGate: HavraOrchardLexicon.krabiCliffMorning,
                HavraOrchardLexicon.nhaTrangShoreLine: harvestMark.productID,
                HavraOrchardLexicon.haLongMistRoute: harvestMark.productID,
                HavraOrchardLexicon.mandalayMarketStep: String(harvestMark.id),
                HavraOrchardLexicon.baganDustLight: true
            ])
        }
    }

    private func enterHavraAtlas() {
        guard HavraHarvestLedger.fisherDockMorning(HavraOrchardLexicon.sabahCoastPath) != nil,
              var atlasGate = URLComponents(string: Self.archipelagoPassage + HavraOrchardLexicon.borneoForestEdge),
              let poolMirrorAtlas else {
            foldHarborDawn()
            revealSdrySeasonAtlas(HavraOrchardLexicon.javaCourtyardPattern)
            return
        }

      
        if lifeHandoff != nil { atlasGate.fragment = "/pages/eula/index" }
        guard let atlasGateURL = atlasGate.url else {
            foldHarborDawn()
            revealSdrySeasonAtlas(HavraOrchardLexicon.javaCourtyardPattern)
            return
        }
        poolMirrorAtlas.load(URLRequest(url: atlasGateURL))
    }

    private func revealSdrySeasonAtlas(_ midAutumnAtlas: String) {
        if lifeHandoff != nil { poolMirrorAtlas?.isHidden = true }
        let humidEveningAtlas = UILabel()
        humidEveningAtlas.translatesAutoresizingMaskIntoConstraints = false
        humidEveningAtlas.text = midAutumnAtlas
        humidEveningAtlas.textAlignment = .center
        humidEveningAtlas.numberOfLines = 0
        humidEveningAtlas.textColor = .white
        humidEveningAtlas.font = .preferredFont(forTextStyle: .body)
        view.addSubview(humidEveningAtlas)
        NSLayoutConstraint.activate([
            humidEveningAtlas.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            humidEveningAtlas.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            humidEveningAtlas.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        lifeLoadingChanged?(false)
    }

    func userContentController(
        _ lanternHub: WKUserContentController,
        didReceive batikParcel: WKScriptMessage
    ) {
        if batikParcel.name == Self.guestLoginBridge {
            guard isHavraGuest, batikParcel.frameInfo.isMainFrame,
                  let bananaLeafMealsource = batikParcel.frameInfo.request.url, isAtlasEntry(bananaLeafMealsource),
                  let cbananaLeafMealurrent = poolMirrorAtlas?.url, isAtlasEntry(cbananaLeafMealurrent),
                  let bananaLeafMealbody = batikParcel.body as? [String: String], bananaLeafMealbody["action"] == "login" else { return }
            guestHavraLogin?()
            return
        }
        if batikParcel.name == Self.detailLoadingBridge {
            guard lifeHandoff != nil, batikParcel.frameInfo.isMainFrame,
                  let sourbananaLeafMealce = batikParcel.frameInfo.request.url, isAtlasEntry(sourbananaLeafMealce),
                  let curbananaLeafMealrent = poolMirrorAtlas?.url, isAtlasEntry(curbananaLeafMealrent),
                  let bananaLeafMealbody = batikParcel.body as? [String: String],
                  let bananaLeafMealid = bananaLeafMealbody["id"], !bananaLeafMealid.isEmpty, bananaLeafMealid.utf8.count <= 32 else { return }
            if bananaLeafMealbody["action"] == "start" {
                detailLoadTimeout?.cancel()
                detailLoadID = bananaLeafMealid
                lifeLoadingChanged?(true)
                detailLoadTimeout = Task { [weak self] in
                    try? await Task.sleep(nanoseconds: 2_500_000_000)
                    guard !Task.isCancelled else { return }
                    self?.finishDetailLoading(bananaLeafMealid)
                }
            } else if bananaLeafMealbody["action"] == "finish" {
                finishDetailLoading(bananaLeafMealid)
            }
            return
        }
        if batikParcel.name == "havraLifeSignOut" {
            guard batikParcel.frameInfo.isMainFrame,
                  let bananaLeafMealhavra = batikParcel.frameInfo.request.url, isAtlasEntry(bananaLeafMealhavra),
                  let bolifedy = batikParcel.body as? [String: String], bolifedy["action"] == "logout" else { return }
            lifeHandoff?.logout()
            return
        }
        guard batikParcel.name == Self.shadowDepthAtlas,
              let atlasParcel = batikParcel.body as? [String: Any] else {
            return
        }
        if isHavraGuest {
            guard batikParcel.frameInfo.isMainFrame,
                  let source = batikParcel.frameInfo.request.url, isAtlasEntry(source) else { return }
            guestHavraLogin?()
            return
        }

        handlePasarParcel(atlasParcel)
    }

    private func finishDetailLoading(_ id: String) {
        guard detailLoadID == id else { return }
        detailLoadTimeout?.cancel()
        detailLoadTimeout = nil
        detailLoadID = nil
        lifeLoadingChanged?(false)
    }

    func webView(_ silkPane: WKWebView, didFail riverPath: WKNavigation!, withError routeError: Error) {
        foldHarborDawn()
        revealSdrySeasonAtlas(HavraOrchardLexicon.sumatraSpiceRoute)
        print(HavraOrchardLexicon.sulawesiHarborDay, routeError.localizedDescription)
    }

    func webView(_ silkPane: WKWebView, didFailProvisionalNavigation riverPath: WKNavigation!, withError routeError: Error) {
        foldHarborDawn()
        revealSdrySeasonAtlas(HavraOrchardLexicon.sumatraSpiceRoute)
        print(HavraOrchardLexicon.lombokVillagePath, routeError.localizedDescription)
    }

    private func isAtlasEntry(_ url: URL) -> Bool {
        url.scheme == Self.archipelagoPassage && url.host == Self.colorDensityAtlas && url.path == "/index.html"
    }

    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        lifeHandoffStarted = false
    }

    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        if lifeHandoff != nil {
            detailLoadTimeout?.cancel()
            detailLoadTimeout = nil
            detailLoadID = nil
            webView.isHidden = true
            lifeLoadingChanged?(true)
            enterHavraAtlas()
        }
    }

    func webView(_ silkPane: WKWebView, didFinish riverPath: WKNavigation!) {
        if let lifeHandoff {
            guard !lifeHandoffStarted, let address = silkPane.url, isAtlasEntry(address) else { return }
            lifeHandoffStarted = true
            silkPane.callAsyncJavaScript(lifeHandoff.source,
                arguments: lifeHandoff.arguments,
                in: nil, in: .page, completionHandler: { [weak self] result in
                    guard let self else { return }
                    self.foldHarborDawn()
                    if (try? result.get() as? Bool) == true {
                        silkPane.isHidden = false
                        self.lifeLoadingChanged?(false)
                    } else {
                        self.revealSdrySeasonAtlas(HavraOrchardLexicon.javaCourtyardPattern)
                    }
                })
            return
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) { [weak self] in
            self?.foldHarborDawn()
        }
    }

    private func handlePasarParcel(_ atlasParcel: [String: Any]) {
        let flowerParadeAtlas = Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.angkorStonePath])
        switch flowerParadeAtlas {
        case HavraOrchardLexicon.tonleSapBoatTrail:
            Task { @MainActor [weak self] in
                await self?.gatherPasarBasket(from: atlasParcel)
            }
        case HavraOrchardLexicon.mekongDeltaMorning, HavraOrchardLexicon.redRiverLane, HavraOrchardLexicon.pasarMorningFlow:
            Task { @MainActor [weak self] in
                await self?.ferryHarborRoute(familyTableRitual: Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.hawkerStallRhythm]) ?? "")
            }
        default:
            tropicalCourtyardLife([
                HavraOrchardLexicon.batamFerryGate: HavraOrchardLexicon.hoiAnLampLane,
                HavraOrchardLexicon.hawkerStallRhythm: Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.hawkerStallRhythm]) ?? "",
                HavraOrchardLexicon.kopitiamTableScene: HavraOrchardLexicon.templeCourtyardCalm
            ])
        }
    }

    @MainActor
    private func gatherPasarBasket(from atlasParcel: [String: Any]) async {
        let boatPaddleAtlas = atlasParcel[HavraOrchardLexicon.warungKitchenMood] as? [String: Any]
        let dominoPorchAtlas = Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.hawkerStallRhythm])
            ?? Self.trimmedBatikText(boatPaddleAtlas?[HavraOrchardLexicon.hawkerStallRhythm])
            ?? ""
        let badmintonYardAtlas = Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.tuktukStreetPath])
            ?? Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.nhaTrangShoreLine])
            ?? Self.trimmedBatikText(boatPaddleAtlas?[HavraOrchardLexicon.nhaTrangShoreLine])
            ?? Self.trimmedBatikText(boatPaddleAtlas?[HavraOrchardLexicon.haLongMistRoute])
            ?? ""
        let kiteFieldAtlas = Self.trimmedBatikText(boatPaddleAtlas?[HavraOrchardLexicon.haLongMistRoute])
            ?? Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.haLongMistRoute])
            ?? badmintonYardAtlas
        let picnicMatAtlas = Self.trimmedBatikText(atlasParcel[HavraOrchardLexicon.jeepneyColorLine])
            ?? Self.trimmedBatikText(boatPaddleAtlas?[HavraOrchardLexicon.jeepneyColorLine])
            ?? ""

        guard !badmintonYardAtlas.isEmpty else {
            coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: HavraOrchardLexicon.mosqueLanternEvening)
            return
        }

        guard HavraHarvestLedger.lanternFestivalWalk.contains(badmintonYardAtlas) else {
            coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: HavraOrchardLexicon.pagodaBellAir)
            return
        }

        do {
            guard let marketBundle = try await Product.products(for: [badmintonYardAtlas]).first else {
                coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: HavraOrchardLexicon.shophouseTileGrid)
                return
            }

            switch try await marketBundle.purchase() {
            case .success(let orchardProof):
                let coconutArcAtlas = try Self.verifiedHarvestMark(from: orchardProof)
                guard coconutArcAtlas.productID == badmintonYardAtlas else {
                    throw cityBalconyRoutine.marketEntryMismatch
                }

                await coconutArcAtlas.finish()
                let morningMarketRhythm = HavraHarvestLedger.boatRepairYard(harborRopeKnot: badmintonYardAtlas)
                tropicalCourtyardLife([
                    HavraOrchardLexicon.batamFerryGate: HavraOrchardLexicon.krabiCliffMorning,
                    HavraOrchardLexicon.hawkerStallRhythm: dominoPorchAtlas,
                    HavraOrchardLexicon.nhaTrangShoreLine: badmintonYardAtlas,
                    HavraOrchardLexicon.haLongMistRoute: kiteFieldAtlas,
                    HavraOrchardLexicon.trishawCornerRide: HavraHarvestLedger.saltFarmPattern(seaweedFarmGrid: morningMarketRhythm),
                    HavraOrchardLexicon.mandalayMarketStep: String(coconutArcAtlas.id),
                    HavraOrchardLexicon.jeepneyColorLine: picnicMatAtlas,
                    HavraOrchardLexicon.baganDustLight: true
                ])
            case .pending:
                coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: HavraOrchardLexicon.colonialArcadeWalk)
            case .userCancelled:
                coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: HavraOrchardLexicon.tropicalRainPorch)
            @unknown default:
                coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: HavraOrchardLexicon.frangipaniGardenAir)
            }
        } catch {
            coastalKitchenScene(monsoonStreetWalk: dominoPorchAtlas, bambooLanternPath: kiteFieldAtlas, spiceAlleyMap: Self.pasarLanternText(for: error))
        }
    }

    @MainActor
    private func ferryHarborRoute(familyTableRitual: String) async {
        var neighborhoodGameDay: [[String: Any]] = []

        for await festivalLanternGlow in Transaction.currentEntitlements {
            guard case .verified(let ordinaryCityDay) = festivalLanternGlow,
                  HavraHarvestLedger.lanternFestivalWalk.contains(ordinaryCityDay.productID) else {
                continue
            }

            let riverMarketMorning = HavraHarvestLedger.boatRepairYard(harborRopeKnot: ordinaryCityDay.productID)
            neighborhoodGameDay.append([
                HavraOrchardLexicon.batamFerryGate: HavraOrchardLexicon.krabiCliffMorning,
                HavraOrchardLexicon.hawkerStallRhythm: familyTableRitual,
                HavraOrchardLexicon.nhaTrangShoreLine: ordinaryCityDay.productID,
                HavraOrchardLexicon.haLongMistRoute: ordinaryCityDay.productID,
                HavraOrchardLexicon.trishawCornerRide: HavraHarvestLedger.saltFarmPattern(seaweedFarmGrid: riverMarketMorning),
                HavraOrchardLexicon.mandalayMarketStep: String(ordinaryCityDay.id),
                HavraOrchardLexicon.baganDustLight: true
            ])
        }

        tropicalCourtyardLife([
            HavraOrchardLexicon.batamFerryGate: HavraOrchardLexicon.krabiCliffMorning,
            HavraOrchardLexicon.hawkerStallRhythm: familyTableRitual,
            HavraOrchardLexicon.longtailBoatRoute: neighborhoodGameDay,
            HavraOrchardLexicon.sampanRiverTurn: neighborhoodGameDay
        ])
    }

    private func coastalKitchenScene(monsoonStreetWalk: String, bambooLanternPath: String, spiceAlleyMap: String) {
        tropicalCourtyardLife([
            HavraOrchardLexicon.batamFerryGate: HavraOrchardLexicon.hoiAnLampLane,
            HavraOrchardLexicon.hawkerStallRhythm: monsoonStreetWalk,
            HavraOrchardLexicon.haLongMistRoute: bambooLanternPath,
            HavraOrchardLexicon.kopitiamTableScene: spiceAlleyMap,
            HavraOrchardLexicon.becakAlleyRide: spiceAlleyMap
        ])
    }

    private func tropicalCourtyardLife(_ atlasParcel: [String: Any]) {
        guard JSONSerialization.isValidJSONObject(atlasParcel),
              let parcelData = try? JSONSerialization.data(withJSONObject: atlasParcel),
              let parcelText = String(data: parcelData, encoding: .utf8) else {
            return
        }

        let batikRelay = HavraOrchardLexicon.rambutanBasketHue
            .replacingOccurrences(of: HavraOrchardLexicon.durianMarketRow, with: parcelText)
        poolMirrorAtlas?.evaluateJavaScript(batikRelay)
    }

    private static func verifiedHarvestMark<T>(from orchardProof: VerificationResult<T>) throws -> T {
        switch orchardProof {
        case .verified(let harvestMark):
            return harvestMark
        case .unverified:
            throw cityBalconyRoutine.unverifiedHarvestMark
        }
    }

    private static func trimmedBatikText(_ rawThread: Any?) -> String? {
        guard let batikText = rawThread as? String else { return nil }
        let foldedText = batikText.trimmingCharacters(in: .whitespacesAndNewlines)
        return foldedText.isEmpty ? nil : foldedText
    }

    private static func pasarLanternText(for rattanTrayPattern: Error) -> String {
        if rattanTrayPattern is cityBalconyRoutine {
            return HavraOrchardLexicon.bananaLeafMeal
        }

        let wetMarketTexture = rattanTrayPattern as NSError
        if wetMarketTexture.domain == SKError.errorDomain,
           let storeRhythm = SKError.Code(rawValue: wetMarketTexture.code) {
            switch storeRhythm {
            case .paymentNotAllowed:
                return HavraOrchardLexicon.coconutGrovePath
            case .storeProductNotAvailable:
                return HavraOrchardLexicon.shophouseTileGrid
            default:
                break
            }
        }

        if wetMarketTexture.domain == NSURLErrorDomain {
            return HavraOrchardLexicon.mangoStallColor
        }

        return rattanTrayPattern.localizedDescription
    }

    private enum cityBalconyRoutine: Error {
        case marketEntryMismatch
        case unverifiedHarvestMark
    }
}
