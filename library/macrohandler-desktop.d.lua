---@meta
--- Macro Handler Desktop v0.1.55 — Lua 5.2 API Type Definitions (EmmyLua / LuaLS)
--- Release Highlights (v0.1.55): 10/10 Stability, Self-Healing & Compiler Hardening (Puzzle-Dock Win32 Thread Safety & Zero-Lag Overlay Geometry, Nested Schema-v2 Self-Healing & Multi-Monitor Parity, Full 0-Token Macro Compiler, Auto-Updater & Live API Key Probe Hardening, Headless MCP/Webhook/Template Parity)
--- Authoritative source: DesktopLuaCatalogAndDiagnostics.kt (32 globals + 45 namespaces / 380+ APIs)
--- Download: https://desktop.macrohandler.com/developer/macrohandler-desktop.d.lua
--- Docs:     https://desktop.macrohandler.com/docs
--- Sandbox:  https://desktop.macrohandler.com/sandbox-policy
---
--- Blocked in sandbox: io, debug, luajava, package, require, dofile, loadfile, collectgarbage,
--- string.dump, binary bytecode, os.execute/remove/rename/exit/getenv/setlocale/tmpname.
--- DPAPI secrets are injected via Magic Text {{secret:key}} rather than a Lua Secrets table.

--- ============================================================================
--- Common Return & Instance Types
--- ============================================================================

---@class StopwatchHandle
---@field elapsedMs fun(self: StopwatchHandle): number Elapsed milliseconds since start/reset
---@field stop fun(self: StopwatchHandle): number Stops timer and returns elapsed milliseconds
---@field reset fun(self: StopwatchHandle): nil Resets elapsed counter
---@field restart fun(self: StopwatchHandle): nil Resets and immediately restarts timer
---@field isElapsed fun(self: StopwatchHandle, thresholdMs: number): boolean Checks if elapsedMs >= thresholdMs

---@class AlgoMinHeap
---@field push fun(self: AlgoMinHeap, value: any): number
---@field pop fun(self: AlgoMinHeap): any
---@field peek fun(self: AlgoMinHeap): any
---@field size fun(self: AlgoMinHeap): number
---@field isEmpty fun(self: AlgoMinHeap): boolean
---@field clear fun(self: AlgoMinHeap): nil
---@field toArray fun(self: AlgoMinHeap): table

---@class AlgoQueue
---@field push fun(self: AlgoQueue, value: any): number
---@field enqueue fun(self: AlgoQueue, value: any): number
---@field pushBack fun(self: AlgoQueue, value: any): number
---@field pushFront fun(self: AlgoQueue, value: any): number
---@field pop fun(self: AlgoQueue): any
---@field dequeue fun(self: AlgoQueue): any
---@field popFront fun(self: AlgoQueue): any
---@field popBack fun(self: AlgoQueue): any
---@field peek fun(self: AlgoQueue): any
---@field peekFront fun(self: AlgoQueue): any
---@field peekBack fun(self: AlgoQueue): any
---@field size fun(self: AlgoQueue): number
---@field isEmpty fun(self: AlgoQueue): boolean
---@field clear fun(self: AlgoQueue): nil
---@field toArray fun(self: AlgoQueue): table

---@class AlgoRingBuffer
---@field push fun(self: AlgoRingBuffer, value: any): number
---@field get fun(self: AlgoRingBuffer, index: number): any
---@field latest fun(self: AlgoRingBuffer): any
---@field oldest fun(self: AlgoRingBuffer): any
---@field first fun(self: AlgoRingBuffer): any
---@field last fun(self: AlgoRingBuffer): any
---@field size fun(self: AlgoRingBuffer): number
---@field capacity fun(self: AlgoRingBuffer): number
---@field isFull fun(self: AlgoRingBuffer): boolean
---@field clear fun(self: AlgoRingBuffer): nil
---@field toArray fun(self: AlgoRingBuffer): table
---@field sum fun(self: AlgoRingBuffer): number
---@field average fun(self: AlgoRingBuffer): number
---@field min fun(self: AlgoRingBuffer): number|nil
---@field max fun(self: AlgoRingBuffer): number|nil

---@class AlgoLruCache
---@field get fun(self: AlgoLruCache, key: any): any
---@field has fun(self: AlgoLruCache, key: any): boolean
---@field set fun(self: AlgoLruCache, key: any, value: any): nil
---@field delete fun(self: AlgoLruCache, key: any): boolean
---@field size fun(self: AlgoLruCache): number
---@field clear fun(self: AlgoLruCache): nil
---@field keys fun(self: AlgoLruCache): table

---@class AlgoSet
---@field add fun(self: AlgoSet, value: any): boolean
---@field remove fun(self: AlgoSet, value: any): boolean
---@field has fun(self: AlgoSet, value: any): boolean
---@field size fun(self: AlgoSet): number
---@field isEmpty fun(self: AlgoSet): boolean
---@field clear fun(self: AlgoSet): nil
---@field toArray fun(self: AlgoSet): table
---@field union fun(self: AlgoSet, other: AlgoSet): AlgoSet
---@field intersect fun(self: AlgoSet, other: AlgoSet): AlgoSet
---@field intersection fun(self: AlgoSet, other: AlgoSet): AlgoSet
---@field diff fun(self: AlgoSet, other: AlgoSet): AlgoSet
---@field difference fun(self: AlgoSet, other: AlgoSet): AlgoSet
---@field isSubsetOf fun(self: AlgoSet, other: AlgoSet): boolean

---@class AlgoEma
---@field update fun(self: AlgoEma, sample: number): number
---@field value fun(self: AlgoEma): number|nil
---@field reset fun(self: AlgoEma, initial?: number): nil

---@class AlgoPid
---@field update fun(self: AlgoPid, setpoint: number, measurement: number, dt?: number): number
---@field setGains fun(self: AlgoPid, kp: number, ki: number, kd: number): nil
---@field reset fun(self: AlgoPid): nil

---@class AlgoAlphaBeta
---@field update fun(self: AlgoAlphaBeta, measurement: number, dt?: number): number, number
---@field predict fun(self: AlgoAlphaBeta, dt?: number): number
---@field state fun(self: AlgoAlphaBeta): number, number
---@field reset fun(self: AlgoAlphaBeta, pos?: number, vel?: number): nil

---@class AlgoKalman1D
---@field update fun(self: AlgoKalman1D, measurement: number): number
---@field value fun(self: AlgoKalman1D): number
---@field uncertainty fun(self: AlgoKalman1D): number
---@field reset fun(self: AlgoKalman1D, est?: number, err?: number): nil

---@class AlgoFsm
---@field state fun(self: AlgoFsm): string
---@field previous fun(self: AlgoFsm): string|nil
---@field elapsedMs fun(self: AlgoFsm): number
---@field can fun(self: AlgoFsm, event: string): boolean
---@field transition fun(self: AlgoFsm, event: string, payload?: any): boolean
---@field send fun(self: AlgoFsm, event: string, payload?: any): boolean
---@field update fun(self: AlgoFsm, event: string, payload?: any): boolean
---@field history fun(self: AlgoFsm): table
---@field reset fun(self: AlgoFsm): nil

---@class AlgoCooldown
---@field ready fun(self: AlgoCooldown): boolean
---@field trigger fun(self: AlgoCooldown): nil
---@field tryTrigger fun(self: AlgoCooldown): boolean
---@field remaining fun(self: AlgoCooldown): number
---@field reset fun(self: AlgoCooldown): nil
---@field setDuration fun(self: AlgoCooldown, durationMs: number): nil

---@class AlgoRateLimiter
---@field allow fun(self: AlgoRateLimiter): boolean
---@field remaining fun(self: AlgoRateLimiter): number
---@field available fun(self: AlgoRateLimiter): number
---@field waitTimeMs fun(self: AlgoRateLimiter): number
---@field reset fun(self: AlgoRateLimiter): nil

--- ============================================================================
--- Global Functions (32 built-in Desktop Lua globals)
--- ============================================================================

--- Prints tab-separated values to the macro console
---@param ... any
function print(...) end

--- Logs space-separated values to the session log stream
---@param ... any
function log(...) end

--- Cooperatively sleeps for ms milliseconds
---@param ms any
function wait(ms) end

--- Cooperatively sleeps for seconds
---@param seconds any
function sleep(seconds) end

--- Cleanly halts the current macro session
---@return boolean
function requestStop() end

--- Clicks pixel or normalized (0..1) client coordinates
---@param x any
---@param y any
---@return boolean
function click(x, y) end

--- Mobile-compatible alias for click(x, y)
---@param x any
---@param y any
---@return boolean
function tap(x, y) end

--- Emits a toast notification entry to the session log stream
---@param ... any
---@return boolean
function toast(...) end

--- Right-clicks client coordinates
---@param x any
---@param y any
---@return boolean
function rightClick(x, y) end

--- Double-clicks client coordinates
---@param x any
---@param y any
---@return boolean
function doubleClick(x, y) end

--- Scrolls mouse wheel vertically at client coordinates
---@param x any
---@param y any
---@param delta any
---@return boolean
function wheel(x, y, delta) end

--- Drags pointer smoothly between two points
---@param x1 any
---@param y1 any
---@param x2 any
---@param y2 any
---@param durationMs? any
---@return boolean
function swipe(x1, y1, x2, y2, durationMs) end

--- Sends a keyboard key stroke or combo
---@param key any
---@param modifiers? any
---@param mode? any
---@param repeatCount? any
---@return boolean
function pressKey(key, modifiers, mode, repeatCount) end

--- Types Unicode text (including Turkish characters) into the bound window
---@param text any
---@return boolean
function typeText(text) end

--- Returns the first non-nil argument
---@param ... any
---@return any
function coalesce(...) end

--- Inline conditional returning a if cond is truthy else b
---@param cond any
---@param a any
---@param b any
---@return any
function iif(cond, a, b) end

--- Iterator over an arithmetic range
---@param start any
---@param stop? any
---@param step? any
---@return fun(): any
function range(start, stop, step) end

--- Calls fn(i) for i = 1..n
---@param n any
---@param fn any
function times(n, fn) end

--- Executes fn safely and passes errors to catch
---@param fn any
---@param catch? any
---@return any
function try(fn, catch) end

--- Pretty-formats a Lua table or primitive to a string
---@param value any
---@return string
function dump(value) end

--- Appends value to array table and returns new length
---@param tbl any
---@param value any
---@return number
function push(tbl, value) end

--- Removes and returns the last array element
---@param tbl any
---@return any
function pop(tbl) end

--- Returns element count of a table or byte length of a string
---@param tblOrStr any
---@return number
function size(tblOrStr) end

--- Dispatches value against a cases lookup table
---@param value any
---@param cases any
---@return any
function switch(value, cases) end

--- Creates a lightweight prototype class with .new() and :init()
---@param base? any
---@return table
function Class(base) end

--- Transforms array elements using fn(value, index, tbl)
---@param tbl any
---@param fn any
---@return table
function map(tbl, fn) end

--- Filters array elements where fn(value, index, tbl) is truthy
---@param tbl any
---@param fn any
---@return table
function filter(tbl, fn) end

--- Returns first array element matching fn(value, index, tbl) or nil
---@param tbl any
---@param fn any
---@return any
function find(tbl, fn) end

--- Reduces array elements left-to-right using fn(acc, value, index, tbl)
---@param tbl any
---@param fn any
---@param init? any
---@return any
function reduce(tbl, fn, init) end

--- Returns array of all keys in a table
---@param tbl any
---@return table
function keys(tbl) end

--- Returns array of all values in a table
---@param tbl any
---@return table
function values(tbl) end

--- Invokes fn(value, index, tbl) for each array element
---@param tbl any
---@param fn any
function each(tbl, fn) end

--- ============================================================================
--- Window — Read-only inspection of the bound Windows target and desktop window list
--- ============================================================================
---@class WindowModule
Window = {}

--- Finds a desktop window by selector table {title, process, className} or string
---@param selector? any
---@return table|nil
function Window.find(selector) end

--- Returns bound or matching window metadata table or nil
---@param selector? any
---@return table|nil
function Window.info(selector) end

--- Lists selectable desktop windows
---@return table
function Window.list() end

--- Returns client area {left, top, width, height}
---@return table
function Window.bounds() end

--- Returns bound window client width in pixels
---@return number
function Window.width() end

--- Returns bound window client height in pixels
---@return number
function Window.height() end

--- Checks whether the target window is still alive
---@param selector? any
---@return boolean
function Window.isAlive(selector) end

--- Checks whether the target window is minimized
---@param selector? any
---@return boolean
function Window.isMinimized(selector) end

--- Checks whether the target window is active and usable
---@param selector? any
---@return boolean
function Window.isFocused(selector) end

--- Brings the target window to the foreground
---@param selectorOrId? any
---@return boolean
function Window.focus(selectorOrId) end

--- Minimizes the target window
---@param selectorOrId? any
---@return boolean
function Window.minimize(selectorOrId) end

--- Maximizes the target window
---@param selectorOrId? any
---@return boolean
function Window.maximize(selectorOrId) end

--- Restores the target window
---@param selectorOrId? any
---@return boolean
function Window.restore(selectorOrId) end

--- Moves and resizes the target window
---@param x any
---@param y any
---@param width any
---@param height any
---@param selectorOrId? any
---@return boolean
function Window.moveResize(x, y, width, height, selectorOrId) end

--- Moves the target window preserving its size
---@param x any
---@param y any
---@param selectorOrId? any
---@return boolean
function Window.move(x, y, selectorOrId) end

--- Resizes the target window preserving its position
---@param width any
---@param height any
---@param selectorOrId? any
---@return boolean
function Window.resize(width, height, selectorOrId) end

--- Resizes the target window client area
---@param width any
---@param height any
---@param selectorOrId? any
---@return boolean
function Window.resizeClient(width, height, selectorOrId) end

--- Centers the target window on its monitor
---@param selectorOrId? any
---@return boolean
function Window.center(selectorOrId) end

--- Snaps the target window to left or right half of monitor
---@param side any
---@param selectorOrId? any
---@return boolean
function Window.snap(side, selectorOrId) end

--- Sets or clears always-on-top window flag
---@param topmost any
---@param selectorOrId? any
---@return boolean
function Window.setTopmost(topmost, selectorOrId) end

--- Sets window opacity (10..100)
---@param opacityPercent any
---@param selectorOrId? any
---@return boolean
function Window.setOpacity(opacityPercent, selectorOrId) end

--- Hides the target window
---@param selectorOrId? any
---@return boolean
function Window.hide(selectorOrId) end

--- Shows a hidden target window
---@param selectorOrId? any
---@return boolean
function Window.show(selectorOrId) end

--- Sends WM_CLOSE to the target window
---@param selectorOrId? any
---@return boolean
function Window.close(selectorOrId) end

--- Launches a local executable and returns its PID
---@param command any
---@param args? any
---@param workingDir? any
---@return number
function Window.launch(command, args, workingDir) end

--- Launches a process and waits for exit returning {exitCode, stdout, timedOut}
---@param command any
---@param args? any
---@param workingDir? any
---@param timeoutMs? any
---@return table
function Window.launchAndWait(command, args, workingDir, timeoutMs) end

--- Launches an executable or opens a URL/folder/document returning {pid, exitCode, stdout, timedOut, opened}
---@param target any
---@param args? any
---@param workingDir? any
---@param opts? any
---@return table
function Window.launchOrOpen(target, args, workingDir, opts) end

--- Opens an allowlisted URL or existing local path
---@param target any
---@return boolean
function Window.openUrl(target) end

--- ============================================================================
--- Mouse — Window-bound pointer automation
--- ============================================================================
---@class MouseModule
Mouse = {}

--- Primary click at client coordinates
---@param x any
---@param y any
---@return boolean
function Mouse.click(x, y) end

--- Secondary click at client coordinates
---@param x any
---@param y any
---@return boolean
function Mouse.rightClick(x, y) end

--- Double click at client coordinates
---@param x any
---@param y any
---@return boolean
function Mouse.doubleClick(x, y) end

--- Vertical mouse wheel scroll
---@param x any
---@param y any
---@param delta any
---@return boolean
function Mouse.wheel(x, y, delta) end

--- Horizontal mouse wheel scroll
---@param x any
---@param y any
---@param delta any
---@return boolean
function Mouse.hwheel(x, y, delta) end

--- Smooth pointer swipe or button drag
---@param x1 any
---@param y1 any
---@param x2 any
---@param y2 any
---@param durationMs? any
---@param button? any
---@return boolean
function Mouse.swipe(x1, y1, x2, y2, durationMs, button) end

--- Alias for swipe with optional mouse button
---@param x1 any
---@param y1 any
---@param x2 any
---@param y2 any
---@param durationMs? any
---@param button? any
---@return boolean
function Mouse.drag(x1, y1, x2, y2, durationMs, button) end

--- Smooth Bezier curve swipe with optional curvature/steps/jitter or button
---@param pointsOrX1 table|number Point list `{ {x, y}, ... }` or start x
---@param ... any Remaining coordinates, durationMs?, and opts?
---@return boolean
function Mouse.bezierSwipe(pointsOrX1, ...) end

--- Middle-button click at client coordinates
---@param x any
---@param y any
---@param holdMs? any
---@return boolean
function Mouse.middleClick(x, y, holdMs) end

--- Moves pointer to client coordinates
---@param x any
---@param y any
---@return boolean
function Mouse.move(x, y) end

--- Presses and holds a mouse button at client coordinates
---@param x any
---@param y any
---@param button? any
---@return boolean
function Mouse.down(x, y, button) end

--- Releases a mouse button at client coordinates
---@param x any
---@param y any
---@param button? any
---@return boolean
function Mouse.up(x, y, button) end

--- Releases all mouse buttons currently held by this session
---@return boolean
function Mouse.releaseAll() end

--- Returns current desktop cursor position {x, y}
---@return table
function Mouse.getCursorPos() end

--- Moves cursor relative to current position
---@param dx any
---@param dy any
---@return boolean
function Mouse.moveRelative(dx, dy) end

--- Clicks XBUTTON1 (browser back) at coordinates
---@param x any
---@param y any
---@param holdMs? any
---@return boolean
function Mouse.backClick(x, y, holdMs) end

--- Clicks XBUTTON2 (browser forward) at coordinates
---@param x any
---@param y any
---@param holdMs? any
---@return boolean
function Mouse.forwardClick(x, y, holdMs) end

--- ============================================================================
--- Touch — Mobile-compatible alias for Mouse pointer automation with Bezier swipes
--- ============================================================================
---@class TouchModule
Touch = {}

--- Primary click at client coordinates
---@param x any
---@param y any
---@return boolean
function Touch.click(x, y) end

--- Secondary click at client coordinates
---@param x any
---@param y any
---@return boolean
function Touch.rightClick(x, y) end

--- Double click at client coordinates
---@param x any
---@param y any
---@return boolean
function Touch.doubleClick(x, y) end

--- Vertical mouse wheel scroll
---@param x any
---@param y any
---@param delta any
---@return boolean
function Touch.wheel(x, y, delta) end

--- Horizontal mouse wheel scroll
---@param x any
---@param y any
---@param delta any
---@return boolean
function Touch.hwheel(x, y, delta) end

--- Smooth pointer swipe or button drag
---@param x1 any
---@param y1 any
---@param x2 any
---@param y2 any
---@param durationMs? any
---@param button? any
---@return boolean
function Touch.swipe(x1, y1, x2, y2, durationMs, button) end

--- Alias for swipe with optional mouse button
---@param x1 any
---@param y1 any
---@param x2 any
---@param y2 any
---@param durationMs? any
---@param button? any
---@return boolean
function Touch.drag(x1, y1, x2, y2, durationMs, button) end

--- Smooth Bezier curve swipe with optional curvature/steps/jitter or button
---@param pointsOrX1 table|number Point list `{ {x, y}, ... }` or start x
---@param ... any Remaining coordinates, durationMs?, and opts?
---@return boolean
function Touch.bezierSwipe(pointsOrX1, ...) end

--- Middle-button click at client coordinates
---@param x any
---@param y any
---@param holdMs? any
---@return boolean
function Touch.middleClick(x, y, holdMs) end

--- Moves pointer to client coordinates
---@param x any
---@param y any
---@return boolean
function Touch.move(x, y) end

--- Presses and holds a mouse button at client coordinates
---@param x any
---@param y any
---@param button? any
---@return boolean
function Touch.down(x, y, button) end

--- Releases a mouse button at client coordinates
---@param x any
---@param y any
---@param button? any
---@return boolean
function Touch.up(x, y, button) end

--- Releases all mouse buttons currently held by this session
---@return boolean
function Touch.releaseAll() end

--- Returns current desktop cursor position {x, y}
---@return table
function Touch.getCursorPos() end

--- Moves cursor relative to current position
---@param dx any
---@param dy any
---@return boolean
function Touch.moveRelative(dx, dy) end

--- Clicks XBUTTON1 (browser back) at coordinates
---@param x any
---@param y any
---@param holdMs? any
---@return boolean
function Touch.backClick(x, y, holdMs) end

--- Clicks XBUTTON2 (browser forward) at coordinates
---@param x any
---@param y any
---@param holdMs? any
---@return boolean
function Touch.forwardClick(x, y, holdMs) end

--- ============================================================================
--- Keyboard — Bounded Windows keyboard key, combo, hold/release, and Unicode typing API
--- ============================================================================
---@class KeyboardModule
Keyboard = {}

--- Sends a key stroke with optional modifiers/mode/repeat
---@param key any
---@param opts? any
---@return boolean
function Keyboard.press(key, opts) end

--- Taps a key with optional modifiers
---@param key any
---@param modifiers? any
---@return boolean
function Keyboard.tap(key, modifiers) end

--- Holds a key down until release or session exit
---@param key any
---@param modifiers? any
---@return boolean
function Keyboard.hold(key, modifiers) end

--- Releases a previously held key
---@param key any
---@return boolean
function Keyboard.release(key) end

--- Holds modifier keys (CTRL, ALT, SHIFT, WIN) until released
---@param modifiers any
---@return boolean
function Keyboard.holdModifiers(modifiers) end

--- Releases previously held modifier keys
---@param modifiers any
---@return boolean
function Keyboard.releaseModifiers(modifiers) end

--- Releases all keys currently held by this session
---@return boolean
function Keyboard.releaseAll() end

--- Types Unicode characters directly
---@param text any
---@return boolean
function Keyboard.type(text) end

--- Sends a modifier+key shortcut combo
---@param modifiers any
---@param key any
---@return boolean
function Keyboard.combo(modifiers, key) end

--- ============================================================================
--- Point — 2D client point helper supporting pixel (> 1) and normalized (0..1) coordinates
--- ============================================================================
---@class Point
---@field x number
---@field y number
---@overload fun(x: number, y: number): Point
Point = {}

--- Creates a new Point instance
---@param x any
---@param y any
---@return Point
function Point.new(x, y) end

--- Returns x coordinate
---@return number
function Point:getX() end

--- Returns y coordinate
---@return number
function Point:getY() end

--- Clicks this point
---@return boolean
function Point:click() end

--- Right-clicks this point
---@return boolean
function Point:rightClick() end

--- Double-clicks this point
---@return boolean
function Point:doubleClick() end

--- Returns a translated Point
---@param dx any
---@param dy any
---@return Point
function Point:offset(dx, dy) end

--- Euclidean distance to another Point
---@param other any
---@return number
function Point:distanceTo(other) end

--- ============================================================================
--- Region — Client scan region supporting color, multi-color, template matching, OCR, and motion watch
--- ============================================================================
---@class Region
---@field x number
---@field y number
---@field w number
---@field h number
---@overload fun(x: number, y: number, w: number, h: number, opts?: table): Region
Region = {}

--- Creates a client Region (normalized 0..1 or pixel coords) with optional {shape, excludeRegions}
---@param x any
---@param y any
---@param w any
---@param h any
---@param opts? any
---@return Region
function Region.new(x, y, w, h, opts) end

--- Returns the full client area Region(0, 0, 1, 1) with optional mask options
---@param opts? any
---@return Region
function Region.all(opts) end

--- Returns region x
---@return number
function Region:getX() end

--- Returns region y
---@return number
function Region:getY() end

--- Returns region width
---@return number
function Region:getW() end

--- Returns region height
---@return number
function Region:getH() end

--- Checks whether a point lies inside the region shape and outside any excludeRegions
---@param x any
---@param y any
---@return boolean
function Region:contains(x, y) end

--- Returns center Point of the region
---@return Point
function Region:center() end

--- Clicks center of the region
---@return boolean
function Region:click() end

--- Right-clicks center of the region
---@return boolean
function Region:rightClick() end

--- Double-clicks center of the region
---@return boolean
function Region:doubleClick() end

--- Finds first pixel matching color within tolerance honoring shape/excludeRegions
---@param hex any
---@param tolerance? any
---@return Point|nil
function Region:findColor(hex, tolerance) end

--- Matches anchor color + relative offset colors
---@param anchorHex any
---@param offsets any
---@param tolerance? any
---@return Point|nil
function Region:findMultiColor(anchorHex, offsets, tolerance) end

--- Counts matching pixels and returns (count, ratio)
---@param hex any
---@param tolerance? any
---@param stride? any
---@return number
---@return number
function Region:countColor(hex, tolerance, stride) end

--- Matches a project template inside the region honoring shape/excludeRegions
---@param templateId any
---@param minScore? any
---@param maxMatches? any
---@return table|nil
function Region:findImage(templateId, minScore, maxMatches) end

--- Runs bounded OCR inside the region honoring shape/excludeRegions
---@param languageTag? any
---@return string
---@return number
function Region:readText(languageTag) end

--- Alias for readText(languageTag?)
---@param languageTag? any
---@return string
---@return number
function Region:ocr(languageTag) end

--- Captures a region snapshot token for motionDiff
---@return table
function Region:snapshot() end

--- Alias for snapshot() honoring shape/excludeRegions
---@return table
function Region:capture() end

--- Computes changed pixel ratio against prior snapshot
---@param prevSnapshot? any
---@param threshold? any
---@return number
---@return number
---@return table
function Region:motionDiff(prevSnapshot, threshold) end

--- Waits until motionDiff exceeds threshold and returns (ok, ratio, changedPixels, cx, cy)
---@param timeoutMs? any
---@param opts? any
---@return boolean
---@return number
---@return number
---@return number|nil
---@return number|nil
function Region:waitChange(timeoutMs, opts) end

--- Waits until region stays visually stable against anchor frame and returns (stable, elapsedMs, lastDeltaRatio)
---@param stableMs? any
---@param timeoutMs? any
---@param opts? any
---@return boolean
---@return number
---@return number
function Region:waitStable(stableMs, timeoutMs, opts) end

--- ============================================================================
--- Screen — Screen pixel reads, multi-color verification, and viewport bounds supporting ABSOLUTE/NORMALIZED/ADAPTIVE coordinates
--- ============================================================================
---@class ScreenModule
Screen = {}

--- Samples pixel color at coordinates returning {r, g, b, hex}
---@param x any
---@param y any
---@param mode? any
---@return table
function Screen.getPixel(x, y, mode) end

--- Verifies multiple (x, y, hex) points in a single frame
---@param pointsAndColors any
---@param tolerance? any
---@param matchLogic? any
---@param mode? any
---@return boolean
function Screen.checkColors(pointsAndColors, tolerance, matchLogic, mode) end

--- Returns active screen/client width in pixels
---@return number
function Screen.width() end

--- Returns active screen/client height in pixels
---@return number
function Screen.height() end

--- Returns active screen/client bounds {left, top, width, height}
---@return table
function Screen.bounds() end

--- ============================================================================
--- Color — Pixel sampling, multi-point verification, and CIE76 Delta-E / HSV conversions
--- ============================================================================
---@class ColorModule
Color = {}

--- Parses hex color string to {r, g, b, hex}
---@param hex any
---@return table
function Color.from(hex) end

--- Samples pixel color at client point
---@param x any
---@param y any
---@return table
function Color.get(x, y) end

--- Alias for Color.get(x, y)
---@param x any
---@param y any
---@return table
function Color.pixel(x, y) end

--- Verifies multiple (x, y, hex) points in a single frame
---@param pointsAndColors any
---@param tolerance? any
---@return boolean
function Color.checkMultiColor(pointsAndColors, tolerance) end

--- Checks per-channel RGB similarity
---@param c1 any
---@param c2 any
---@param tol? any
---@return boolean
function Color.isSimilar(c1, c2, tol) end

--- Computes CIE76 perceptual color distance
---@param c1 any
---@param c2 any
---@return number
function Color.deltaE(c1, c2) end

--- Formats RGB channels as #RRGGBB
---@param r any
---@param g any
---@param b any
---@return string
function Color.toHex(r, g, b) end

--- Converts color to {h, s, v}
---@param hex any
---@return table
function Color.toHSV(hex) end

--- ============================================================================
--- Uia — Windows UI Automation inspection and background control patterns
--- ============================================================================
---@class UiaModule
Uia = {}

--- Lists UIA elements matching selector
---@param selector? any
---@return table
function Uia.list(selector) end

--- Finds the first UIA element matching selector
---@param selector any
---@return table|nil
function Uia.find(selector) end

--- Invokes UIA InvokePattern at client point
---@param x any
---@param y any
---@return boolean
function Uia.invoke(x, y) end

--- Sets text via UIA ValuePattern at client point
---@param x any
---@param y any
---@param text any
---@return boolean
function Uia.setValue(x, y, text) end

--- Scrolls UIA ScrollPattern at client point
---@param x any
---@param y any
---@param delta any
---@return boolean
function Uia.scroll(x, y, delta) end

--- Toggles a stateful UIA control at client point
---@param x any
---@param y any
---@return string
function Uia.toggle(x, y) end

--- Reads the UIA element snapshot at client point
---@param x any
---@param y any
---@return table|nil
function Uia.readAt(x, y) end

--- ============================================================================
--- Algo — 32-method pure-Lua data structure, pathfinding, geometry, DSP/control, FSM, and fuzzy matching library
--- ============================================================================
---@class AlgoModule
Algo = {}

--- Binary min-heap priority queue
---@param cmp? any
---@return AlgoMinHeap
function Algo.minHeap(cmp) end

--- O(1) FIFO queue / deque
---@param maxSize? any
---@return AlgoQueue
function Algo.queue(maxSize) end

--- Fixed-capacity sliding ring buffer with stats
---@param capacity? any
---@return AlgoRingBuffer
function Algo.ringBuffer(capacity) end

--- O(1) LRU cache
---@param capacity? any
---@return AlgoLruCache
function Algo.lruCache(capacity) end

--- Mathematical set with union/intersect/diff
---@param initial? any
---@return AlgoSet
function Algo.set(initial) end

--- A* shortest path on 2D grid
---@param grid any
---@param start any
---@param goal any
---@param opts? any
---@return table|nil
---@return number|nil
function Algo.astar(grid, start, goal, opts) end

--- Breadth-first shortest path
---@param gridOrGraph any
---@param start any
---@param goalOrPred any
---@param opts? any
---@return table|nil
---@return number
function Algo.bfs(gridOrGraph, start, goalOrPred, opts) end

--- Weighted shortest path via Dijkstra
---@param graph any
---@param start any
---@param goal? any
---@param opts? any
---@return table|nil
---@return number|nil
function Algo.dijkstra(graph, start, goal, opts) end

--- Connected component flood fill with bounds & centroid
---@param grid any
---@param start any
---@param opts? any
---@return table
function Algo.floodFill(grid, start, opts) end

--- Ray-casting point-in-polygon test
---@param x any
---@param y any
---@param poly any
---@return boolean
function Algo.pointInPoly(x, y, poly) end

--- Intersection-over-Union of two rectangles
---@param a any
---@param b any
---@return number
function Algo.rectIoU(a, b) end

--- Non-maximum suppression over detections
---@param boxes any
---@param iouThreshold? any
---@param opts? any
---@return table
function Algo.nms(boxes, iouThreshold, opts) end

--- Segment intersection point {x, y, t, u} or nil
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return table|nil
function Algo.lineIntersect(p1, p2, p3, p4) end

--- Monotone-chain 2D convex hull
---@param points any
---@return table
function Algo.convexHull(points) end

--- Radius-based spatial clustering
---@param points any
---@param radius? any
---@param minPoints? any
---@return table
function Algo.clusterPoints(points, radius, minPoints) end

--- Returns nearest point, distance, and index
---@param origin any
---@param points any
---@return table|nil
---@return number|nil
---@return number|nil
function Algo.nearestPoint(origin, points) end

--- Sorts points ascending by distance from origin
---@param origin any
---@param points any
---@return table
function Algo.sortByDistance(origin, points) end

--- Bearing angle from p1 to p2
---@param p1 any
---@param p2 any
---@param inDegrees? any
---@return number
function Algo.angleBetween(p1, p2, inDegrees) end

--- De Casteljau Bezier curve sampling
---@param controlPoints any
---@param steps? any
---@return table
function Algo.bezierPoints(controlPoints, steps) end

--- Summary statistics (mean, median, stdDev, p25/75/90/95)
---@param values any
---@return table
function Algo.stats(values) end

--- Exponential moving average filter
---@param alpha? any
---@param initial? any
---@return AlgoEma
function Algo.ema(alpha, initial) end

--- PID closed-loop controller
---@param kp any
---@param ki any
---@param kd any
---@param opts? any
---@return AlgoPid
function Algo.pid(kp, ki, kd, opts) end

--- Alpha-beta 1D position/velocity tracker
---@param alpha? any
---@param beta? any
---@param pos? any
---@param vel? any
---@return AlgoAlphaBeta
function Algo.alphaBeta(alpha, beta, pos, vel) end

--- 1D Kalman filter
---@param q? any
---@param r? any
---@param est? any
---@param err? any
---@return AlgoKalman1D
function Algo.kalman1D(q, r, est, err) end

--- Finite state machine with hooks & history
---@param config any
---@return AlgoFsm
function Algo.fsm(config) end

--- Monotonic cooldown timer
---@param durationMs? any
---@return AlgoCooldown
function Algo.cooldown(durationMs) end

--- Sliding-window rate limiter
---@param maxCalls any
---@param windowMs any
---@return AlgoRateLimiter
function Algo.rateLimiter(maxCalls, windowMs) end

--- UTF-8 Levenshtein edit distance
---@param a any
---@param b any
---@return number
function Algo.levenshtein(a, b) end

--- Normalized 0..1 fuzzy string similarity
---@param a any
---@param b any
---@param caseSensitive? any
---@return number
function Algo.fuzzySimilarity(a, b, caseSensitive) end

--- Best fuzzy candidate match
---@param query any
---@param candidates any
---@param opts? any
---@return table|nil
function Algo.fuzzyBestMatch(query, candidates, opts) end

--- Binary search returning index or lower bound
---@param sortedList any
---@param target any
---@param cmp? any
---@return number|nil
---@return number
function Algo.binarySearch(sortedList, target, cmp) end

--- 0/1 knapsack dynamic programming solver
---@param items any
---@param capacity any
---@return table
function Algo.knapsack(items, capacity) end

--- ============================================================================
--- JSON — JSON parsing, serialization, and path querying
--- ============================================================================
---@class JSONModule
JSON = {}

--- Parses a JSON string into Lua values
---@param jsonStr any
---@return any
function JSON.parse(jsonStr) end

--- Encodes a Lua value to JSON
---@param value any
---@param pretty? any
---@return string
function JSON.stringify(value, pretty) end

--- Extracts nested field by dot/bracket path
---@param objOrJson any
---@param path any
---@param default? any
---@return any
function JSON.query(objOrJson, path, default) end

--- ============================================================================
--- KV — Macro-scoped persistent key-value storage
--- ============================================================================
---@class KVModule
KV = {}

--- Reads string value for key
---@param key any
---@param default? any
---@return string
function KV.get(key, default) end

--- Stores string value for key
---@param key any
---@param value any
---@return boolean
function KV.set(key, value) end

--- Checks whether key is currently stored
---@param key any
---@return boolean
function KV.has(key) end

--- Removes stored key and returns whether it existed
---@param key any
---@return boolean
function KV.delete(key) end

--- Reads numeric value for key
---@param key any
---@param default? any
---@return number
function KV.getNumber(key, default) end

--- Reads boolean value for key
---@param key any
---@param default? any
---@return boolean
function KV.getBoolean(key, default) end

--- Increments numeric key and returns updated value
---@param key any
---@param delta? any
---@return number
function KV.increment(key, delta) end

--- Returns array of stored keys tracked in this session
---@return table
function KV.keys() end

--- Deletes all tracked keys in this session
---@return boolean
function KV.clear() end

--- Returns number of tracked keys in this session
---@return number
function KV.size() end

--- ============================================================================
--- Clipboard — Plain-text, PNG image, and file-list clipboard bridge
--- ============================================================================
---@class ClipboardModule
Clipboard = {}

--- Reads plain text from clipboard
---@return string
function Clipboard.get() end

--- Writes plain text to clipboard
---@param text any
---@return boolean
function Clipboard.set(text) end

--- Mobile-compatible alias for Clipboard.set(text)
---@param text any
---@return boolean
function Clipboard.copy(text) end

--- Mobile-compatible alias for Clipboard.get()
---@return string
function Clipboard.paste() end

--- Clears plain-text clipboard contents
---@return boolean
function Clipboard.clear() end

--- Reads PNG image from clipboard as base64 string or saves to jailed workspace path
---@param savePath? any
---@return string|nil
function Clipboard.getImage(savePath) end

--- Copies a PNG image from workspace path, snapshot, or Region to the clipboard
---@param pathOrSnapshotOrRegion? any
---@return boolean
function Clipboard.setImage(pathOrSnapshotOrRegion) end

--- Reads clipboard file paths as a Lua array
---@return table
function Clipboard.getFiles() end

--- Writes file paths to clipboard
---@param pathsTableOrString any
---@return boolean
function Clipboard.setFiles(pathsTableOrString) end

--- Checks whether clipboard contains 'text', 'image', or 'files'
---@param format any
---@return boolean
function Clipboard.hasFormat(format) end

--- ============================================================================
--- Str — Unicode-safe JVM string helpers
--- ============================================================================
---@class StrModule
Str = {}

--- Trims leading and trailing whitespace
---@param s any
---@return string
function Str.trim(s) end

--- Splits string into Lua array
---@param s any
---@param sep? any
---@return table
function Str.split(s, sep) end

--- Checks literal substring containment
---@param s any
---@param sub any
---@return boolean
function Str.contains(s, sub) end

--- Replaces all literal occurrences
---@param s any
---@param old any
---@param new any
---@return string
function Str.replace(s, old, new) end

--- Converts string to uppercase
---@param s any
---@return string
function Str.upper(s) end

--- Converts string to lowercase
---@param s any
---@return string
function Str.lower(s) end

--- Checks literal prefix
---@param s any
---@param prefix any
---@return boolean
function Str.startsWith(s, prefix) end

--- Checks literal suffix
---@param s any
---@param suffix any
---@return boolean
function Str.endsWith(s, suffix) end

--- Returns character length
---@param s any
---@return number
function Str.length(s) end

--- Mobile-compatible alias for Str.upper(s)
---@param s any
---@return string
function Str.toUpperCase(s) end

--- Mobile-compatible alias for Str.lower(s)
---@param s any
---@return string
function Str.toLowerCase(s) end

--- Extracts 0-based [startIdx, endIdx) substring
---@param s any
---@param startIdx any
---@param endIdx? any
---@return string
function Str.substring(s, startIdx, endIdx) end

--- Returns 0-based first index of sub or -1
---@param s any
---@param sub any
---@param fromIdx? any
---@return number
function Str.indexOf(s, sub, fromIdx) end

--- Returns 0-based last index of sub or -1
---@param s any
---@param sub any
---@param fromIdx? any
---@return number
function Str.lastIndexOf(s, sub, fromIdx) end

--- Returns single character at 0-based index or empty string
---@param s any
---@param index any
---@return string
function Str.charAt(s, index) end

--- Concatenates non-nil string arguments
---@param ... any
---@return string
function Str.concat(...) end

--- Pads start of string to targetLen
---@param s any
---@param targetLen any
---@param padStr? any
---@return string
function Str.padStart(s, targetLen, padStr) end

--- Pads end of string to targetLen
---@param s any
---@param targetLen any
---@param padStr? any
---@return string
function Str.padEnd(s, targetLen, padStr) end

--- Repeats string count times within sandbox byte bounds
---@param s any
---@param count any
---@param sep? any
---@return string
Str["repeat"] = function(s, count, sep) end

--- Joins array elements into a single string separated by sep
---@param tbl any
---@param sep? any
---@return string
function Str.join(tbl, sep) end

--- ============================================================================
--- Math — Numeric shaping and stochastic helpers
--- ============================================================================
---@class MathModule
Math = {}

--- Clamps v into [min, max]
---@param v any
---@param min any
---@param max any
---@return number
function Math.clamp(v, min, max) end

--- Linear interpolation between a and b
---@param a any
---@param b any
---@param t any
---@return number
function Math.lerp(a, b, t) end

--- Maps v from input range to output range
---@param v any
---@param inMin any
---@param inMax any
---@param outMin any
---@param outMax any
---@return number
function Math.remap(v, inMin, inMax, outMin, outMax) end

--- Samples a Gaussian random value
---@param mean? any
---@param stdDev? any
---@return number
function Math.randomGaussian(mean, stdDev) end

--- Inclusive integer random sample
---@param min any
---@param max any
---@return number
function Math.randomRange(min, max) end

--- Rounds to optional decimal places
---@param v any
---@param decimals? any
---@return number
function Math.round(v, decimals) end

--- Safely evaluates an arithmetic/math expression without load()
---@param expr any
---@param vars? any
---@return number
function Math.eval(expr, vars) end

--- ============================================================================
--- Map — Dictionary / key-value table helpers
--- ============================================================================
---@class MapModule
Map = {}

--- Counts all key-value pairs in a dictionary table via pairs()
---@param tbl any
---@return number
function Map.size(tbl) end

--- ============================================================================
--- DateTime — Clock timestamps, formatting, and parsing
--- ============================================================================
---@class DateTimeModule
DateTime = {}

--- Current epoch time in milliseconds
---@return number
function DateTime.now() end

--- Current epoch time in seconds
---@return number
function DateTime.timestamp() end

--- Current ISO-8601 zoned timestamp string
---@return string
function DateTime.isoNow() end

--- Formats timestamp using Java DateTimeFormatter pattern
---@param epochMs? any
---@param pattern? any
---@return string
function DateTime.format(epochMs, pattern) end

--- Parses formatted date/time text into epoch milliseconds
---@param text any
---@param pattern? any
---@return number
function DateTime.parse(text, pattern) end

--- ============================================================================
--- TimeSpan — Duration unit conversion to milliseconds
--- ============================================================================
---@class TimeSpanModule
TimeSpan = {}

--- Returns n ms
---@param n any
---@return number
function TimeSpan.fromMillis(n) end

--- Converts seconds to ms
---@param n any
---@return number
function TimeSpan.fromSeconds(n) end

--- Converts minutes to ms
---@param n any
---@return number
function TimeSpan.fromMinutes(n) end

--- Converts hours to ms
---@param n any
---@return number
function TimeSpan.fromHours(n) end

--- Converts days to ms
---@param n any
---@return number
function TimeSpan.fromDays(n) end

--- Alias for fromMillis
---@param n any
---@return number
function TimeSpan.millis(n) end

--- Alias for fromSeconds
---@param n any
---@return number
function TimeSpan.seconds(n) end

--- Alias for fromMinutes
---@param n any
---@return number
function TimeSpan.minutes(n) end

--- Alias for fromHours
---@param n any
---@return number
function TimeSpan.hours(n) end

--- Alias for fromDays
---@param n any
---@return number
function TimeSpan.days(n) end

--- ============================================================================
--- Stopwatch — Monotonic elapsed-time measurement
--- ============================================================================
---@class StopwatchModule
Stopwatch = {}

--- Starts and returns a Stopwatch handle
---@return StopwatchHandle
function Stopwatch.start() end

--- ============================================================================
--- Regex — JVM regular expression matching, replacement, and splitting
--- ============================================================================
---@class RegexModule
Regex = {}

--- Finds first match {value, start, finish, groups} or nil
---@param text any
---@param pattern any
---@return table|nil
function Regex.match(text, pattern) end

--- Returns array of all matched substrings
---@param text any
---@param pattern any
---@return table
function Regex.findAll(text, pattern) end

--- Mobile-compatible alias for Regex.findAll(text, pattern)
---@param text any
---@param pattern any
---@return table
function Regex.matchAll(text, pattern) end

--- Replaces all regex matches
---@param text any
---@param pattern any
---@param replacement any
---@return string
function Regex.replace(text, pattern, replacement) end

--- Splits text by regex pattern into an array
---@param text any
---@param pattern any
---@return table
function Regex.split(text, pattern) end

--- Returns true if pattern matches anywhere in text
---@param text any
---@param pattern any
---@return boolean
function Regex.test(text, pattern) end

--- ============================================================================
--- Http — SSRF-hardened bounded HTTP/HTTPS client (10s max timeout)
--- ============================================================================
---@class HttpModule
Http = {}

--- Performs HTTP GET returning {ok, status, body, headers, error}
---@param url any
---@param opts? any
---@return table
function Http.get(url, opts) end

--- Performs HTTP POST returning {ok, status, body, headers, error}
---@param url any
---@param body? any
---@param opts? any
---@return table
function Http.post(url, body, opts) end

--- Performs HTTP PUT returning {ok, status, body, headers, error}
---@param url any
---@param body? any
---@param opts? any
---@return table
function Http.put(url, body, opts) end

--- Performs HTTP PATCH returning {ok, status, body, headers, error}
---@param url any
---@param body? any
---@param opts? any
---@return table
function Http.patch(url, body, opts) end

--- Performs HTTP DELETE returning {ok, status, body, headers, error}
---@param url any
---@param opts? any
---@return table
function Http.delete(url, opts) end

--- Performs HTTP request using {method, url, body?, headers?, timeoutMs?}
---@param opts any
---@return table
function Http.request(opts) end

--- ============================================================================
--- HTTP — Mobile-compatible alias for Http bounded HTTP/HTTPS client
--- ============================================================================
---@class HTTPModule
HTTP = {}

--- Performs HTTP GET returning {ok, status, body, headers, error}
---@param url any
---@param opts? any
---@return table
function HTTP.get(url, opts) end

--- Performs HTTP POST returning {ok, status, body, headers, error}
---@param url any
---@param body? any
---@param opts? any
---@return table
function HTTP.post(url, body, opts) end

--- Performs HTTP PUT returning {ok, status, body, headers, error}
---@param url any
---@param body? any
---@param opts? any
---@return table
function HTTP.put(url, body, opts) end

--- Performs HTTP PATCH returning {ok, status, body, headers, error}
---@param url any
---@param body? any
---@param opts? any
---@return table
function HTTP.patch(url, body, opts) end

--- Performs HTTP DELETE returning {ok, status, body, headers, error}
---@param url any
---@param opts? any
---@return table
function HTTP.delete(url, opts) end

--- Performs HTTP request using {method, url, body?, headers?, timeoutMs?}
---@param opts any
---@return table
function HTTP.request(opts) end

--- ============================================================================
--- File — Jailed file I/O restricted to the isolated macro workspace directory
--- ============================================================================
---@class FileModule
File = {}

--- Reads UTF-8 text from jailed file or nil
---@param relPath any
---@return string|nil
function File.read(relPath) end

--- Writes or appends UTF-8 text inside workspace
---@param relPath any
---@param content any
---@param append? any
---@return boolean
function File.write(relPath, content, append) end

--- Mobile-compatible alias for File.read(relPath)
---@param relPath any
---@return string|nil
function File.readText(relPath) end

--- Writes UTF-8 text inside workspace (truncating existing)
---@param relPath any
---@param content any
---@return boolean
function File.writeText(relPath, content) end

--- Appends UTF-8 text inside workspace
---@param relPath any
---@param content any
---@return boolean
function File.appendText(relPath, content) end

--- Reads jailed UTF-8 file lines into a 1-based Lua array or nil
---@param relPath any
---@return table|nil
function File.readLines(relPath) end

--- Checks whether jailed file exists
---@param relPath any
---@return boolean
function File.exists(relPath) end

--- Checks whether jailed workspace path is a directory
---@param relPath any
---@return boolean
function File.isDir(relPath) end

--- Deletes a regular file inside workspace
---@param relPath any
---@return boolean
function File.delete(relPath) end

--- Lists entries inside jailed directory or nil if missing
---@param relDir? any
---@return table|nil
function File.list(relDir) end

--- Recursively lists entries inside jailed directory with optional glob
---@param relDir? any
---@param glob? any
---@return table|nil
function File.listRecursive(relDir, glob) end

--- Computes SHA-256 hex digest of a jailed file
---@param relPath any
---@return string|nil
function File.hashSha256(relPath) end

--- Returns {exists, isDirectory, isFile, size, modifiedAtMs} or nil
---@param relPath any
---@return table|nil
function File.stat(relPath) end

--- Renames a file inside workspace
---@param fromRel any
---@param toRel any
---@return boolean
function File.rename(fromRel, toRel) end

--- Moves a file or directory inside workspace
---@param fromRel any
---@param toRel any
---@return boolean
function File.move(fromRel, toRel) end

--- Copies a file or directory inside workspace
---@param fromRel any
---@param toRel any
---@return boolean
function File.copy(fromRel, toRel) end

--- Creates a directory inside workspace
---@param relDir any
---@return boolean
function File.mkdir(relDir) end

--- Mobile-compatible alias for File.mkdir(relDir)
---@param relDir any
---@return boolean
function File.mkdirs(relDir) end

--- Encodes a snapshot, desktop frame, or Region to PNG/JPG inside workspace
---@param snapshotOrRegion any
---@param relPath any
---@param opts? any
---@return table
function File.saveSnapshot(snapshotOrRegion, relPath, opts) end

--- ============================================================================
--- Event — In-session pub/sub event bus
--- ============================================================================
---@class EventModule
Event = {}

--- Subscribes listener fn to event name
---@param name any
---@param fn any
---@return boolean
function Event.on(name, fn) end

--- Subscribes one-shot listener fn
---@param name any
---@param fn any
---@return boolean
function Event.once(name, fn) end

--- Unsubscribes listener or all listeners for name
---@param name any
---@param fn? any
---@return boolean
function Event.off(name, fn) end

--- Dispatches event and returns invoked listener count
---@param name any
---@param payload? any
---@return number
function Event.emit(name, payload) end

--- Clears listeners for name or all events
---@param name? any
---@return boolean
function Event.clear(name) end

--- ============================================================================
--- Metrics — Session counters, gauges, and latency timings
--- ============================================================================
---@class MetricsModule
Metrics = {}

--- Increments a named counter
---@param name any
---@param delta? any
---@return number
function Metrics.increment(name, delta) end

--- Sets a named gauge value
---@param name any
---@param value any
---@return number
function Metrics.gauge(name, value) end

--- Records a timing sample in ms
---@param name any
---@param ms any
---@return number
function Metrics.timing(name, ms) end

--- Returns {counters, gauges, timings, enabled}
---@return table
function Metrics.summary() end

--- Clears all recorded metrics
---@return boolean
function Metrics.reset() end

--- Enables or disables metrics collection
---@param enabled any
---@return boolean
function Metrics.setEnabled(enabled) end

--- Returns whether metrics collection is currently enabled
---@return boolean
function Metrics.isEnabled() end

--- ============================================================================
--- Sound — Desktop audio notification and custom sound playback
--- ============================================================================
---@class SoundModule
Sound = {}

--- Plays a desktop notification or custom sound asset
---@param asset? any
---@param durationMs? any
---@param repeatCount? any
---@param intervalMs? any
---@param sourceType? any
---@return boolean
function Sound.play(asset, durationMs, repeatCount, intervalMs, sourceType) end

--- ============================================================================
--- Hud — Floating on-screen HUD overlay labels
--- ============================================================================
---@class HudModule
Hud = {}

--- Shows a HUD overlay with optional position and style options
---@param key any
---@param text any
---@param opts? any
---@return boolean
function Hud.show(key, text, opts) end

--- Updates an existing HUD overlay text and style
---@param key any
---@param text any
---@param opts? any
---@return boolean
function Hud.update(key, text, opts) end

--- Hides a HUD overlay by key
---@param key any
---@return boolean
function Hud.hide(key) end

--- Disposes and removes a HUD overlay by key
---@param key any
---@return boolean
function Hud.dispose(key) end

--- ============================================================================
--- Panel — Desktop floating control panel positioning and opacity
--- ============================================================================
---@class PanelModule
Panel = {}

--- Controls desktop panel visibility, position, or opacity
---@param action any
---@param x? any
---@param y? any
---@param opacity? any
---@return boolean
function Panel.control(action, x, y, opacity) end

--- ============================================================================
--- Dialog — Interactive desktop input dialog prompts
--- ============================================================================
---@class DialogModule
Dialog = {}

--- Shows an input dialog and returns (valuesTableOrNil, outcome)
---@param title any
---@param fields? any
---@param opts? any
---@return table|nil
---@return string
function Dialog.show(title, fields, opts) end

--- ============================================================================
--- WebSocket — SSRF-hardened bounded WebSocket client
--- ============================================================================
---@class WebSocketModule
WebSocket = {}

--- Connects, sends optional message, and collects responses returning {ok, messages, first, count, error}
---@param opts any
---@return table
function WebSocket.exchange(opts) end

--- ============================================================================
--- Macro — Sub-macro invocation bridge
--- ============================================================================
---@class MacroModule
Macro = {}

--- Runs another desktop macro by ID or name
---@param targetIdOrName any
---@param params? any
---@param opts? any
---@return any
function Macro.run(targetIdOrName, params, opts) end

--- ============================================================================
--- Replay — Recorded macro gesture replay bridge
--- ============================================================================
---@class ReplayModule
Replay = {}

--- Replays a recorded gesture sequence
---@param id any
---@param speed? any
---@param repeatCount? any
---@param coordMode? any
---@return boolean
function Replay.play(id, speed, repeatCount, coordMode) end

--- ============================================================================
--- CSV — RFC-4180 CSV parsing and serialization
--- ============================================================================
---@class CSVModule
CSV = {}

--- Parses CSV text into rows or header-keyed row maps
---@param src any
---@param delimiter? any
---@param hasHeader? any
---@return table
function CSV.parse(src, delimiter, hasHeader) end

--- Serializes an array of row arrays or row maps to CSV text
---@param rows any
---@param delimiter? any
---@return string
function CSV.stringify(rows, delimiter) end

--- ============================================================================
--- Skill — Desktop Agent / MCP skill invocation bridge
--- ============================================================================
---@class SkillModule
Skill = {}

--- Invokes a registered desktop skill and returns its result table
---@param name any
---@param args? any
---@return table
function Skill.call(name, args) end

--- ============================================================================
--- Workflow — Shared session variables bridging No-Code blocks and Custom Lua Code
--- ============================================================================
---@class WorkflowModule
Workflow = {}

--- Reads a workflow variable
---@param name any
---@param default? any
---@return any
function Workflow.get(name, default) end

--- Writes a workflow variable
---@param name any
---@param value any
---@return boolean
function Workflow.set(name, value) end

--- Checks whether a workflow variable is set
---@param name any
---@return boolean
function Workflow.has(name) end

--- Removes a workflow variable
---@param name any
---@return boolean
function Workflow.delete(name) end

--- Returns snapshot table of all workflow variables
---@return table
function Workflow.all() end

--- ============================================================================
--- bit32 — Portable unsigned 32-bit bitwise operations
--- ============================================================================
---@class bit32Module
bit32 = {}

--- Bitwise AND
---@param ... any
---@return number
function bit32.band(...) end

--- Bitwise OR
---@param ... any
---@return number
function bit32.bor(...) end

--- Bitwise XOR
---@param ... any
---@return number
function bit32.bxor(...) end

--- Bitwise NOT (unsigned 32-bit)
---@param x any
---@return number
function bit32.bnot(x) end

--- Returns true if band(...) ~= 0
---@param ... any
---@return boolean
function bit32.btest(...) end

--- Logical left shift
---@param x any
---@param disp any
---@return number
function bit32.lshift(x, disp) end

--- Logical right shift
---@param x any
---@param disp any
---@return number
function bit32.rshift(x, disp) end

--- Arithmetic right shift
---@param x any
---@param disp any
---@return number
function bit32.arshift(x, disp) end

--- Left bit rotation
---@param x any
---@param disp any
---@return number
function bit32.lrotate(x, disp) end

--- Right bit rotation
---@param x any
---@param disp any
---@return number
function bit32.rrotate(x, disp) end

--- Extracts bit field
---@param n any
---@param field any
---@param width? any
---@return number
function bit32.extract(n, field, width) end

--- Replaces bit field
---@param n any
---@param v any
---@param field any
---@param width? any
---@return number
function bit32.replace(n, v, field, width) end

--- ============================================================================
--- utf8 — Portable Lua 5.3/5.4 UTF-8 library
--- ============================================================================
---@class utf8Module
---@field charpattern string UTF-8 character byte pattern
utf8 = {}

--- Encodes Unicode codepoints to UTF-8 string
---@param ... any
---@return string
function utf8.char(...) end

--- Iterates (bytePos, codepoint) pairs
---@param s any
---@return fun(): any
function utf8.codes(s) end

--- Returns codepoints in byte range
---@param s any
---@param i? any
---@param j? any
---@return number ...
function utf8.codepoint(s, i, j) end

--- Counts UTF-8 codepoints
---@param s any
---@param i? any
---@param j? any
---@return number|nil
function utf8.len(s, i, j) end

--- Finds byte offset of the n-th character
---@param s any
---@param n any
---@param i? any
---@return number|nil
function utf8.offset(s, n, i) end

--- Splits UTF-8 string into single-character array
---@param s any
---@return table
function utf8.chars(s) end

--- Character-indexed UTF-8 substring
---@param s any
---@param i any
---@param j? any
---@return string
function utf8.sub(s, i, j) end

--- Reverses UTF-8 characters safely
---@param s any
---@return string
function utf8.reverse(s) end

--- ============================================================================
--- System — Session logging, media keys, power status, desktop shortcuts, and monotonic clock utilities
--- ============================================================================
---@class SystemModule
System = {}

--- Logs space-separated values to the session log stream
---@param ... any
function System.log(...) end

--- Elapsed monotonic milliseconds since session start
---@return number
function System.monotonicTime() end

--- Returns {title, exe, id, windowClass, width, height} of focused window
---@return table
function System.activeWindow() end

--- Dispatches a Windows media/volume virtual key and returns its VK code
---@param cmd any
---@return number
function System.mediaKey(cmd) end

--- Locks the Windows workstation
---@return boolean
function System.lockWorkstation() end

--- Sends Win+D to show the desktop
---@return boolean
function System.showDesktop() end

--- Opens a folder in Windows Explorer
---@param path any
---@return boolean
function System.openFolder(path) end

--- Reveals and selects a file in Windows Explorer
---@param path any
---@return boolean
function System.revealFile(path) end

--- Returns {batteryPercent, isCharging, hasBattery}
---@return table
function System.powerStatus() end

--- Marks session paused and optionally waits cooperatively
---@param ms? any
---@return boolean
function System.pause(ms) end

--- Clears paused flag
---@return boolean
function System.resume() end

--- Returns whether session is paused
---@return boolean
function System.isPaused() end

--- Returns active target/screen width in pixels
---@return number
function System.screenWidth() end

--- Returns active target/screen height in pixels
---@return number
function System.screenHeight() end

--- Checks network interface status or probes an HTTP/HTTPS URL
---@param url? any
---@param allowLocal? any
---@return boolean
function System.isConnected(url, allowLocal) end

--- Shows a toast notification message in the session stream
---@param msg any
---@return boolean
function System.toast(msg) end

--- Writes text to the desktop clipboard
---@param text any
---@return boolean
function System.copyToClipboard(text) end

--- Reads text from the desktop clipboard
---@return string
function System.getFromClipboard() end

--- Sets master audio volume percentage (0..100)
---@param percent any
---@return boolean
function System.setVolume(percent) end

--- Returns master audio volume percentage (0..100)
---@return number
function System.getVolume() end

--- Opens an allowlisted URL via the host window control adapter
---@param url any
---@return boolean
function System.openUrl(url) end

--- ============================================================================
--- Crypto — Pure-JVM cryptographic hashing, HMAC, Base64/Hex encoding, SecureRandom, UUID, and constant-time comparison
--- ============================================================================
---@class CryptoModule
Crypto = {}

--- Computes lowercase hex MD5 digest of UTF-8 text
---@param text any
---@return string
function Crypto.md5(text) end

--- Computes lowercase hex SHA-1 digest of UTF-8 text
---@param text any
---@return string
function Crypto.sha1(text) end

--- Computes lowercase hex SHA-256 digest of UTF-8 text
---@param text any
---@return string
function Crypto.sha256(text) end

--- Computes lowercase hex SHA-384 digest of UTF-8 text
---@param text any
---@return string
function Crypto.sha384(text) end

--- Computes lowercase hex SHA-512 digest of UTF-8 text
---@param text any
---@return string
function Crypto.sha512(text) end

--- Computes lowercase hex digest using md5/sha1/sha256/sha384/sha512
---@param algorithm any
---@param text any
---@return string
function Crypto.hash(algorithm, text) end

--- Computes lowercase hex HMAC-SHA256 authentication tag
---@param key any
---@param text any
---@return string
function Crypto.hmacSha256(key, text) end

--- Computes lowercase hex HMAC-SHA512 authentication tag
---@param key any
---@param text any
---@return string
function Crypto.hmacSha512(key, text) end

--- Encodes UTF-8 text as Base64
---@param text any
---@return string
function Crypto.base64Encode(text) end

--- Decodes Base64 string to UTF-8 text
---@param text any
---@return string
function Crypto.base64Decode(text) end

--- Encodes UTF-8 text bytes as lowercase hex
---@param text any
---@return string
function Crypto.hexEncode(text) end

--- Decodes hex string to UTF-8 text
---@param text any
---@return string
function Crypto.hexDecode(text) end

--- Generates cryptographically secure random hex (1..4096 bytes)
---@param byteCount? any
---@return string
function Crypto.randomHex(byteCount) end

--- Generates a random RFC-4122 v4 UUID string
---@return string
function Crypto.uuid() end

--- Compares two strings in constant time
---@param a any
---@param b any
---@return boolean
function Crypto.constantTimeEquals(a, b) end

--- ============================================================================
--- Num — OCR number normalization, safe arithmetic question solving, and numeric helpers
--- ============================================================================
---@class NumModule
Num = {}

--- Normalizes OCR digit confusions (O->0, l/I->1) and parses number or nil
---@param text any
---@return number|nil
function Num.parseOcr(text) end

--- Safely parses and solves simple arithmetic questions returning number or nil
---@param text any
---@return number|nil
function Num.solveMathQuestion(text) end

--- Clamps value into [minVal, maxVal]
---@param value any
---@param minVal any
---@param maxVal any
---@return number
function Num.clamp(value, minVal, maxVal) end

--- Rounds value to optional decimal places (0..12)
---@param value any
---@param decimals? any
---@return number
function Num.round(value, decimals) end

--- Linearly interpolates between a and b by t
---@param a any
---@param b any
---@param t any
---@return number
function Num.lerp(a, b, t) end

--- Returns true when value is a finite number
---@param value any
---@return boolean
function Num.isFinite(value) end

--- ============================================================================
--- Array — 1-based Lua array manipulation helpers
--- ============================================================================
---@class ArrayModule
Array = {}

--- Returns array length #tbl
---@param tbl any
---@return number
function Array.length(tbl) end

--- Returns true if value exists in array
---@param tbl any
---@param value any
---@return boolean
function Array.contains(tbl, value) end

--- Returns 1-based index of value in array or -1
---@param tbl any
---@param value any
---@return number
function Array.indexOf(tbl, value) end

--- Appends value to array and returns new length
---@param tbl any
---@param value any
---@return number
function Array.push(tbl, value) end

--- Removes and returns the last array element or nil
---@param tbl any
---@return any
function Array.pop(tbl) end

--- Returns 1-based inclusive subarray copy
---@param tbl any
---@param startIdx? any
---@param endIdx? any
---@return table
function Array.slice(tbl, startIdx, endIdx) end

--- Returns reversed copy of array
---@param tbl any
---@return table
function Array.reverse(tbl) end

--- Joins array elements into a string separated by sep
---@param tbl any
---@param sep? any
---@return string
function Array.join(tbl, sep) end

--- Returns deduplicated copy of array preserving order
---@param tbl any
---@return table
function Array.unique(tbl) end

--- ============================================================================
--- Humanize — Human-like pointer and timing jitter helpers
--- ============================================================================
---@class HumanizeModule
Humanize = {}

--- Sets humanization intensity (0.0..1.0 or 'off'/'low'/'medium'/'high')
---@param level any
---@return number
function Humanize.setLevel(level) end

--- Returns current humanization intensity (0.0..1.0)
---@return number
function Humanize.getLevel() end

--- Returns jittered {x, y} point within radiusPx disk
---@param x any
---@param y any
---@param radiusPx? any
---@return table
function Humanize.jitterPoint(x, y, radiusPx) end

--- Returns non-negative jittered delay in milliseconds
---@param baseMs any
---@param spreadMs? any
---@return number
function Humanize.jitterDelay(baseMs, spreadMs) end

--- ============================================================================
--- mh — Macro Handler built-in Magic Text token resolution helpers
--- ============================================================================
---@class mhModule
mh = {}

--- Resolves standard Magic Text tokens (time.*, random.*, clipboard.text, runtime.os) or nil
---@param tokenId any
---@return string|nil
function mh.token(tokenId) end

--- ============================================================================
--- Desktop — Flagship Windows desktop-exclusive automation APIs (process control, file watch, ZIP archive, system monitor, env vars, HKCU registry, notifications, hotkey/clipboard watch, multi-monitor, time scheduler, CSV/TSV table query)
--- ============================================================================
---@class DesktopModule
Desktop = {}

--- Checks, lists, waits for, or safely terminates local processes returning {matched, value, message}
---@param opts any
---@return table
function Desktop.processControl(opts) end

--- Watches a workspace directory for matching file events returning {matched, file, event}
---@param opts any
---@return table
function Desktop.fileWatch(opts) end

--- Creates, safely extracts (Zip-Slip & bomb protected), or lists ZIP archives inside workspace returning {matched, value}
---@param opts any
---@return table
function Desktop.archiveZip(opts) end

--- Samples CPU, RAM, disk, idle, or uptime metrics and checks optional thresholds returning {matched, value, numeric}
---@param opts any
---@return table
function Desktop.systemMonitor(opts) end

--- Reads environment variables, resolves standard Windows folders, expands %VAR% templates, or lists env key names
---@param opts any
---@return string
function Desktop.envVar(opts) end

--- Performs HKCU-scoped registry read/write/delete/exists operations returning {matched, value, error}
---@param opts any
---@return table
function Desktop.registryOp(opts) end

--- Shows a desktop notification or toast fallback
---@param optsOrTitle any
---@param message? any
---@param level? any
---@param durationMs? any
---@return boolean
function Desktop.desktopNotification(optsOrTitle, message, level, durationMs) end

--- Cooperatively waits for a global hotkey press returning {matched, value}
---@param opts any
---@return table
function Desktop.hotkeyWait(opts) end

--- Waits for clipboard change/match or clears clipboard returning {matched, value}
---@param opts any
---@return table
function Desktop.clipboardWatch(opts) end

--- Lists monitors, reads monitor bounds, moves windows across monitors, or captures a monitor returning {matched, value, message}
---@param opts any
---@return table
function Desktop.multiMonitor(opts) end

--- Waits cooperatively until a wall-clock target time and optional weekday returning {matched, value}
---@param opts any
---@return table
function Desktop.waitUntilTime(opts) end

--- Filters, sorts, looks up, aggregates, appends, or counts RFC-4180 CSV/TSV tables returning {matched, value}
---@param opts any
---@return table
function Desktop.tableQuery(opts) end

--- ============================================================================
--- os — Safe sandboxed OS time subset (clock, time, date, difftime only)
--- ============================================================================
---@class osModule
os = {}

--- Elapsed CPU/session seconds since sandbox startup
---@return number
function os.clock() end

--- Current or specified epoch timestamp in seconds
---@param dateTable? table
---@return number
function os.time(dateTable) end

--- Formats epoch timestamp or returns *t calendar table
---@param format? any
---@param time? any
---@return string|table
function os.date(format, time) end

--- Returns difference t2 - t1 in seconds
---@param t2 any
---@param t1 any
---@return number
function os.difftime(t2, t1) end

