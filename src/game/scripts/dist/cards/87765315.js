// GENERATED from 87765315.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87765315, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If a \"Dracoslayer\" monster, that is not a Pendulum Monster, and a \"Dracoverlord\" monster are on the field: Shuffle as many cards on the field as possible into the Deck, then you can Special Summon 1 \"Dracoslayer\" or \"Dracoverlord\" monster from your Deck, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["dracoslayer", "dracoverlord"],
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
}, { name: "Forge of the True Dracos" });
