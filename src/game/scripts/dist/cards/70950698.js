// GENERATED from 70950698.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70950698, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a Cyberse monster is Normal Summoned to your field: You can Special Summon this card from your hand.",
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card inflicts battle damage to your opponent: You can Special Summon 1 \"Stag Token\" (Cyberse/EARTH/Level 1/ATK 0/DEF 0).",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Stag",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Boot Staggered" });
