// GENERATED from 89771220.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89771220, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Ultimate Flagship Ursatron\" from your Extra Deck by banishing 1 \"Ursarctic Big Dipper\" and 1 \"Drytron Fafnir\" from your hand and/or field, although you can banish 1 of them from your Deck instead if \"Ursarctic Polari\" or \"Drytron Alpha Thuban\" is on the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["ultimate flagship ursatron"],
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
}, { name: "Ursarctic Drytron" });
