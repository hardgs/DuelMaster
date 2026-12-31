// GENERATED from 111280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(111280, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Apply these effects in sequence, based on the number of \"Dark Magician\" and/or \"Dark Magician Girl\" on the field and in the GYs.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: 1 DARK Spellcaster monster on the field gains 1000 ATK until the end of this", "2+: This turn, your opponent cannot activate cards and effects in response to yo", "3+: DARK Spellcaster monsters you currently control are unaffected by your oppon"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              race: "Spellcaster",
              attribute: "DARK",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          atk: 1000,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Dark Magic Expanded" });
