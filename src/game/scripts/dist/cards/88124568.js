// GENERATED from 88124568.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(88124568, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have a \"SPYRAL\" card on your field or in your GY: You can Special Summon this card from your hand to your opponent's field in Defense Position (but it cannot be Tributed, nor be used as material for a Fusion, Synchro, Xyz, or Link Summon), then both players reveal the top card of their Deck.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All \"SPYRAL\" monsters on the field gain 500 ATK, also \"SPYRAL Super Agent\" on the field can attack directly.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["spyral", "spyral super agent"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "SPYRAL Double Agent" });
