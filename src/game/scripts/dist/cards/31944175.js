// GENERATED from 31944175.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_matches } from '../kit.js';

export default defineCard(31944175, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control no monsters, you can Special Summon this card (from your hand) by discarding 1 Cyberse monster.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All monsters your opponent controls lose 500 ATK.",
    stat: {
      atk: -500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Threshold Borg" });
