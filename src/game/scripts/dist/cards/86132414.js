// GENERATED from 86132414.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(86132414, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can send 3 face-up \"Abyss of the Sacred Beasts\" you control to the GY, including this card, then target 1 face-up monster your opponent controls; change it to face-down Defense Position.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 3,
        filter: {
          names: ["abyss of the sacred beasts"],
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    description: "During your opponent's End Phase, if this card is in your GY: You can place this card on the bottom of the Deck.",
    condition: (g) => {
      return ((g.phase === "end") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Abyss of the Sacred Beasts" });
