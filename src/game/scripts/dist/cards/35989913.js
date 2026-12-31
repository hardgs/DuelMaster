// GENERATED from 35989913.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35989913, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as an \"Xyz\" card.)\nWhen this card is activated: You can Special Summon 1 \"Number 39: Utopia\" from your GY, and if you do, it gains ATK equal to the total ATK of all LIGHT \"Utopia\" and \"Utopic\" Xyz Monsters in your GY. When your attacking \"Utopia\" or \"Utopic\" Xyz Monster ",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["number 39: utopia"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "statPer",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        source: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["utopia", "utopic"],
            attribute: "LIGHT",
            kind: "monster",
            isXyz: true,
          },
        },
        key: "atk",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: -1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Endless Bond" });
