# pub cache base
$pubCache = Join-Path $env:LOCALAPPDATA 'Pub\Cache\hosted\pub.dev'

# # drift と sqlite3 のバージョン確認（プロジェクト側）
# Select-String -Path .\pubspec.lock -Pattern 'name: sqlite3|name: drift|^  drift:' -Context 0,2
# # または簡単に中身を表示
# Get-Content .\pubspec.lock | Select-String -Pattern 'sqlite3|drift'

# search for sqlite3.wasm
$sqlite3_wasms= Get-ChildItem -Path $pubCache -Recurse -Filter 'sqlite3.wasm' -ErrorAction SilentlyContinue | Sort-Object FullName -Descending
$sqlite3_wasms | Select-Object FullName, Length | Format-Table -AutoSize
$wasmPath = $sqlite3_wasms[0].FullName

Copy-Item -Path $wasmPath -Destination '.\web\sqlite3.wasm' -Force


# search for drift_worker.js
$drift_workers = Get-ChildItem -Path $pubCache -Recurse -Filter 'drift_worker.js' -ErrorAction SilentlyContinue | Sort-Object FullName -Descending
$drift_workers | Select-Object FullName, Length | Format-Table -AutoSize
$workerPath = $drift_workers[0].FullName

Copy-Item -Path $workerPath -Destination '.\web\drift_worker.js' -Force

