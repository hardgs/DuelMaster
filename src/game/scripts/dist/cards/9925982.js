// GENERATED from 9925982.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(9925982, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "battle_destroyed",
    mandatory: true,
    description: "When a Winged Beast-Type monster you control is destroyed by battle and sent to the Graveyard: Special Summon 2 \"Blackwing - Black Crest Tokens\" (Winged Beast-Type/DARK/Level 2/ATK 0/DEF 800).",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        race: "Winged Beast",
        kind: "monster",
      }, g.event.card, g));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Blackwing - Black Crest Tokens",
        atk: 0,
        def: 0,
        level: 2,
        attribute: "DARK",
      });
    },
  });
}, { name: "Black Wing Revenge" });
