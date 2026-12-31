// GENERATED from 89771220.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89771220, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon 1 \"Ultimate Flagship Ursatron\" from your Extra Deck by banishing 1 \"Ursarctic Big Dipper\" and 1 \"Drytron Fafnir\" from your hand and/or field, although you can banish 1 of them from your Deck instead if \"Ursarctic Polari\" or \"Drytron Alpha Thuban\" is on the field. If you would Tribute ",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck", "banished", "hand"],
          filter: {
            names: ["ultimate flagship ursatron", "ursarctic big dipper", "drytron fafnir"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["ursarctic", "drytron"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Ursarctic Drytron" });
