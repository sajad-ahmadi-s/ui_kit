"""Package the gallery's Flutter web build as a single offline HTML file."""

import argparse
import base64
import json
import mimetypes
from pathlib import Path


PAGE = """<!doctype html>
<html lang="en">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>UI kit gallery</title>
<style>
  body { margin: 0; font: 1rem system-ui, sans-serif; }
  #startup { margin: 2rem; }
</style>
<p id="startup" role="status">Loading the UI kit gallery…</p>
<script type="application/json" id="resources">
__RESOURCES__
</script>
<script>
__FLUTTER_BOOTSTRAP__
</script>
<script type="module">
const source = document.getElementById('resources');
const resources = JSON.parse(source.textContent);
source.remove();
const startup = document.getElementById('startup');
const assetBase = new URL('https://ui-kit.invalid/');

function bytes(encoded) {
  return Uint8Array.from(atob(encoded), character => character.charCodeAt(0));
}

function blob(path) {
  const [type, encoded] = resources[path];
  return new Blob([bytes(encoded)], {type});
}

const originalFetch = window.fetch.bind(window);
window.fetch = (input, init) => {
  const url = new URL(input instanceof Request ? input.url : input, location.href);
  if (url.origin !== assetBase.origin) return originalFetch(input, init);
  const path = decodeURIComponent(url.pathname.slice(1));
  if (!Object.hasOwn(resources, path)) {
    return Promise.resolve(new Response(null, {status: 404}));
  }
  const body = blob(path);
  return Promise.resolve(new Response(body, {
    headers: {'Content-Type': body.type},
  }));
};

async function start() {
  const moduleUrl = URL.createObjectURL(blob('canvaskit/canvaskit.js'));
  const {default: createCanvasKit} = await import(moduleUrl);
  const wasmModule = await WebAssembly.compile(
    bytes(resources['canvaskit/canvaskit.wasm'][1]),
  );
  window.flutterCanvasKit = await createCanvasKit({
    instantiateWasm(imports, receiveInstance) {
      const instance = new WebAssembly.Instance(wasmModule, imports);
      receiveInstance(instance);
      return instance.exports;
    },
  });
  URL.revokeObjectURL(moduleUrl);

  const appUrl = URL.createObjectURL(blob('main.dart.js'));
  window._flutter.buildConfig.builds[0].mainJsPath = appUrl;
  await window._flutter.loader.load({
    config: {
      assetBase: assetBase.href,
      fontFallbackBaseUrl: new URL('fonts/', assetBase).href,
    },
    onEntrypointLoaded: async initializer => {
      try {
        const app = await initializer.initializeEngine({
          assetBase: assetBase.href,
          fontFallbackBaseUrl: new URL('fonts/', assetBase).href,
        });
        await app.runApp();
        startup.remove();
        URL.revokeObjectURL(appUrl);
      } catch (error) {
        showError(error);
      }
    },
  });
}

function showError(error) {
  startup.textContent = 'The UI kit gallery could not start. Try opening this file in a current browser.';
  console.error(error);
}

start().catch(showError);
</script>
</html>
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path, help="Flutter JavaScript web build directory")
    parser.add_argument("output", type=Path, help="Standalone HTML output path")
    args = parser.parse_args()

    bootstrap = (args.build / "flutter_bootstrap.js").read_text()
    bootstrap, marker, _ = bootstrap.rpartition("_flutter.loader.load(")
    if not marker:
        parser.error("Could not find the generated Flutter loader call")

    asset_paths = sorted(
        path.relative_to(args.build).as_posix()
        for path in (args.build / "assets").rglob("*")
        if path.is_file()
    )
    paths = [
        "main.dart.js",
        "canvaskit/canvaskit.js",
        "canvaskit/canvaskit.wasm",
        *asset_paths,
    ]
    resources = {}
    for path in paths:
        media_type = mimetypes.guess_type(path)[0] or "application/octet-stream"
        if path.endswith(".js"):
            media_type = "text/javascript"
        content = (args.build / path).read_bytes()
        resources[path] = [media_type, base64.b64encode(content).decode("ascii")]

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(
        PAGE.replace("__RESOURCES__", json.dumps(resources, separators=(",", ":")))
        .replace("__FLUTTER_BOOTSTRAP__", bootstrap),
        encoding="utf-8",
    )


if __name__ == "__main__":
    main()
