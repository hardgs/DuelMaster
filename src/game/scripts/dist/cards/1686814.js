// GENERATED from 1686814.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1686814, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a Spell/Trap Card(s) is Set on your side of the field (except during the Damage Step): You can Special Summon 1 \"Power Tool\" Synchro Monster or 1 Level 7 or 8 Dragon-Type Synchro Monster from your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["power tool"],
            race: "Dragon",
            kind: "monster",
            level: 7,
            isSynchro: true,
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
  c.continuous({
    range: ["monster"],
    description: "Cannot be targeted for attacks or by card effects, while you control another Synchro Monster.",
    props: ["cannot_be_targeted"],
  });
}, { name: "Ultimaya Tzolkin" });
