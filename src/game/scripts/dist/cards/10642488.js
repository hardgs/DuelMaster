// GENERATED from 10642488.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(10642488, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand or GY, but banish it when it leaves the field.",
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
  c.continuous({
    stat: {
      atk: 1200,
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
            kind: "monster",
            race: "Machine",
            attribute: "LIGHT",
          },
        },
      });
    },
    description: "Other LIGHT Machine monsters you control gain 1200 ATK.",
  });
}, { name: "Vic Viper T301" });
