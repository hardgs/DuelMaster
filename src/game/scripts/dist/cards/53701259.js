// GENERATED from 53701259.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53701259, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "This card gains these effects based on the number of \"Uria, Lord of Searing Flames\", \"Hamon, Lord of Striking Thunder\", and/or \"Raviel, Lord of Phantasms\" with different names you control.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Each time your opponent Normal or Special Summons a monster(s): Gain LP equa", "2+: Negate the activated effects of monsters your opponent controls.", "3: Any monsters sent to your opponent's GY are banished instead. Once per your t"], "Choose an effect");
      if ((opt === 3)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "trap",
              isContinuous: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Awakening of the Sacred Beasts" });
