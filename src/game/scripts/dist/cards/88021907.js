// GENERATED from 88021907.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(88021907, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Xyz Summoned: You can detach up to 3 materials from it, then choose that many effects (you cannot choose the same effect twice, and you resolve them in the listed order, skipping any that were not chosen); ● Send 1 random card from your opponent's hand to the GY.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send 1 monster your opponent controls to the GY.", "Send 1 Spell/Trap your opponent controls to the GY."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "opponent",
            where: "spelltrap",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Primathmech Laplacian" });
