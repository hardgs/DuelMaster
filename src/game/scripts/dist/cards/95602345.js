// GENERATED from 95602345.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(95602345, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Send 1 face-up \"Umi\" you control to the GY; Special Summon up to 2 monsters with different names from your hand and/or Deck, that mention \"Umi\" or are WATER Normal Monsters, in Defense Position, then if your opponent controls a monster, you can Special Summon any number of Level 6 or lower WATER Nor",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["umi"],
          faceUp: true,
        },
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
          where: ["deck", "hand"],
          filter: {
            names: ["umi"],
            attribute: "WATER",
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "defense",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            attribute: "WATER",
            kind: "monster",
            levelMax: 6,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Kairyu-Shin's Dark Reef" });
