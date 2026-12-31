// GENERATED from 33611061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(33611061, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no other cards and have at least 1 other card in your hand: Shuffle all Beast-Warrior-Type \"Bujin\" monsters from your Graveyard into the Deck (min. 1), and if you do, send your entire hand to the Graveyard (min. 1), then you can add up to 3 Beast-Warrior-Type \"Bujin\" monsters with dif",
    condition: (g) => {
      return ((len(g.monsters(g.player)) + len(g.spellTraps(g.player))) === 1);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["bujin"],
            race: "Beast-Warrior",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "toGrave",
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
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["bujin"],
            race: "Beast-Warrior",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 3,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Bujinunity" });
