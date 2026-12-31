// GENERATED from 80630522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80630522, (c) => {
  c.ignition({
    range: ["hand"],
    description: "While you control a Level 11 or lower \"Flower Cardian\" monster: You can Special Summon this card from your hand, also you cannot Normal or Special Summon monsters for the rest of this turn, except \"Flower Cardian\" monsters.",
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
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["flower cardian"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card is targeted for an attack: You can negate the attack, end the Battle Phase, then draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Flower Cardian Paulownia" });
