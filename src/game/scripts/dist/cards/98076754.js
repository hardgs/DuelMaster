// GENERATED from 98076754.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98076754, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "This card gains these effects depending on the number of face-up \"Zefra\" monsters with different names in your Extra Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["3 or more: Monsters you control gain 100 ATK for each face-up card in any Extra ", "5 or more: Monsters you control cannot be destroyed by an opponent's card effect", "8 or more: Monsters you control cannot be targeted by an opponent's card effects", "10: You can send this card to the Graveyard; shuffle all cards from your opponen"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 3,
              max: 3,
            },
          },
          atk: 100,
          dur: "end_turn",
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Chosen of Zefra" });
