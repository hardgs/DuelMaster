// GENERATED from 83152482.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(83152482, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 face-up monster you control; equip 1 monster to it from your hand or Deck with its same original Type or Attribute.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "The equipped monster gains 1000 ATK.",
    stat: {
      atk: 1000,
    },
  });
}, { name: "Union Carrier" });
