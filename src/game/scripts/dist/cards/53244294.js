// GENERATED from 53244294.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_self_ok, kit_target } from '../kit.js';

export default defineCard(53244294, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned: You can target 1 monster your opponent controls; this card gains ATK equal to that monster's current ATK.",
    condition: (g) => {
      return kit_self_ok(g, "card");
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
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If your opponent controls more cards than you do: You can detach 1 Xyz Material from this card, then choose 1 unused Main Monster Zone or Spell & Trap Zone; while this card is face-up on the field, that zone cannot be used.",
    condition: (g) => {
      return ((len(g.monsters(g.opponent)) + len(g.spellTraps(g.opponent))) > (len(g.monsters(g.player)) + len(g.spellTraps(g.player))));
    },
    operation: (g) => {
    },
  });
}, { name: "Number 57: Tri-Head Dust Dragon" });
