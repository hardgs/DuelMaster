// GENERATED from 89856523.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(89856523, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    description: "When this card is Synchro Summoned: You can Set 1 \"Fire Formation\" Spell/Trap Card directly from your Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["fire formation"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All monsters your opponent controls lose 100 ATK for each face-up Spell/Trap Card you control.",
    stat: {
      atk: -100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "spelltrap",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Brotherhood of the Fire Fist - Kirin" });
