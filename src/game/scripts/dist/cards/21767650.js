// GENERATED from 21767650.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(21767650, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can banish this card from your Graveyard to activate 1 of these effects; ● Increase the Levels of all \"Mermail\" monsters you currently control by 1.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Increase the Levels of all \"Mermail\" monsters you currently control by 2."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              names: ["mermail"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: 2,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Mermail Abyssmander" });
