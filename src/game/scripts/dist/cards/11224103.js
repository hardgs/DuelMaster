// GENERATED from 11224103.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11224103, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card is unaffected by Spell effects.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["hand"],
    description: "During the End Phase, if this card destroyed a monster by battle this turn: You can send this face-up card to the Graveyard; Special Summon 1 \"Horus the Black Flame Dragon LV8\" from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["horus the black flame dragon lv8"],
            race: "Dragon",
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
}, { name: "Horus the Black Flame Dragon LV6" });
