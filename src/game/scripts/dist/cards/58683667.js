// GENERATED from 58683667.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(58683667, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned in Attack Position: Change it to Defense Position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "This Defense Position card gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Change all face-up monsters on the field to Defense Position.", "Neither player can activate cards or effects in response to the activation of th", "Once per turn, during the End Phase: Each player gains 500 LP for each Defense P"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "defense",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "lock",
          who: "both",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Lethargisaurus" });
