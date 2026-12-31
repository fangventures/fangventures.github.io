# Fang Ventures

**Game Studio · AI Research Lab · Investments**

We take fun seriously—and fund what’s next. 💡

Fang Ventures builds games and apps that make life better, explores frontier AI, and invests in bold ideas.

[Visit fang.ventures](https://fang.ventures)

<!-- Author: Victor Fang, 2026. -->

## Game studio pages

- [Portfolio](https://fang.ventures/games/)
- [Team & careers](https://fang.ventures/team/) — We’re hiring for Growth.
- [Rocket Car Landing](https://fang.ventures/rocketcarlanding/) — [Available on the App Store](https://apps.apple.com/us/app/rocket-car-landing/id6826474921) · [Get it on Google Play](https://play.google.com/store/apps/details?id=com.fangventures.rocketcarlanding)
  - [Support](https://fang.ventures/rocketcarlanding/support.html) · [Privacy](https://fang.ventures/rocketcarlanding/privacy.html) · [Terms](https://fang.ventures/rocketcarlanding/terms.html)
- [Rocket Loader: 3D Cargo Sort](https://fang.ventures/rocket-loader/) — [Get it on Google Play](https://play.google.com/store/apps/details?id=com.fangventures.rocketloader) · [Download on the App Store](https://apps.apple.com/us/app/rocket-loader-3d-cargo-sort/id6846125635).
  - [Support](https://fang.ventures/rocket-loader/support.html) · [Privacy](https://fang.ventures/rocket-loader/privacy.html) · [Terms](https://fang.ventures/rocket-loader/terms.html) · [Legal](https://fang.ventures/rocket-loader/legal.html)
- [Hurricane Hero](https://fang.ventures/hurricanehero/) — [Download on the App Store](https://apps.apple.com/us/app/hurricane-hero/id6824660926)
- [Arrow Neon](https://fang.ventures/arrow-neon/) — [Download on the App Store](https://apps.apple.com/us/app/arrow-neon/id6825357648)
- [Word Porch](https://fang.ventures/word-porch/) — [Available on the App Store](https://apps.apple.com/us/app/word-porch/id6826064587) · [Get it on Google Play](https://play.google.com/store/apps/details?id=com.fangventuresglobal.wordporch)
- [Voynich Myth](https://fang.ventures/voynich-myth/) — [Join the iPhone beta on TestFlight](https://testflight.apple.com/join/Mt3bxbPR) or try Turning Script on the game page. App Store and Google Play releases are coming soon. [Privacy Policy](https://fang.ventures/voynich/privacy.html) · [Terms of Service](https://fang.ventures/voynich/terms.html) · [Support](https://fang.ventures/voynich/support.html) · [Legal & Contact](https://fang.ventures/voynich/legal.html)

Static pages include game artwork, videos, support and privacy documents. Shared studio branding is in `games/studio-brand.css`. The existing homepage, fonts and assets are preserved.

## Verified store availability

The [FangVentures Google Play profile](https://play.google.com/store/apps/developer?id=FangVentures) lists Rocket Car Landing, Word Porch and Rocket Loader (verified December 11, 2026). The [Apple developer page](https://apps.apple.com/us/developer/fang-ventures-global-llc/id6824660928) lists Rocket Car Landing, Word Porch, Hurricane Hero and Arrow Neon. Rocket Loader’s public listing was separately verified on December 11, 2026 through Apple’s catalog and App Store page. These five released games have a public store listing, but not all five are on both platforms. Hurricane Hero and Arrow Neon do not currently appear in the Google Play catalog; Rocket Loader version 1.0 is now publicly available on the App Store for iPhone and iPad.

Verified download links appear on the homepage, portfolio, each game landing page and all game support/privacy/terms/legal footers. Public App Store links replace the old Hurricane Hero and Arrow Neon TestFlight invitations. Store availability can vary by country and device. Keep the static HTML links and JSON-LD in sync when a new platform is released; Word Porch no longer uses a JavaScript availability override.

## Rocket Loader gameplay gallery

The Rocket Loader landing page presents Earth, Moon and Mars using unchanged native Android screenshots, the promotional hero illustration, and an AI-illustrated Moon launch GIF. The original launch capture remains available beside the GIF; source artwork, generation prompts, and rendering instructions are in `rocket-loader/assets/moon-launch-animation-v1.md`. Screenshot links open an accessible dialog with an original-image link; without JavaScript they open the original image directly. Source filenames, capture details and SHA-256 hashes are recorded in `rocket-loader/assets/MEDIA_CREDITS.txt`. The screenshots retain their real game UI, including ad/ad-free states.

## Rocket Loader App Store release

Public App Store listing: https://apps.apple.com/us/app/rocket-loader-3d-cargo-sort/id6846125635

Verified December 11, 2026 using Apple’s public lookup catalog (app ID **6846125635**, version **1.0**, seller **Fang Ventures Global LLC**, price **Free**) and the live App Store page. The listing supports iPhone and iPad and requires iOS/iPadOS 15.0 or later. App Store purchases remain optional; availability can vary by country and device.

The App Store link replaces the previous TestFlight invitation on the homepage, games portfolio, Rocket Loader hero and closing CTA, support/download guidance, and every Rocket Loader footer. Search/social metadata and VideoGame JSON-LD now include iPhone, iPad and Android. The Android links and recently added launch animation are preserved.

Historical context: build 1.0 (5) was previously submitted to the Rocket Loader Public Beta group, so the earlier website used “in review” labels. Public App Store distribution now supersedes that download guidance; this update does not assert a separate TestFlight review outcome.

## Messaging and social preview artwork

All six game landing pages and existing support/privacy/terms/legal pages (26 pages) declare a single, static Open Graph image and matching X/Twitter large-image card. Previews use polished promotional artwork, never gameplay screenshots. Each page also includes the image MIME type, dimensions, descriptive alternative text, and an `image_src` fallback. The metadata is delivered in the initial HTML, before styles and scripts, so Messages does not need JavaScript. Game JSON-LD primary images match; screenshot galleries remain unchanged.

The inventory, source artwork, dimensions, hashes, and covered pages are recorded in [`assets/games/share-previews.json`](assets/games/share-previews.json). The new JPEG exports preserve the original artwork without cropping. Rocket Loader reuses its approved Earth/Moon/Mars banner. Word Porch uses the scenic San Francisco artwork rather than the old banner containing the previous website address.

When artwork changes, publish a new image filename, then update all pages in that game's inventory. Verify the public HTML and image URLs return HTTP 200 without authentication, with matching dimensions and image MIME types. Follow [Apple's Messages link-preview guidance](https://developer.apple.com/documentation/technotes/tn3156-create-rich-previews-for-messages). Messaging apps control final rendering and caching; already-sent previews may retain their earlier image. These tags control fang.ventures links, not Apple or Google store URLs.
