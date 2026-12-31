// GENERATED from 75304793.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75304793, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time an effect of a \"Symphonic Warrior\" card is activated, place 1 Symphonic Counter on this card when that effect resolves. All \"Symphonic Warrior\" monsters on the field gain 100 ATK for each Symphonic Counter on this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["5 Counters: Inflict 300 damage to your opponent for each \"Symphonic Warrior\" car", "7 Counters: Banish cards your opponent controls and/or in their Graveyard, up to"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damage",
          n: 300,
          who: "opponent",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "grave",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Symph Amplifire" });
