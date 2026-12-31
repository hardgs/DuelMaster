// GENERATED from 94423983.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(94423983, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Simul Archfiends",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "This turn, neither player can Special Summon monsters with the same card types (Ritual, Fusion, Synchro, Xyz, or Link) they already control. If you do not control 2 or more of the same card types (Ritual, Fusion, Synchro, Xyz, or Link), all Ritual, Fusion, Synchro, Xyz, and Link Monsters you current",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isFusion: true,
        isSynchro: true,
        isXyz: true,
        isLink: true,
        isRitual: true,
      }, t, g);
    },
  });
}, { name: "Simul Archfiends" });
