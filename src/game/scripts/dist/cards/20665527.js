// GENERATED from 20665527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20665527, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 200 ATK for each Link Monster in the GYs. You can only use each of the following effects of \"Amphibious Swarmship Amblowhale\" once per turn.\n● If this card is destroyed: You can target 1 Link-3 or lower monster in either GY; Special Summon it.\n● If a Link-3 or lower monster(s) on the field is ",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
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
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Amphibious Swarmship Amblowhale" });
