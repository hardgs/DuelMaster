// GENERATED from 13955608.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(13955608, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Stronghold the Moving Fortress",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Special Summon this card in Defense Position as an Effect Monster (Machine/EARTH/Level 4/ATK 0/DEF 2000). (This card is also still a Trap.) While you control \"Green Gadget\", \"Red Gadget\", and \"Yellow Gadget\", this card gains 3000 ATK.",
    stat: {
      atk: 3000,
    },
  });
}, { name: "Stronghold the Moving Fortress" });
