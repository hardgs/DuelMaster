// GENERATED from 58769832.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58769832, (c) => {
  c.ignition({
    range: ["monster"],
    description: "add 1 \"Archfiend\" card from your Deck to your hand, except \"Royal Archfiend\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except \"Archfiend\" monsters, but you can Normal Summon 1 Fiend monster during your Main Phase this turn, in addition to your Normal Summon/Set (you can only gain this effect once per turn).",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            race: "Fiend",
            names: ["archfiend"],
            exclude: "royal archfiend",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Royal Archfiend" });
