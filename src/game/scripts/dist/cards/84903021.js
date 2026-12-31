// GENERATED from 84903021.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(84903021, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no monsters, or all monsters you control are Warrior monsters, you can Normal Summon this card without Tributing.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your EARTH Warrior monster battles, after damage calculation: You can target 1 Spell/Trap your opponent controls; destroy it, then all \"War Rock\" monsters you currently control gain 200 ATK until the end of your opponent's turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "opponent",
        filter: {
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["war rock"],
            race: "Rock",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
    },
  });
}, { name: "War Rock Mammud" });
