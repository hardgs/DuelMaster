// GENERATED from 12079734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12079734, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card destroys an opponent's monster by battle, select and activate 1 of these effects: \n● Select 1 appropriate Union monster in your Graveyard and equip it to this card. \n● Select 1 face-up LIGHT Machine-Type monster you control, and return it to the Deck. Then draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Delta Tri" });
