// GENERATED from 54360049.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54360049, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    description: "When your opponent Special Summons a monster(s), you can remove from play 1 monster with ?",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "ATK from your Graveyard to destroy that Special Summoned monster(s).",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Catoblepas and the Witch of Fate" });
