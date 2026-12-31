// GENERATED from 12197223.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12197223, (c) => {
  c.quick({
    range: ["monster", "hand"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a card or effect, while you control a WIND monster (Quick Effect): You can Special Summon this card from your hand, then apply the following effect based on what was activated.",
    condition: (g) => {
      return (((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Monster: Return all face-up monsters on the field to the hand, except \"Shiina, T", "Spell/Trap: Return all Spells/Traps on the field to the hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "both",
            where: "spelltrap",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Shiina, Twin Tempests of Celestial Thunder" });
