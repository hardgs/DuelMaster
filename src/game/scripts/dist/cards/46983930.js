// GENERATED from 46983930.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(46983930, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Place 1 \"Raise Moon\" card from your Deck on top of your Deck, except \"Stars of Raise Moon\" (each unique card name can only be placed once per turn, by you, by this effect of \"Stars of Raise Moon\"), also for the rest of this turn after this card resolves, neither player can add cards from their Main ",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            names: ["raise moon"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "You can banish this card from your GY, then activate 1 of these effects; ● Each player draws 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If you control a Spellcaster \"Raise Moon\" Xyz Monster: Draw 1 card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "Stars of Raise Moon" });
