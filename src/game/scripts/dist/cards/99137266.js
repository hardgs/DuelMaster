// GENERATED from 99137266.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(99137266, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a card(s) is banished (except during the Damage Step): You can banish 1 Wyrm Synchro Monster or 1 \"Swordsoul\" card from your hand, Deck, GY, or that is face-up on either field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            names: ["swordsoul"],
            race: "Wyrm",
            kind: "monster",
            isSynchro: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["banished"],
    speed: 2,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is banished: You can Special Summon 1 \"Swordsoul Token\" (Wyrm/Tuner/WATER/Level 4/ATK 0/DEF 0). While that Token is in the Monster Zone, the player who Summoned it cannot Special Summon monsters from the Extra Deck, except Synchro Monsters.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Swordsoul",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "WATER",
      });
    },
  });
}, { name: "Swordsoul Strife" });
