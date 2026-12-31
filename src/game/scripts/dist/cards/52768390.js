// GENERATED from 52768390.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52768390, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by Tributing 2 Fiend and/or Fairy monsters.",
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
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can activate this effect; Special Summon as many \"Lord of Darkness Tokens\" (Fiend/DARK/Level 10/ATK 3000/DEF 1000) as possible to your field, but they cannot attack directly or be destroyed by battle, and are destroyed when this card is destroyed, also you cannot Special Summon ot",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["lord of darkness tokens"],
            race: "Fiend",
            attribute: "DARK",
            kind: "monster",
            level: 10,
            isToken: true,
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
    description: "If a monster is destroyed by battle: Inflict 700 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 700,
        who: "opponent",
      });
    },
  });
}, { name: "Lord of Darkness" });
