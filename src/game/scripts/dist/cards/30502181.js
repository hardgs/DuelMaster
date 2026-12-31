// GENERATED from 30502181.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(30502181, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a \"Lightsworn\" monster. It gains 700 ATK.",
    stat: {
      atk: 700,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card is sent from your Deck to the Graveyard: You can target 1 \"Lightsworn\" monster you control; equip this card to that target.",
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
          names: ["lightsworn"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Lightsworn Sabre" });
