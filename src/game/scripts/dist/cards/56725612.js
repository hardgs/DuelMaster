// GENERATED from 56725612.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_target } from '../kit.js';

export default defineCard(56725612, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if your opponent Special Summons a monster(s) and you control a \"Fairy Tail\" monster (except during the Damage Step): You can target 1 Effect Monster your opponent controls; negate its effects, also its name becomes \"Prince of Fairies\".",
    condition: (g) => {
      return ((g.event.player !== g.player) && (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["fairy tail"],
          race: "Fairy",
          kind: "monster",
        },
      }, g)) > 0));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          isEffect: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Fairy Tail Ball" });
