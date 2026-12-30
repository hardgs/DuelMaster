// GENERATED from 96938777.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(96938777, (c) => {
  c.continuous({
    props: ["attack_all"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack all monsters your opponent controls once each.",
  });
  c.continuous({
    props: ["no_battle_damage"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "your opponent takes no battle damage.",
  });
}, { name: "Machine Lord Ur" });
