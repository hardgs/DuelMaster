// GENERATED from 13076804.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13076804, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If any card(s) have been banished this turn, this card gains 2000 ATK.",
    stat: {
      atk: 2000,
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "This card can attack all monsters your opponent controls, once each, also banish any monster destroyed by battle with this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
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
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card in its owner's control leaves the field because of an opponent's card: You can Special Summon 1 \"Chaos\" Synchro Monster from your Extra Deck, except \"Chaos Archfiend\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["chaos"],
            kind: "monster",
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
}, { name: "Chaos Archfiend" });
