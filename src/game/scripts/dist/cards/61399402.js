// GENERATED from 61399402.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61399402, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "If a monster(s) you control would be destroyed by card effect, you can detach 1 material from this card instead. You can only use each of the following effects of \"Light Dragon @Ignister\" once per turn.\n● You can detach 1 material from this card; destroy face-up monsters your opponent controls, up t",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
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
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
            isLink: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Light Dragon @Ignister" });
