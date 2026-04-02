$ErrorActionPreference = 'Stop'

$path = Join-Path $PSScriptRoot 'index.html'
$html = Get-Content -Path $path -Raw
$failures = New-Object System.Collections.Generic.List[string]

function Assert-Contains {
  param(
    [string]$Pattern,
    [string]$Message
  )

  if ($html -notmatch $Pattern) {
    $failures.Add($Message)
  }
}

function Assert-NotContains {
  param(
    [string]$Pattern,
    [string]$Message
  )

  if ($html -match $Pattern) {
    $failures.Add($Message)
  }
}

Assert-NotContains 'href="#"' 'index.html still contains dead-end "#" links.'
Assert-Contains "document\.documentElement\.classList\.add\(['""]js['""]\)" 'JS bootstrap class is missing, so no-JS reveal fallback is not in place.'
Assert-Contains "\.js\s+\.rv\{opacity:0;" 'Reveal animations are not gated behind a JS-only CSS selector.'
Assert-Contains 'aria-expanded="false"' 'Mobile menu trigger is missing aria-expanded.'
Assert-Contains 'aria-controls="mob"' 'Mobile menu trigger is missing aria-controls.'
Assert-Contains 'role="dialog"' 'Mobile menu overlay is missing dialog semantics.'
Assert-Contains 'aria-modal="true"' 'Mobile menu overlay is missing aria-modal.'
Assert-Contains 'prefers-reduced-motion: reduce' 'Reduced-motion handling is missing from the runtime scripts.'
Assert-Contains 'visibilitychange' 'Animation loops are not paused when the tab is hidden.'
Assert-Contains 'play\.google\.com/store/apps/details\?id=com\.keralaconnect\.app' 'Android download link is not wired to the real package id.'
Assert-Contains 'support@keralaconnect\.app' 'Support contact link is missing.'
Assert-Contains 'feat-spotlight' 'Cinematic feature spotlight layout is missing.'
Assert-Contains 'feat-side-grid' 'Supporting feature panel grid is missing.'
Assert-Contains 'feat-rail' 'Compact feature rail is missing.'
Assert-Contains 'section-reveal' 'Section-level reveal class is missing.'
Assert-Contains 'section-right' 'Right-side section reveal direction is missing.'
Assert-Contains 'section-left' 'Left-side section reveal direction is missing.'
Assert-Contains 'querySelectorAll\(''.rv, \.section-reveal''\)' 'Reveal observer is not tracking section-level reveals.'
Assert-Contains "e\.target\.classList\.add\('on'\)" 'Reveal observer is not adding the visible class on entry.'
Assert-Contains "e\.target\.classList\.remove\('on'\)" 'Reveal observer is not removing the visible class on exit.'
Assert-NotContains "classList\.add\('on'\);io\.unobserve\(e\.target\)" 'Reveal observer still unobserves elements after the first intersection.'
Assert-Contains 'id="hero-phone-wrap"' 'Hero phone wrapper is missing a dedicated hook for scroll-follow motion.'
Assert-Contains 'id="hero-phone-layer"' 'Hero phone is still missing a page-level layer, so it remains tied to the hero section.'
Assert-Contains 'hero-phone-layer' 'Hero phone layer styles are missing.'
Assert-Contains 'phone-anchor' 'Hero phone layout anchor is missing, so the fixed phone can break the hero composition.'
Assert-Contains 'p-edge-left' 'Hero phone is missing the left device edge needed for a solid 3D handset.'
Assert-Contains 'p-edge-right' 'Hero phone is missing the right device edge needed for a solid 3D handset.'
Assert-Contains 'p-edge-top' 'Hero phone is missing the top device edge needed for a solid 3D handset.'
Assert-Contains 'p-edge-bottom' 'Hero phone is missing the bottom device edge needed for a solid 3D handset.'
Assert-Contains 'phone-intro-overlay' 'Hero phone intro overlay is missing.'
Assert-Contains 'var face=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone front face separately.'
Assert-Contains 'var back=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone back face separately.'
Assert-Contains 'var edgeLeft=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone left edge separately.'
Assert-Contains 'var edgeRight=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone right edge separately.'
Assert-Contains 'var edgeTop=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone top edge separately.'
Assert-Contains 'var edgeBottom=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone bottom edge separately.'
Assert-Contains 'var notch=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone notch separately.'
Assert-Contains 'var uiShell=phoneIntroClone\.querySelector' 'Hero phone intro is not targeting the clone screen content separately.'
Assert-Contains '\.animate\(\[' 'Hero phone intro is not using per-part animations.'
Assert-Contains 'translate3d\(0, 240px, -20px\) rotateX\(-24deg\) scale\(\.86\)' 'Hero phone intro front face is missing the stronger below-start transform.'
Assert-Contains 'translate3d\(0, 320px, -80px\) rotateY\(180deg\) rotateX\(28deg\) scale\(\.9\)' 'Hero phone intro back face is missing the deeper below-start transform.'
Assert-Contains 'translate3d\(-90px, 240px, -20px\) rotateY\(-90deg\) rotateZ\(-18deg\)' 'Hero phone intro left edge is missing the lower-left start transform.'
Assert-Contains 'translate3d\(90px, 240px, -20px\) rotateY\(90deg\) rotateZ\(18deg\)' 'Hero phone intro right edge is missing the lower-right start transform.'
Assert-Contains 'translate3d\(0, -90px, -10px\) rotateX\(90deg\) rotateZ\(-12deg\)' 'Hero phone intro top edge is missing the upper-diagonal start transform.'
Assert-Contains 'translate3d\(0, 300px, -10px\) rotateX\(-90deg\) rotateZ\(12deg\)' 'Hero phone intro bottom edge is missing the below-start transform.'
Assert-Contains 'translate3d\(-50%, -80px, 2px\) scale\(\.75\)' 'Hero phone intro notch is missing the above-start transform.'
Assert-Contains 'translate3d\(0, 70px, 0\) scale\(\.94\)' 'Hero phone intro screen content is missing the delayed lower start transform.'
Assert-Contains 'p-ui-shell' 'Hero phone screen is missing the richer in-phone UI shell.'
Assert-Contains 'p-ui-story-row' 'Hero phone screen is missing the avatar/story row.'
Assert-Contains 'p-ui-feature' 'Hero phone screen is missing the featured content card.'
Assert-Contains 'p-ui-post' 'Hero phone screen is missing the supporting feed posts.'
Assert-Contains 'p-ui-actions' 'Hero phone screen is missing the post action row.'
Assert-Contains 'p-ui-nav' 'Hero phone screen is missing the bottom app navigation.'
Assert-Contains 'p-back-camera' 'Hero phone back face is missing premium camera hardware details.'
Assert-Contains 'data-phone-state="hero"' 'Hero section is not defining a phone transform state.'
Assert-Contains 'data-phone-state="features"' 'Features section is not defining a phone transform state.'
Assert-Contains 'data-phone-state="groups"' 'Groups section is not defining a phone transform state.'
Assert-Contains 'data-phone-state="community"' 'Community section is not defining a phone transform state.'
Assert-Contains 'data-phone-state="download"' 'Download section is not defining a phone transform state.'
Assert-Contains "getElementById\('hero-phone-wrap'\)" 'Hero phone scroll-follow script is not attached to the existing wrapper.'
Assert-Contains 'heroScrollVelocity' 'Hero phone scroll velocity tracking is missing.'
Assert-Contains "querySelectorAll\('\[data-phone-state\]'\)" 'Hero phone section-state query is missing.'
Assert-Contains 'phoneStateTransforms' 'Hero phone section transform map is missing.'
Assert-Contains 'phoneSectionStops' 'Hero phone section stops are not being cached for smooth playback.'
Assert-Contains 'lastPhoneTransform' 'Hero phone motion is still rewriting transforms every frame instead of caching the last applied transform.'
Assert-Contains 'nextPhoneTransform!==lastPhoneTransform' 'Hero phone motion is not skipping redundant transform writes.'
Assert-Contains 'heroMotionDirty' 'Hero phone motion is missing a dirty-state guard for settled frames.'
Assert-Contains 'scrollRangeFactor' 'Hero phone motion is still recalculating scroll range division inside the animation loop.'
Assert-Contains 'snapPhoneValue' 'Hero phone motion is missing transform snapping to reduce visible subpixel jitter.'
Assert-Contains 'scrollDirectionChanged' 'Hero phone motion is missing reverse-scroll detection for responsive direction changes.'
Assert-Contains 'scrollResponse' 'Hero phone motion is missing adaptive response tuning for reverse-scroll smoothness.'
Assert-Contains 'lastWorldTransform' 'The world ancestor is still rewriting its transform every frame and hurting phone smoothness.'
Assert-Contains 'nextWorldTransform!==lastWorldTransform' 'The world ancestor is not skipping redundant transform writes.'
Assert-Contains 'heroTargetScrollY' 'Hero phone motion is not buffering scroll position for RAF smoothing.'
Assert-Contains 'hero-phone-intro-clone' 'Hero phone intro clone layer is missing.'
Assert-Contains 'hero-phone-intro-wrap' 'Hero phone intro clone wrapper is missing.'
Assert-Contains 'cloneNode\(true\)' 'Hero phone intro is not creating a visual clone of the live phone.'
Assert-Contains "classList\.add\('phone-live-hidden'\)" 'The live hero phone is not being hidden while the intro clone plays.'
Assert-Contains "classList\.remove\('phone-live-hidden'\)" 'The live hero phone is not being revealed after the intro clone finishes.'
Assert-Contains 'requestAnimationFrame\(function\(\)\{\s*requestAnimationFrame\(function\(\)\{' 'Hero phone intro clone is not waiting a frame before activation.'
Assert-Contains '\.remove\(\)' 'Hero phone intro clone is not being removed after the assembly reveal.'
Assert-Contains 'ersholt:tv-loader-hidden' 'Hero phone intro is not synchronized with the TV loader finishing.'
Assert-Contains 'window\.addEventListener\(''ersholt:tv-loader-hidden''' 'Hero phone intro is not waiting for the TV loader hidden event.'
Assert-Contains 'window\.dispatchEvent\(new CustomEvent\(''ersholt:tv-loader-hidden''' 'TV loader does not notify the phone intro when it finishes.'
Assert-Contains 'interpolatePhoneState' 'Hero phone section interpolation helper is missing.'
Assert-Contains 'travelStartY' 'Hero phone vertical travel start is missing.'
Assert-Contains 'travelEndY' 'Hero phone vertical travel end is missing.'
Assert-Contains 'totalScrollRange' 'Hero phone motion is not using total document scroll range.'
Assert-Contains 'heroScrollProgress' 'Hero phone motion is not using document scroll progress.'
Assert-Contains 'tx:' 'Hero phone states are missing translateX values.'
Assert-Contains 'ty:' 'Hero phone states are missing translateY values.'
Assert-Contains "phoneWrap\.style\.transform='translate3d\(" 'Hero phone wrapper is not receiving scroll-based 3D transforms.'
Assert-Contains 'heroTargetY=heroScrollY\+resolvedState\.ty' 'Hero phone vertical position is not page-based.'
Assert-Contains 'rotateX\(' 'Hero phone scroll-follow transform is missing rotateX depth.'
Assert-Contains 'rotateY\(' 'Hero phone scroll-follow transform is missing rotateY depth.'
Assert-Contains 'rotateZ\(' 'Hero phone scroll-follow transform is missing rotateZ sway.'
Assert-Contains '\.hero-phone-layer\{position:absolute;' 'Hero phone layer is still viewport-fixed instead of page-based.'
Assert-Contains 'heroScrollY\+=' 'Hero phone scroll position is not being smoothed in the RAF loop.'
Assert-NotContains 'heroTravelMultiplier' 'Hero phone is still using the old single-path travel system instead of section states.'
Assert-NotContains 'animation:phoneFloat' 'The old floating animation is still competing with the section-based phone motion.'
Assert-NotContains '\.phone3d:hover\{transform:' 'The phone hover transform is still competing with the scroll-driven transform chain.'
Assert-NotContains 'transition:transform \.5s ease' 'The phone still has a transform transition that can fight scroll-driven motion.'
Assert-NotContains 'intro-pending' 'The old hero phone intro system is still present.'
Assert-NotContains 'intro-active' 'The old hero phone intro activation class is still present.'
Assert-NotContains 'introOverlayFront' 'The intro overlay is still relying on shared front-face keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayBack' 'The intro overlay is still relying on shared back-face keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayEdgeLeft' 'The intro overlay is still relying on shared left-edge keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayEdgeRight' 'The intro overlay is still relying on shared right-edge keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayEdgeTop' 'The intro overlay is still relying on shared top-edge keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayEdgeBottom' 'The intro overlay is still relying on shared bottom-edge keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayNotch' 'The intro overlay is still relying on shared notch keyframes instead of per-part JS animation.'
Assert-NotContains 'introOverlayScreen' 'The intro overlay is still relying on shared screen keyframes instead of per-part JS animation.'
Assert-NotContains "classList\.add\('intro-playing'\)" 'The intro overlay is still driven by the old shared intro-playing CSS class.'
Assert-NotContains 'heroTargetX=.*heroScrollVelocity' 'Hero phone X motion is still using velocity offsets that can jitter on reverse scroll.'
Assert-NotContains 'heroTargetRX=.*heroScrollVelocity' 'Hero phone rotateX motion is still using velocity offsets that can jitter on reverse scroll.'
Assert-NotContains 'heroTargetRY=.*heroScrollVelocity' 'Hero phone rotateY motion is still using velocity offsets that can jitter on reverse scroll.'
Assert-NotContains 'heroTargetRZ=.*heroScrollVelocity' 'Hero phone rotateZ motion is still using velocity offsets that can jitter on reverse scroll.'
Assert-NotContains 'anchorRect\.top' 'Hero phone poses are still being driven from the hero anchor instead of section progression.'
Assert-NotContains 'createPhonePose' 'Hero phone is still using the old pose helper instead of explicit section transform states.'
Assert-NotContains '\.hero-phone-layer\{position:fixed;' 'Hero phone layer is still fixed to the viewport.'
Assert-NotContains 'function getPhoneSectionStops\(\)\{\s*return Array\.prototype\.map\.call\(phoneSections,function\(section\)\{\s*var rect=section\.getBoundingClientRect\(\)' 'Hero phone motion is still forcing layout reads instead of using cached section stops.'

if ($failures.Count -gt 0) {
  Write-Host 'Index verification failed:' -ForegroundColor Red
  $failures | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
  exit 1
}

Write-Host 'Index verification passed.' -ForegroundColor Green
