# Music at Sunset — canonical art reference

The canonical visual reference is the user-provided sprite/concept sheet (1672 × 941, uploaded in chat on 2026-12-17). Use that sheet as the source of truth. Do not replace it with the old geometric SVG mockups.

## Sheet layout
- Upper left: title lettering, "Music at Sunset".
- Upper row: character portraits in this order: Саша, Эни, Давид, Рома, Рина, Кетт, Вероника, Эдик.
- Upper right: six facial expressions for Саша (three columns × two rows).
- Middle left: Саша's full-body poses: front/side/back idle and several walking poses, plus seated pose.
- Middle right: inventory/object art: guitar, backpack, lighter, cigarette pack, phone, keys, figurine, cat, headphones, book, necklace, plant, mug and small pet.
- Lower row: four environment paintings: Сашина спальня, зал/гостиная, кухня, university exterior.
- Bottom UI reference: dialogue portrait/panel, inspect/talk/use/take action list, inventory slots, settings/save controls and red occult emblem.

## Character canon
- Кетт is a GIRL. Use feminine pronouns, forms of address, dialogue tags and character data. Never depict or refer to Кетт as a boy/man.
- Preserve the designs, hairstyles, clothes, proportions and muted charcoal/purple palette shown in the sheet.
- Use the sheet's own Sasha walk/idle poses and Sasha expression portraits; do not make duplicate-frame animation.
- Do not invent substitute character designs or redraw the cast in a conflicting style.

## Implementation requirements
1. Slice the provided sheet into transparent character sprites, expression portraits, props, and background panels without changing their designs.
2. Build Sasha's idle/walk animation from the distinct full-body poses.
3. Use character portraits in dialogue UI, switching to the appropriate expression where supported.
4. Use the four illustrated environment panels as the first scene backgrounds. Create additional backgrounds only when required by the script, in the same style.
5. Replace the old flat prototype UI with the reference's dark illustrated dialogue frame, action list, inventory slots, and restrained occult motif.
6. Keep the uploaded sheet as a project asset/reference and never ask the user to upload it again.

This document records the visual specification. It is not a claim that the binary sheet has already been imported or sliced into the Godot project.
