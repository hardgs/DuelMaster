// GENERATED from 4914353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(4914353, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters this card points to lose 800 ATK/DEF.",
    stat: {
      atk: -800,
      def: -800,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When a Cyberse Link Monster is Link Summoned to your field, while this card is in the GY, except the turn this card was sent to the GY: You can Special Summon this card to your zone that monster points to, but it cannot be used as Link Material, also banish it when it leaves the field.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Space Insulator" });
