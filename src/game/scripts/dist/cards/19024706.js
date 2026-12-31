// GENERATED from 19024706.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(19024706, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "battle_destroyed",
    mandatory: true,
    description: "When an \"Elemental HERO\" monster you control is destroyed by battle: Your opponent chooses and reveals 1 random card from your hand, then, if it is an \"Elemental HERO\" monster, you destroy 1 monster your opponent controls and Special Summon the chosen monster.",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        names: ["elemental hero"],
        kind: "monster",
      }, g.event.card, g));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Hero Counterattack" });
