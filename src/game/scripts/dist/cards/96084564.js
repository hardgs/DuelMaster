// GENERATED from 96084564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(96084564, (c) => {
  c.continuous({
    range: ["monster"],
    description: "(This card is always treated as a \"Sky Striker\" card.)\nA \"Sky Striker Ace\" monster equipped with this card gains 400 ATK.",
    stat: {
      atk: 400,
    },
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "During the Main Phase (Quick Effect): You can target 1 \"Sky Striker Ace\" monster you control; equip this card from your hand or field to it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["sky striker ace"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card on the field is destroyed: You can send 1 \"Sky Striker\" Spell from your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["sky striker"],
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Aileron" });
