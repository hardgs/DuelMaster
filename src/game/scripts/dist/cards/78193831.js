// GENERATED from 78193831.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(78193831, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Gains 500 ATK for each Dragon your opponent has on the field and in the Graveyard.",
    stat: {
      atk: (g, t) => {
        let n = len(g.cards({
          player: "opponent",
          location: ["monster", "grave"],
          filter: (x) => {
            return (x.race === "Dragon");
          },
        }));
        return (500 * n);
      },
    },
  });
}, { name: "Buster Blader" });
