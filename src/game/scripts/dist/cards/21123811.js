// GENERATED from 21123811.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21123811, (c) => {
  c.quick({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card until the End Phase to activate 1 of these effects; ● When your opponent activates a card or effect: Negate the activation, and if you do, destroy that card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When your opponent would Summon a monster(s): Negate the Summon, and if you do, ", "When an opponent's monster declares an attack: Negate the attack, then end the B"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "negateAttack",
        });
      }
    },
  });
}, { name: "Cosmic Blazar Dragon" });
