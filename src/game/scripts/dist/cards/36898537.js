// GENERATED from 36898537.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(36898537, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    description: "If this card is Synchro Summoned: You can activate the appropriate effect(s), depending on the non-Tuner monster(s) used as Synchro Material; ● Normal Monster: This face-up card is unaffected by other card effects this turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Effect Monster: You can target 1 other face-up card on the field; negate that ta", "Pendulum Monster: Your opponent chooses 1 monster they control and gives control"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "cannot_attack",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Metaphys Horus" });
