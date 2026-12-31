// GENERATED from 21351206.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(21351206, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card is an Equip Card, the equipped monster cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is Normal or Special Summoned: You can send 1 \"Noble Arms\" card, or 1 FIRE Warrior monster except \"Infernoble Knight Ogier\", from your Deck to the GY.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card is in your GY: You can target 1 Warrior monster you control; equip this card to that monster you control.",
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
          race: "Warrior",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Infernoble Knight Ogier" });
