// GENERATED from 37457534.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(37457534, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to an \"Ancient Gear\" monster. It gains 600 ATK.",
    stat: {
      atk: 600,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    mandatory: true,
    description: "When this card is destroyed and sent to the Graveyard: Inflict 600 damage to your opponent.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Ancient Gear Tank" });
