# Music at Sunset — original sprite-sheet source of truth

The user-provided reference sheet is the visual source of truth. Do not redraw, replace, simplify, or invent character designs when extracting its assets.

## Character identity lock
- Sasha / Саша — first portrait and first full-body character.
- Eni / Эни — second portrait; pink hair in twin buns.
- David / Давид — third portrait; black hair, dark shirt with pentagram motif.
- Roma / Рома — fourth portrait; short brown hair, hoodie.
- Rina / Рина — fifth portrait; long dark hair, black top.
- Kett / Кетт — **WOMAN / GIRL**, sixth portrait. Short dark hair, glasses, collared shirt and tie. Always use feminine Russian grammar and pronouns. Never depict or refer to Kett as a boy/man.
- Veronika / Вероника — seventh portrait; light hair.
- Edik / Эдик — eighth portrait; dark hair and hoodie.

## Sheet layout (reference image is 1672 × 941)
- Character portrait lineup: upper band, x≈190..1260, y≈0..265.
- Sasha facial-expression panel: upper-right, x≈1270..1630, y≈0..265.
- Sasha full-body turn / walk poses: middle-left, x≈15..1110, y≈270..545.
- Props and inventory art: middle-right, x≈1110..1635, y≈285..545.
- Background scene panels: lower band, y≈545..770. Bedroom x≈15..475; hall/living room x≈480..855; kitchen x≈860..1225; exterior university/courtyard x≈1228..1655.
- Dialogue box, action menu, inventory and settings/save icons: bottom band, y≈775..930.

## Implementation requirements
1. Preserve the original artwork and crop sprites from it; use atlas regions / SpriteFrames rather than substituting generated placeholder figures.
2. Use the actual walk poses for Sasha's directional movement and the facial panel for dialogue expressions.
3. Use the background panels as composition references and build scenes that retain their illustrated, textured atmosphere.
4. Props shown in the sheet (guitar, backpack, lighter, cigarette pack, phone, keys, figurine, cat, headphones, book, cross, plant, mug) are the visual reference for inventory and room hotspots.
5. Keep the character lineup consistent throughout the game. In particular Kett's gender is a non-negotiable canon constraint.

This document records the exact reference sheet supplied in the conversation. The binary source image still needs to be added to the repository's art/ folder before automated sprite slicing can run.
