// GENERATED from 69073023.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(69073023, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by other monsters' effects, except those of Xyz Monsters.",
    props: ["indestructible_effect"],
  });
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle, except with an Xyz Monster.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 Xyz Monster in your GY and 1 card your opponent controls; Special Summon that monster from your GY, and if you do, attach that opponent's card to it as material, also for the rest of this turn, any damage your opponent takes is halved.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "opponent",
        filter: {
          kind: "monster",
          isXyz: true,
        },
      });
    },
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
}, { name: "Infinitrack Fortress Megaclops" });
