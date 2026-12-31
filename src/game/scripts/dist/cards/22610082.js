// GENERATED from 22610082.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(22610082, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Shuffle this card into its owner's Deck, OR if this card was put into play by the effect of \"Masked Beast Des Gardius\", this card is treated as an Equip Card. Control of the equipped monster is switched.",
    operation: (g) => {
    },
  });
}, { name: "The Mask of Remnants" });
