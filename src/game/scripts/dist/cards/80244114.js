// GENERATED from 80244114.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(80244114, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When this card you control is destroyed by your opponent's card (either by battle or by card effect) and sent to your Graveyard, you can select 1 \"Stardust Dragon\" in your Graveyard and Special Summon it in face-up Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Once per turn, that Synchro Monster cannot be destroyed by battle, but each time this effect is applied, it loses 800 ATK and DEF at the end of the Damage Step.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isSynchro: true,
      }, t, g);
    },
  });
}, { name: "Stardust Phantom" });
