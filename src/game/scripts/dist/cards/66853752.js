// GENERATED from 66853752.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66853752, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If you have a monster(s) in your Graveyard other than \"Fishborg Launcher\", and all of them are WATER: You can Special Summon this card from your Graveyard.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If you do, banish it when it leaves the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Fishborg Launcher" });
