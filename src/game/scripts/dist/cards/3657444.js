// GENERATED from 3657444.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3657444, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can use 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When this card is targeted for an attack by an opponent's monster: You can banis", "You can target 1 face-up monster you control and this card; banish both that tar", "You can target 1 card in your GY; banish both this card and 1 card from your han"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "hand",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "top",
        });
      }
    },
  });
}, { name: "Cyber Valley" });
