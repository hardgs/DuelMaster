// GENERATED from 74388798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74388798, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by your opponent's Spell effects.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["hand"],
    description: "During your next Standby Phase after this card inflicts battle damage to your opponent by a direct attack: You can send this face-up card to the Graveyard; Special Summon 1 \"Silent Swordsman LV7\" from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["silent swordsman lv7"],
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
}, { name: "Silent Swordsman LV5" });
