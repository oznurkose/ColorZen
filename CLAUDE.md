## Color Sort — MVP Cut

## The job to be done

Someone wants a minute to get out of their head. Not a puzzle to master, not a game to win — a small, calm, tactile thing to do with their hands while their mind settles. The sorting itself is the point. The "congrats" is just a soft acknowledgment that they did it, not a scoreboard.

## Core loop

1. **Pick a color** — MVP offers 6 fixed families: red, green, pink, yellow, blue, purple.
2. **Shades appear, shuffled** — 6 predefined tones of that color, shown in a random (non-sorted) order.
3. **User sorts them** — tap two tiles to swap their positions, repeat until the order is correct.
4. **Success** — once the order matches, show a congrats moment (message + soft haptic/sound), then let the user replay or pick a new color.

That's the whole app. Every screen either serves color selection, the sort itself, or the success moment.

## Key decisions locked in for v1

**Shades are hand-picked, not computed.**

**Sort direction: lightest → darkest**

**Interaction: tap-to-swap, not drag-and-drop.** Tap one tile, tap another, they swap. 

**Haptics + one success sound are IN scope, not a nice-to-have.** For a "focus and be in the moment" app, the feel of the tap and the small reward on success isn't decoration — it's a core part of the experience the app is named for. It's also cheap: one line each via `UIImpactFeedbackGenerator` and `AudioServicesPlaySystemSound` or a short `AVAudioPlayer` clip.

## Explicitly OUT of scope for v1

- Premium tier / custom color selection
- Difficulty levels (more shades, closer/harder-to-distinguish tones)
- Streaks, stats, history, daily challenges
- Onboarding or tutorial screens (the loop should be self-explanatory)
- Sound design beyond a single success cue
- Any account system, sync, or persistence across sessions — every session starts fresh

## Suggested build order (doubles as your Swift refresher path)

1. **Static shuffled grid** — hardcode one color's 6 shades, shuffle, render as tiles. (Relearns: `LazyVGrid`, basic state, `Color(hex:)` handling)
2. **Tap-to-swap logic** — track a "first tap" selection, swap on second tap, animate the swap. (Relearns: `@State`, SwiftUI animations, simple game-state logic)
3. **Win check** — compare current order to the correct order after every swap. (Relearns: array comparison, triggering state changes)
4. **Success screen** — congrats view, haptic + sound trigger, "play again" action. (Relearns: sheets/overlays, `UIFeedbackGenerator`, basic audio)
5. **Color selection screen** — grid of the 6 color families, navigate into a round. (Relearns: `NavigationStack`, passing data between views)
6. **Wire up all 6 color families** — swap in the other 5 hardcoded shade sets. (Mostly data, not new concepts — good confidence-building step)

Steps 1–4 make one fully playable round. Step 5–6 turn it into the actual app.

## Definition of done for v1

A user opens the app, picks a color, sees 6 shuffled shades, taps to swap tiles until they're in order, feels/hears a success moment, and can immediately start again with the same or a different color. If that loop feels good on a phone in your hand — not just working in the simulator — you have an MVP.
