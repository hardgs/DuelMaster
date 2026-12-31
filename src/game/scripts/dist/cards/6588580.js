// GENERATED from 6588580.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(6588580, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each FIRE monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            attribute: "FIRE",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card destroys an opponent's monster by battle, inflict 200 damage to your opponent for each \"Genex\" monster in your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Thermal Genex" });
