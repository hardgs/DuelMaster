// GENERATED from 75132317.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(75132317, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a \"Fire Formation\" Spell/Trap Card(s) is sent to your Graveyard (except during the Damage Step): You can Set 1 \"Fire Formation\" Trap Card directly from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["fire formation"],
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you control no other monsters: You can send 2 face-up \"Fire Formation\" Spell/Trap Cards you control to the Graveyard; draw 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 2,
        filter: {
          names: ["fire formation"],
          kind: "spelltrap",
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Brotherhood of the Fire Fist - Snake" });
