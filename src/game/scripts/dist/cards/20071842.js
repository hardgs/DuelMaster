// GENERATED from 20071842.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(20071842, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Heavy Interlock",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "This card is used to Ritual Summon \"Borreload Riot Dragon\". You must also Tribute monsters from your hand or field, and/or destroy \"Rokket\" monsters from your hand or face-up field, whose total Levels equal 8 or more. The monster Special Summoned by this effect cannot be destroyed by battle with a m",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Heavy Interlock" });
