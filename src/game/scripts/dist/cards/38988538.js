// GENERATED from 38988538.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(38988538, (c) => {
  c.ignition({
    range: ["spell", "field"],
    description: "Once, while this card is in your Pendulum Zone, you can negate an activated card effect that targets another \"Dinomist\" card(s) you control, then destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All face-up monsters your opponent controls lose 100 ATK and DEF for each \"Dinomist\" card you control.",
    stat: {
      atk: -100,
      def: -100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["dinomist"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Dinomist Plesios" });
