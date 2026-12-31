// GENERATED from 91822647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(91822647, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If you control no monsters: Target 2 \"Gusto\" monsters in your Graveyard; shuffle both targets into the Deck, then Special Summon 1 \"Gusto\" monster with 1000 or less DEF from your Deck.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["gusto"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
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
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["gusto"],
            kind: "monster",
            defMax: 1000,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Whirlwind of Gusto" });
