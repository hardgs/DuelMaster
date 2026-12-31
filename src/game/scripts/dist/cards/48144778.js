// GENERATED from 48144778.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_matches } from '../kit.js';

export default defineCard(48144778, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you have no cards in your hand, monsters your opponent controls lose 800 ATK.",
    stat: {
      atk: -800,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While you have no cards in your hand and this card is in your GY: You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return ((len(g.hand(g.player)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Infernity Conjurer" });
