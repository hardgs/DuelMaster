// GENERATED from 49966595.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(49966595, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When an opponent's monster declares a direct attack: You can Special Summon 1 \"Graydle\" monster from your Deck in Attack Position, if you control no monsters. When a \"Graydle\" monster you control declares a direct attack: You can target 1 monster in your opponent's Graveyard; Special Summon that tar",
    condition: (g) => {
      return (((g.attack != null) && (g.attack.player !== g.player)) && (len(g.monsters(g.player)) === 0));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "opponent",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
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
    },
  });
}, { name: "Graydle Parasite" });
