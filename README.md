# openscad_codex_skill

將多角度實物照片與量測尺寸轉換成模組化、參數化且經過多視角驗證的 OpenSCAD 模型。

## Skill

Skill 套件位於 [`openscad-codex-skill/`](openscad-codex-skill/)。

工作流程：

1. 檢查多角度照片並判讀實體結構。
2. 拆解功能模組，區分實測、推算及估算尺寸。
3. 先提出建模與驗證計畫。
4. 產生模組化 OpenSCAD 程式碼。
5. 使用 OpenSCAD MCP 即時渲染多視角預覽。
6. 視覺檢查、修改、重繪並輸出 STL。

OpenSCAD MCP 無法使用時，可用隨附的 PowerShell 腳本呼叫本機 OpenSCAD CLI，批次輸出七個固定視角。

## 安裝

將 `openscad-codex-skill` 資料夾複製到：

```text
~/.codex/skills/openscad-codex-skill
```

重新啟動 Codex 後可用 `$openscad-codex-skill` 明確呼叫。
