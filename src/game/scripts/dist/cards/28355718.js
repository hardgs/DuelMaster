// GENERATED from 28355718.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28355718, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack twice during each Battle Phase.",
    props: ["attack_twice"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During your Standby Phase, if this card was destroyed since your last Standby Phase: You can Special Summon 2 \"Double Dude Tokens\" (Warrior-Type/DARK/Level 4/ATK 1000/DEF 1000).",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Double Dude Tokens",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "DARK",
      });
    },
  });
}, { name: "Destiny HERO - Double Dude" });
