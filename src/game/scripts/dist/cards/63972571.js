// GENERATED from 63972571.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63972571, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card can attack all monsters your opponent controls once each. You can only use each of the following effects of \"King Beast Barbaros\" once per turn.\n● You can Tribute monsters whose total Levels equal 8 or more; Special Summon this card from your hand.\n● You can banish 1 \"Barbaros\" monster fro",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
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
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["barbaros"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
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
}, { name: "King Beast Barbaros" });
