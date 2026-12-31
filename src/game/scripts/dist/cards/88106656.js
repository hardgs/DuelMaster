// GENERATED from 88106656.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(88106656, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card was Ritual Summoned by using a monster(s) on the field, it cannot be destroyed by battle, also any battle damage it inflicts to your opponent is doubled.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "attack_declared",
    description: "When a monster declares an attack: You can banish 1 \"Libromancer\" Ritual Monster from your GY; this card gains 200 ATK.",
    condition: (g) => {
      return (g.attack != null);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["libromancer"],
          kind: "monster",
          isRitual: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
    },
  });
}, { name: "Libromancer Fireburst" });
