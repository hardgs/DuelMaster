// GENERATED from 26304459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_self_ok } from '../kit.js';

export default defineCard(26304459, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    mandatory: true,
    description: "When this card is Synchro Summoned, remove from play cards from your opponent's Graveyard up to the number of cards in their hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each card removed from play by this effect.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
}, { name: "Ancient Flamvell Deity" });
