// GENERATED from 35488287.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35488287, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you activate a \"Fire Formation\" Spell/Trap Card (except during the Damage Step): You can Special Summon this card from your hand, then you can Special Summon 1 \"Fire Fist\" monster from your GY, except \"Brotherhood of the Fire Fist - Panda\", also you cannot Special Summon monsters for the rest of ",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["fire fist"],
            kind: "monster",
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
}, { name: "Brotherhood of the Fire Fist - Panda" });
