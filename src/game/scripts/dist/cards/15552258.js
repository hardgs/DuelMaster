// GENERATED from 15552258.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15552258, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During your opponent's Battle Phase (except during the Damage Step): Your opponent chooses 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Halve the ATK of all monsters they currently control, until the end of the Battl", "End the Battle Phase."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "cards",
            who: "both",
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
          key: "atk",
          factor: 0.5,
          dur: "permanent",
        });
      }
    },
  });
}, { name: "Half or Nothing" });
