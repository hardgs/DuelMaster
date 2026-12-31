// GENERATED from 91420202.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91420202, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card's name becomes \"Revendread Slayer\" while on the field. You can only use each of the following effects of \"Avendread Savior\" once per turn.\n● You can target 1 \"Vendread\" card in your GY; add it to your hand.\n● During damage calculation, if this card battles an opponent's monster (Quick Effe",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            race: "Zombie",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Avendread Savior" });
