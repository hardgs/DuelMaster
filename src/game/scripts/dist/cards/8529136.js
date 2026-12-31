// GENERATED from 8529136.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(8529136, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 \"Junk Warrior\" you control; if it battles an opponent's monster this turn while you control it, apply these effects.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["junk warrior"],
          race: "Warrior",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Your opponent cannot activate cards or effects until the end of the Damage Step.", "If it attacks a Defense Position monster, inflict piercing battle damage to your", "Double any battle damage your opponent takes.", "It cannot be destroyed by battle.", "Destroy the opponent's monster that battled it at the end of the Damage Step."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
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
      if ((opt === 5)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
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
      }
    },
  });
}, { name: "Scrap Fist" });
