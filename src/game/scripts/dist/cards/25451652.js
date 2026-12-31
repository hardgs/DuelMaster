// GENERATED from 25451652.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(25451652, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "tribute_summoned",
    description: "If this card is Tribute Summoned: You can Special Summon \"Darklord\" monsters from your hand and/or Deck, up to the number of Effect Monsters your opponent controls.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["darklord"],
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
  c.continuous({
    range: ["monster"],
    description: "While you control another \"Darklord\" monster, your opponent cannot target this card with card effects.",
    props: ["cannot_be_targeted"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can send cards from the top of your Deck to the GY, equal to the number of \"Darklord\" monsters on the field, and if you do, gain 500 LP for each \"Darklord\" card sent to the GY by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Darklord Morningstar" });
