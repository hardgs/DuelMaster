// GENERATED from 3739500.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3739500, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can reveal this card in your hand, pay 2000 LP, then banish 1 Ritual Spell from your Deck; apply that card's activation effect that Ritual Summons a monster.",
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can pay 2000 LP; destroy all other cards on the field, then this card gains 2900 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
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
        atk: 2900,
        dur: "end_turn",
      });
    },
  });
}, { name: "Ruler of the End of the World" });
