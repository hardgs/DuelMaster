// GENERATED from 1801154.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(1801154, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "summoned",
    description: "When a Fusion Monster(s) is destroyed by a card effect and sent to the Graveyard: Its owner targets 1 Fusion Material Monster in their Graveyard that is listed on that Fusion Monster; that player Special Summons that target.",
    operation: (g) => {
    },
  });
}, { name: "Centrifugal Field" });
