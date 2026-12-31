// GENERATED from 25682811.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_self_ok } from '../kit.js';

export default defineCard(25682811, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    description: "When this card is Synchro Summoned, you can select any number of Dragon-Type \"Dragunity\" monsters in your Graveyard, and equip them to this card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each \"Dragunity\" card equipped to this card.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            names: ["dragunity"],
          },
        }, g)));
      },
    },
  });
}, { name: "Dragunity Knight - Barcha" });
