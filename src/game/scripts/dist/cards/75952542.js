// GENERATED from 75952542.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(75952542, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card is activated: Place 1 \"Vaylantz\" Field Spell from your Deck face-up in your opponent's Field Zone, except \"Vaylantz World - Konig Wissen\". If there are 2 cards in the Field Zones: The turn player can target 1 Effect Monster in the opponent's Main Monster Zone, in the same column as on",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          isEffect: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Vaylantz World - Konig Wissen" });
