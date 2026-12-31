// GENERATED from 66970385.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(66970385, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent controls a monster and you control no monsters: You can target 1 \"Noble Arms\" Equip Spell Card and 1 appropriate \"Noble Knight\" monster in your Graveyard; Special Summon that monster, and if you do, equip that Equip Spell Card to that appropriate monster.",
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
          names: ["noble arms", "noble knight"],
          kind: "spell",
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
}, { name: "Last Chapter of the Noble Knights" });
