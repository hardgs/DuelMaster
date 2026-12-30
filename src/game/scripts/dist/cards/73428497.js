// GENERATED from 73428497.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op, kit_pay } from '../kit.js';

export default defineCard(73428497, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "\"geargia\" monster you control",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"geargia\" monster you control",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 200 ATK for each \"Geargia\" monster you control.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tributeSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            pos: "defense",
            names: ["geargia"],
            exclude: "geargiarsenal",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Geargiarsenal" });
