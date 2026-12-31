// GENERATED from 51779204.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(51779204, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 \"Red Dragon Archfiend\" you control; if it battles an opponent's monster this turn while you control it, apply these effects until the end of the Damage Step.",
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
          names: ["red dragon archfiend"],
          race: "Dragon",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["It gains 1000 ATK.", "Your opponent cannot activate cards or effects.", "If it attacks a Defense Position monster, inflict piercing battle damage to your", "Any battle damage your opponent takes from that battle is doubled."], "Choose an effect");
      if ((opt === 1)) {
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
          atk: 1000,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Absolute Powerforce" });
