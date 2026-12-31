// GENERATED from 545781.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(545781, (c) => {
  c.ignition({
    range: ["hand"],
    description: "During your opponent's turn, when either player takes battle damage: You can Special Summon this card from your hand, then apply 1 of these effects.",
    condition: (g) => {
      return (!((g.isMyTurn != null && g.isMyTurn !== false)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Gain LP equal to that battle damage.", "Inflict damage to your opponent equal to that battle damage."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "damagePer",
          who: "opponent",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          stat: "atk",
          mult: 1,
        });
      }
    },
  });
}, { name: "Mahaama the Fairy Dragon" });
