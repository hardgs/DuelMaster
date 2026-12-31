// GENERATED from 23160024.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(23160024, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Amorphage\" monsters on the field gain 300 ATK and DEF. Up to twice per turn, if an \"Amorphage\" monster(s) you control is Tributed, draw 1 card.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["amorphage"],
        kind: "monster",
      }, t, g);
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "You can banish this card from your Graveyard; Tribute Pendulum Monsters from your hand or field whose total Levels exactly equal 8, then Ritual Summon 1 \"Amorphactor Pain, the Imagination Dracoverlord\" from your hand.",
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
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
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
}, { name: "Amorphous Persona" });
