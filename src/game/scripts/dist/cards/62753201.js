// GENERATED from 62753201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(62753201, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 \"Rokket\" monster, then target 1 \"Borrel\" Link Monster you control; equip it with this card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["rokket"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["borrel"],
          kind: "monster",
          isLink: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card is equipped to a monster by this effect, the equipped monster gains this effect.",
    condition: (g) => {
      return (g.flag(g.card, "equip") != null);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn (Quick Effect): You can target 1 monster you control; it cannot be"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_battle",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Borrel Cooling" });
