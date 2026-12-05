'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "ab511c42388d23b6605dc10d8bb6fa31",
"assets/AssetManifest.bin.json": "c45f692a5983c7c74d70a0c0095f0a6a",
"assets/AssetManifest.json": "3c0a3136314e9b2266e11c173be578d4",
"assets/assets/apps/embloof.png": "a31ba33d4b7ab4389dae6212f0796b9f",
"assets/assets/apps/heema.png": "b362fd36d53fcc42d35222188c1d488a",
"assets/assets/apps/madhura.png": "17347d175ca58d9ef07c95d9ae9a5ec9",
"assets/assets/apps/notes.png": "dc7302f0a712b0ea79eca7c8be74ab12",
"assets/assets/apps/secured_space.png": "589cab0ed08ae7343c6b41ce9b164b99",
"assets/assets/apps/smart_sect.png": "6f8407c2f5ecbad1c6320464ab409ca3",
"assets/assets/apps/workspace_manager.png": "f06956fefd5317ed6bda9a8d8a31d4d8",
"assets/assets/data/projects.json": "1d49350ada3beae9f43c0ba94985b712",
"assets/assets/icons/Actual%2520Design.pdf": "74bec89f82dbdb0ff7c3b27252bf2dea",
"assets/assets/icons/basketball_player.png": "58f5b42b54e457f7305b99f72bfddeb6",
"assets/assets/icons/brain.png": "553a2de5e16bce5b5cf885cc6927aaa5",
"assets/assets/icons/coder.png": "d469486028735a855ec507bd95813c36",
"assets/assets/icons/coffee.png": "17c63a54dabcc78ff632278216e17415",
"assets/assets/icons/globe.png": "ad00effe819bef9fb97dcc3184067668",
"assets/assets/icons/mdi_github.svg": "326e390c9c9c9461b44230fd561ce6ae",
"assets/assets/icons/mdi_linkedin.svg": "2e7e4f01fa8d575e5456f782d1194062",
"assets/assets/images/abhay.png": "643c21fc4520a431755b0a15debda7cb",
"assets/assets/images/embloof.png": "31c4ef1edf25302aeaed1471b2922972",
"assets/assets/images/heema.png": "b362fd36d53fcc42d35222188c1d488a",
"assets/assets/images/mission.png": "ee6179e5f81a4ea8bca6a94bc54465c5",
"assets/assets/images/pc-cooler.png": "bcdda79b18f8f8abae7e3491f90180ac",
"assets/assets/images/smart_sect.png": "9610aaca688d9420e7e89506eb94d91c",
"assets/assets/logo/logo.png": "34152f40f0c9556735c9f2727cfeb981",
"assets/assets/projects/assure-acres/01-website.webp": "146a7d4727f55c8166473ee3b9b5a4b8",
"assets/assets/projects/duefree/01-home-desktop.webp": "cc17e5d9f95e1b7f1a148fa4ff0bdd6d",
"assets/assets/projects/duefree/02-home-phone.webp": "9c16a0bcf34fa73b6fdac4b62a325ed7",
"assets/assets/projects/duefree/03-app-screens.webp": "4b5f7c4681bebb906701323250529c45",
"assets/assets/projects/duefree/04-try-a-split.webp": "47d06e7a9a0d5f96c2e0670ccf17a5cc",
"assets/assets/projects/duefree/05-how-it-works.webp": "19c03238dc3ab2addc0074313261632b",
"assets/assets/projects/duefree/06-pricing-and-plus.webp": "9e9ff3cbd8b4ebc34ee8d0fd2183f19a",
"assets/assets/projects/duefree/07-privacy.webp": "c329e66efe17b53edcaef05c8590c837",
"assets/assets/projects/duefree/08-try-a-split-phone.webp": "b881858af363f0b32dcd5775a948f214",
"assets/assets/projects/embloof/01-dashboard.webp": "5262a553870956467b1283fc8a97bdb7",
"assets/assets/projects/embloof/02-embloof.webp": "ebc96146145ab219cd8a636e92257610",
"assets/assets/projects/heema/01-heema.webp": "5f433f684e5622a0cf4974606a90c028",
"assets/assets/projects/longai/01-home-desktop.webp": "13fab4762e2dcc1e9c554776dcaf5b27",
"assets/assets/projects/longai/02-home-phone.webp": "a410aff2ff0053462cc1d0b8cc290781",
"assets/assets/projects/longai/03-work-desktop.webp": "58ae1e0fcd9f010a9453ac5eb670153b",
"assets/assets/projects/longai/04-project-madhura-desktop.webp": "06eb39c6e4418dc97577d6a1db8ce0c0",
"assets/assets/projects/longai/05-project-smart-sect-desktop.webp": "f0a0eeab5a3fde2f1f7f28c2d8b63052",
"assets/assets/projects/longai/06-contact-desktop.webp": "da1553feaf3d94e9d376b7af51380d1c",
"assets/assets/projects/madhura/01-hero.webp": "37c2abf01bf59ac049ad3b8531bde234",
"assets/assets/projects/madhura/02-plan-your-next-hour.webp": "1bbb31920dc4f53eff76f8c467279cb5",
"assets/assets/projects/madhura/03-check-ins.webp": "af1789febfb7f2fabf3239ad7f6df31a",
"assets/assets/projects/madhura/04-habits.webp": "eda17b9bf2dff227baf06f7af1353f93",
"assets/assets/projects/madhura/05-insights.webp": "f8d1ecca65cc3389795f20f74d8f9350",
"assets/assets/projects/madhura/06-accountability.webp": "ced4c0cb1422bd3e4eb988070901e93d",
"assets/assets/projects/madhura/07-windows-macos-linux.webp": "26c250f10e35b2cfb6e92ea039f5919e",
"assets/assets/projects/madhura/08-plan-your-next-hour.webp": "8879d595c96e115debe012dba371e191",
"assets/assets/projects/madhura/09-session-complete.webp": "8febb1ae5b9fb278f8b7360b6275bd6f",
"assets/assets/projects/madhura/10-habits.webp": "7ae7d10913128ec34533be3d941f5af4",
"assets/assets/projects/madhura/11-insights.webp": "de44387357c93fae079b0b4eba2e9bc4",
"assets/assets/projects/madhura/12-light-theme.webp": "3bb68664039853f11b8f9b50aca26fb0",
"assets/assets/projects/pc-cooler/01-hero.webp": "2fce6069145a054479a7619e4a785c97",
"assets/assets/projects/pc-cooler/02-modes.webp": "bb55b969980124b2bb52c6619140430c",
"assets/assets/projects/pc-cooler/03-glide.webp": "09c27e592791ac4f1d07bdcce57f51f8",
"assets/assets/projects/pc-cooler/04-mode-editor-and-hotkeys.webp": "a004f726b39ba6d5d98bfcc532c70348",
"assets/assets/projects/pc-cooler/05-app-rules.webp": "f0dfc4cab6632e76bccbef36205d1441",
"assets/assets/projects/pc-cooler/06-insights.webp": "26da370dcc02b7c79a03852800a0e17a",
"assets/assets/projects/pc-cooler/07-cpu-range.webp": "2fed65a38f577d3619b295092683fced",
"assets/assets/projects/pc-cooler/08-automatic-game-mode.webp": "cdcadf0e5aed0c898a00883028746b9f",
"assets/assets/projects/pc-cooler/09-share-plans.webp": "4b995020906ff8d5152ee897ee22f993",
"assets/assets/projects/pc-cooler/10-dashboard.webp": "9e453fd5a6d3938cbc881f3e03ed827c",
"assets/assets/projects/pc-cooler/11-light-theme.webp": "8fbf3878574d599ab3edc2bf12bcfa41",
"assets/assets/projects/scifi-notes/01-notes.webp": "033e1fd24a217b4aa0195c636c658b60",
"assets/assets/projects/smart-sect/01-hero.webp": "34a043733d149d1f98f673145d177c86",
"assets/assets/projects/smart-sect/02-fan.webp": "14cb844647006b240122f911e18de142",
"assets/assets/projects/smart-sect/03-perspective.webp": "da81a1b6d7be92e02f4f9b2388fdde65",
"assets/assets/projects/smart-sect/04-phone-to-desktop.webp": "bd91b1ba7f28fbe9ca3931ddfc01f371",
"assets/assets/projects/smart-sect/05-light-dark.webp": "02a6d5f0263dc05e38da9f0c1f1dc720",
"assets/assets/projects/smart-sect/06-feat-opportunities.webp": "c1af84dd3cd2209162fe0522a9bcd42a",
"assets/assets/projects/smart-sect/07-feat-jobs.webp": "f153a17a8602c922b2fae0bf6c9a34a4",
"assets/assets/projects/smart-sect/08-feat-learn.webp": "9b369f11ccaddcfbc75557057696c0fc",
"assets/assets/projects/smart-sect/09-feat-roadmap.webp": "22a315f68e2d1fb73ed4ade4f4e65507",
"assets/assets/projects/smart-sect/10-feat-ats.webp": "6b919d938ebfacb0199b5a18219706be",
"assets/assets/projects/smart-sect/11-feat-profile.webp": "af294ef86824f2e2b97a432446fab429",
"assets/assets/projects/smart-sect/12-screen-home.webp": "98910add07b1a294f9bd77e7eaf05b5c",
"assets/assets/projects/smart-sect/13-screen-jobs.webp": "400f6a8048ab3c653ddbaae0906d7b63",
"assets/assets/projects/smart-sect/14-screen-roadmap.webp": "4959ac1e1e5ef7d75cf2f4f9dfd9b3db",
"assets/assets/projects/smart-sect/15-screen-profile.webp": "264fe98e9f09a627cd66aba48b0d41d1",
"assets/assets/projects/smart-sect/16-screen-ats.webp": "ede5041077f3daa36662450e9c11c80a",
"assets/assets/projects/smart-sect/17-screen-learn.webp": "f28a0ee04f4568024475522648727cfb",
"assets/assets/projects/smart-sect-web/01-hero.webp": "e178e8ff548091cb718f55783317cca1",
"assets/assets/projects/smart-sect-web/02-story-pages.webp": "b8d0f8b2cb742db37e87b9736589fc44",
"assets/assets/projects/smart-sect-web/03-story-how-it-works.webp": "a6fc79e6bb55afa363aabb0929ffc07e",
"assets/assets/projects/smart-sect-web/04-story-desktop.webp": "fa4458f6383e71f099cae1e45e1a917c",
"assets/assets/projects/smart-sect-web/05-portals.webp": "25c13f5b5a23ed8655318b69bfc368c5",
"assets/assets/projects/smart-sect-web/06-college-portal.webp": "39ec28e47f40fc9ce7c442c3d46efea4",
"assets/assets/projects/smart-sect-web/07-light-dark-desktop.webp": "8883581969258153b9a3f929db4151ce",
"assets/assets/projects/spacia/01-secured_space.webp": "3fc76b5b40d149753a1cdba3930a0b6c",
"assets/assets/projects/suteble/01-storefront.webp": "9b20f9e23ed6c3364da153b0193b9113",
"assets/assets/projects/workspace-manager/01-hero.webp": "6740fb21b2ca72d2e910770e467ad1da",
"assets/assets/projects/workspace-manager/02-dock-and-desktops.webp": "11339a38784f2a45ebe40d488bcef1fc",
"assets/assets/projects/workspace-manager/03-quick-panel.webp": "69f92c251f1b1ba9e95fa18de5ae6b9c",
"assets/assets/projects/workspace-manager/04-macro-deck.webp": "bdf32d09e5a1c175dd007ccb29843eb4",
"assets/assets/projects/workspace-manager/05-workspaces-and-obs.webp": "4bc78455e20eab7514104f8bd7b1ca97",
"assets/assets/projects/workspace-manager/06-insights.webp": "1dceeaf34fde5d87e5e7c8f6f044b91a",
"assets/assets/projects/workspace-manager/07-shortcuts-and-cli.webp": "217083a77d7ac4a5749bdf04c7212462",
"assets/assets/projects/workspace-manager/08-desktops-and-dock.webp": "ce8379c1d1d12679321c5897cc103140",
"assets/assets/projects/workspace-manager/09-macro-deck.webp": "62b28676f831e2b95d4f3dbcc285a306",
"assets/assets/projects/workspace-manager/10-light-theme.webp": "70aacd8d8efad0d192dafb570c5d04ae",
"assets/assets/resume/AbhayGaur%2520cv2026.pdf": "b3e8d396c48a93a10677c68341115374",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "e0171c0d646e2dfac41694b401de8034",
"assets/NOTICES": "2ec96402d4933612f23a45a24cbe1cc8",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "cf652bfcb769d3a1475ef2e681cb296d",
"canvaskit/canvaskit.wasm": "2f053397f614d475e570d44f80653160",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "dd0639cede41313568f23adab0d59d69",
"canvaskit/chromium/canvaskit.wasm": "6283f2e30f9fbfea919aea255d69c768",
"canvaskit/skwasm.js": "bb7f9a4f8e1315e306e274ee39c92280",
"canvaskit/skwasm.js.symbols": "e00ad292d7142f4e5ed8832aac7a8cdc",
"canvaskit/skwasm.wasm": "7859bbbb10484220145487e228e46926",
"canvaskit/skwasm_heavy.js": "ff62b0ccde0d87bb610723a5276bfcfc",
"canvaskit/skwasm_heavy.js.symbols": "ffae643d20705177ab25d85913fe7d3b",
"canvaskit/skwasm_heavy.wasm": "5d7d4249bb9165bd1fcfe02d801f0e5c",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "bc1a95bcf0d7cf20464b515c84876fb2",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "0a88c9b87e135a6669f9c7696db9bf81",
"/": "0a88c9b87e135a6669f9c7696db9bf81",
"main.dart.js": "597c74394329cc7e8f4dcf932f892550",
"manifest.json": "e74af8957b5899dc6da961caee768ec9",
"version.json": "009c9e65172e010890f7f65fde438006"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
