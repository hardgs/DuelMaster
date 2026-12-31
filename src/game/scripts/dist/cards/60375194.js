// GENERATED from 60375194.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(60375194, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent controls more cards than you do: Choose 1 Ritual Summoned \"Vendread\" monster you control, and destroy all cards on the field, except the chosen monster. It cannot attack directly while it remains face-up on the field.",
    condition: (g) => {
      return ((len(g.monsters(g.opponent)) + len(g.spellTraps(g.opponent))) > (len(g.monsters(g.player)) + len(g.spellTraps(g.player))));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Vendread Daybreak" });
