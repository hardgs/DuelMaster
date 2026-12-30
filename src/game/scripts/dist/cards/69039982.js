// GENERATED from 69039982.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(69039982, (c) => {
  c.continuous({
    stat: {
      atk: 500,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "any",
            names: ["crusadia"],
          },
        },
      });
    },
    description: "All \"Crusadia\" Link Monsters on the field gain 500 ATK.",
  });
  c.continuous({
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
          },
        },
      });
    },
    description: "this turn (even if this card leaves the field), it can attack all monsters your opponent controls once each, also other monsters you control cannot attack.",
  });
}, { name: "Crusadia Revival" });
