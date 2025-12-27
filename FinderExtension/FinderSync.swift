import Cocoa
import FinderSync

class FinderSync: FIFinderSync {

    let folderOK = "folder_ok" // 定义一个统一的徽标 ID

    override init() {
        super.init()
        
        let userPath = "/Users/linzhipeng"
        let paths = [
            "\(userPath)/Downloads",
            "\(userPath)/Project"
        ]
        
        let urls = paths.map { URL(fileURLWithPath: $0).resolvingSymlinksInPath() }
        FIFinderSyncController.default().directoryURLs = Set(urls)
        
        // 关键：设置徽标图片。我们换一个更明显的系统图标：'NSImage.statusAvailableName'
        if let image = NSImage(named: NSImage.statusAvailableName) {
            FIFinderSyncController.default().setBadgeImage(image, label: "已激活", forBadgeIdentifier: folderOK)
        }
        
        NSLog(">>> JPL_FINAL: 监控已锁定为 Downloads 和 Project")
    }
    
    // --- 修复点：确保每一个文件都被赋予徽标 ---
    override func requestBadgeIdentifier(for url: URL) {
        // 只要是在监控目录下的文件，统统回复同一个 ID
        FIFinderSyncController.default().setBadgeIdentifier(folderOK, for: url)
    }

    override func menu(for menuKind: FIMenuKind) -> NSMenu? {
        // 同时适配空白处和文件上右键
        if menuKind == .contextualMenuForContainer || menuKind == .contextualMenuForItems {
            let menu = NSMenu(title: "")
            let rootItem = NSMenuItem(title: "在此新建文件", action: nil, keyEquivalent: "")
            let subMenu = NSMenu(title: "")
            
            subMenu.addItem(withTitle: "Text (.txt)", action: #selector(createTxt), keyEquivalent: "")
            subMenu.addItem(withTitle: "Markdown (.md)", action: #selector(createMd), keyEquivalent: "")
            subMenu.addItem(withTitle: "YAML (.yaml)", action: #selector(createYaml), keyEquivalent: "")
            subMenu.addItem(withTitle: "XML (.xml)", action: #selector(createXml), keyEquivalent: "")
            
            rootItem.submenu = subMenu
            menu.addItem(rootItem)
            return menu
        }
        return nil
    }

    @objc func createTxt() { createFile(ext: "txt") }
    @objc func createMd() { createFile(ext: "md") }
    @objc func createYaml() { createFile(ext: "yaml") }
    @objc func createXml() { createFile(ext: "xml") }

    private func createFile(ext: String) {
        guard let targetURL = FIFinderSyncController.default().targetedURL() else { return }
        
        var fileName = "新建文件.\(ext)"
        var fileURL = targetURL.appendingPathComponent(fileName)
        
        var count = 1
        while FileManager.default.fileExists(atPath: fileURL.path) {
            count += 1
            fileName = "新建文件 \(count).\(ext)"
            fileURL = targetURL.appendingPathComponent(fileName)
        }
        
        do {
            try Data().write(to: fileURL, options: .atomic)
            NSLog(">>> JPL_LOG: 成功在 \(targetURL.path) 创建文件")
        } catch {
            NSLog(">>> JPL_LOG: 创建失败: \(error.localizedDescription)")
        }
    }
}
