// GENERATED from 90659259.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(90659259, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 Machine monster you control; apply the following effect depending on its battle position.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Machine",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Attack Position: Special Summon 1 \"Morphtronic\" monster from your Deck with a di", "Defense Position: Change that targeted monster to Attack Position, and if you do"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["morphtronic"],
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              race: "Machine",
              kind: "monster",
              levelMax: 4,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Morphtronic Converter" });
