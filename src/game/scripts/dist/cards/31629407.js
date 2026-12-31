// GENERATED from 31629407.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31629407, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a Spell/Trap Card is activated in this card's column (except during the Damage Step): You can Special Summon 1 Level 4 or lower \"Magical Musket\" monster from your Deck in Defense Position, except \"Magical Musketeer Starfire\".",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["magical musket"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Magical Musketeer Starfire" });
