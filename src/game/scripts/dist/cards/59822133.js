// GENERATED from 59822133.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59822133, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an effect of a card in the Graveyard is activated: You can negate the activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Tribute this Synchro Summoned card; Special Summon 1 LIGHT Dragon-Type Synchro Monster from your Extra Deck in Defense Position, except \"Blue-Eyes Spirit Dragon\", but destroy it during the End Phase of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            race: "Dragon",
            attribute: "LIGHT",
            kind: "monster",
            isSynchro: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Blue-Eyes Spirit Dragon" });
