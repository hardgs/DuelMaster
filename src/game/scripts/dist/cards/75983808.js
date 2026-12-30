// GENERATED from 75983808.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(75983808, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon 1 Ritual Monster that mentions \"Light and Darkness Ritual\" from your hand or Deck.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "chain",
          who: "opponent",
        }, {
          t: "event",
          event: ["destroyed", "battle_destroyed"],
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            attribute: "LIGHT",
            names: ["light and darkness ritual"],
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Chaos Mystic Box" });
