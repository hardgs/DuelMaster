// GENERATED from 73574678.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(73574678, (c) => {
  c.continuous({
    range: ["monster"],
    description: "It loses 500 ATK until the end of this turn.",
    stat: {
      atk: -500,
    },
  });
}, { name: "Amazoness Blowpiper" });
