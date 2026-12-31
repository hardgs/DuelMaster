// GENERATED from 54512827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54512827, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can change this card to face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
  c.trigger({
    range: ["hand"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares a direct attack, or when a \"Ghostrick\" monster you control is targeted for an attack: You can negate the attack, and if you do, Special Summon this card from your hand in face-down Defense Position.",
    condition: (g) => {
      return (((g.attack != null) && (g.attack.player !== g.player)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Ghostrick Lantern" });
