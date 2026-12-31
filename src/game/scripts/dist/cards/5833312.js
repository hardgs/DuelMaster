// GENERATED from 5833312.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5833312, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card gains these effects based on the Types of monsters on the field.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Warrior, Beast, or Pyro: Once per turn, if you activate a Trap Card: You can tar", "Dinosaur, Sea Serpent, or Thunder: Once per turn, if you activate a Spell Card: ", "Machine, Fairy, or Fiend: Once per turn, if you activate a monster effect: You c"], "Choose an effect");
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
          op: "damage",
          n: 1000,
          who: "opponent",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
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
    },
  });
}, { name: "Duel Academy" });
