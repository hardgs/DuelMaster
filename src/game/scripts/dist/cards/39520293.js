// GENERATED from 39520293.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_matches } from '../kit.js';

export default defineCard(39520293, (c) => {
  c.continuous({
    range: ["monster"],
    description: "A Synchro Monster that used this card as material cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isSynchro: true,
      }, t, g);
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is in your GY, except the turn it was sent there, and you control a Synchro Monster with \"Warrior\", \"Synchron\", or \"Stardust\" in its original name: You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return ((len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["warrior"],
          race: "Warrior",
          kind: "monster",
          isSynchro: true,
        },
      }, g)) > 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Junk Mail" });
