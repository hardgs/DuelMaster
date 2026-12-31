// GENERATED from 76925842.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_pay } from '../kit.js';

export default defineCard(76925842, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If this card destroys an opponent's monster by battle: You can banish 1 DARK monster from your Graveyard; draw 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          attribute: "DARK",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each DARK monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            attribute: "DARK",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Darknight Parshath" });
