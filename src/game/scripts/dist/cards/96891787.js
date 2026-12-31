// GENERATED from 96891787.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(96891787, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a monster Special Summoned from the Extra Deck.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "If a monster Special Summoned from the Extra Deck is on the field: You can Special Summon this card from your hand.",
    condition: (g) => {
      return (true && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can target 1 face-up monster on the field that was Special Summoned from the Extra Deck; until the end of this turn, this card gains 600 ATK, and if it does, the targeted monster loses 600 ATK.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["extra", "deck"],
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 600,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -600,
        dur: "end_turn",
      });
    },
  });
}, { name: "Dogmatika Theo, the Iron Punch" });
