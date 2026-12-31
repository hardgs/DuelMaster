// GENERATED from 86239173.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(86239173, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack directly the turn it is Special Summoned.",
    props: ["direct_attack"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "fusion_summoned",
    description: "If this card is Fusion Summoned: You can place 1 Field Spell from your Deck or GY face-up in your Field Zone.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 Dinosaur or Dragon monster.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Horned Saurus" });
