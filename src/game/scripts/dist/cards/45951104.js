// GENERATED from 45951104.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(45951104, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 monster your opponent controls, that is a face-up monster you own or a face-down Defense Position monster; if that monster is no longer on the field, or is a monster you own (if face-down, reveal it briefly to check), apply these effects in sequence.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: false,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Inflict 200 damage to your opponent.", "Take control of all monsters your opponent controls, except that monster."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damage",
          n: 200,
          who: "opponent",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Bot Herder" });
