// GENERATED from 59048135.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(59048135, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Psychic-Type Xyz Monsters on the field cannot be targeted by Spell/Trap effects.",
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Psychic",
        kind: "monster",
        isXyz: true,
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 \"Heraldic Beast\" monster; add 1 \"Heraldry\" Spell/Trap Card from your Deck to your hand, except \"Augmented Heraldry\". You cannot Normal or Special Summon monsters during the turn you activate this effect, except Psychic-Type Xyz Monsters and \"Heraldic Beast\" monsters ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["heraldic beast"],
          race: "Beast",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["heraldry"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["heraldic beast"],
            race: "Beast",
            kind: "monster",
            isXyz: true,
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
}, { name: "Augmented Heraldry" });
