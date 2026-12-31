// GENERATED from 73428497.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_pay } from '../kit.js';

export default defineCard(73428497, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each \"Geargia\" monster you control.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["geargia"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card; Special Summon 1 \"Geargia\" monster from your Deck in Defense Position, except \"Geargiarsenal\".",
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
            names: ["geargia"],
            kind: "monster",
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
