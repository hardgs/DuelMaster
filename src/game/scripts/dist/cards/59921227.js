// GENERATED from 59921227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(59921227, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Monsters your opponent controls lose 300 ATK/DEF for each Thunder monster you control. You can shuffle 1 other \"Blitzclique\" card from your hand or face-up field into the Deck; add 1 Thunder monster with a different name from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Thunder",
            kind: "monster",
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
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your GY; add 1 \"Blitzclique\" Spell or \"Hideout in the Sky, Coulomb\" from your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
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
            names: ["blitzclique", "hideout in the sky, coulomb"],
            kind: "spell",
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
}, { name: "Blitzclique Alternator" });
