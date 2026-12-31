// GENERATED from 48183890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(48183890, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All \"Traptrix\" monsters you control gain 1000 ATK while you have a Normal Trap in your GY.",
    stat: {
      atk: 1000,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["traptrix"],
        kind: "trap",
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target face-up cards your opponent controls, up to the number of Insect and Plant monsters you control; negate their effects (until the end of this turn), then you can apply this effect.",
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
          race: "Insect",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish 1 Normal Trap from your GY, and if you do, destroy 1 of those targeted fa"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              kind: "trap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              faceUp: true,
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
}, { name: "Traptrix Atypus" });
