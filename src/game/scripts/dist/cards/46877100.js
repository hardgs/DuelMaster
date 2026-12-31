// GENERATED from 46877100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(46877100, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Special Summon this card (from your hand) to your Main Monster Zone, adjacent to a \"Scareclaw\" monster you control or in its column.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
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
    description: "Your \"Scareclaw\" monsters in the Extra Monster Zone(s) gain 300 ATK for each Defense Position monster you control.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["scareclaw"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Scareclaw Acro" });
