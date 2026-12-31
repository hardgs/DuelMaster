// GENERATED from 6039967.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6039967, (c) => {
  c.trigger({
    range: ["hand"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster declares an attack: You can Special Summon this card from your hand in Defense Position.",
    condition: (g) => {
      return ((g.attack != null) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "At the end of the Battle Phase, if this card destroyed any monster(s) by battle: You can Special Summon them from the GYs to your field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Vampire Fraulein" });
