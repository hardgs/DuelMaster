// GENERATED from 36239585.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(36239585, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can change this card to face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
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
  c.ignition({
    range: ["grave"],
    description: "When this card is flipped face-up: You can target 1 \"Ghostrick\" card in your GY; Set that card (but banish it when it leaves the field), then, you can change face-up monsters your opponent controls to face-down Defense Position, up to the number of Set cards you control.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["ghostrick"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Ghostrick Fairy" });
