// GENERATED from 66092596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(66092596, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can add 1 monster from your Deck to your hand (\"True Draco\", \"True King\", \"Dracoslayer\" Pendulum, or \"Dracoverlord\" Pendulum). If a face-up \"True Draco\" or \"True King\" monster(s) you control is destroyed by battle or card effect and sent to the GY: You can target 1 o",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Draco Awakening" });
