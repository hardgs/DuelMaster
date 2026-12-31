// GENERATED from 93715853.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93715853, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "battle_end",
    description: "When this card inflicts battle damage to your opponent: You can Special Summon 1 Normal Monster from your hand or Graveyard.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            kind: "monster",
            isNormal: true,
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
}, { name: "Mekanikal Arkfiend" });
