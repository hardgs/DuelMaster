// GENERATED from 938717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(938717, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target up to 2 Machine \"Gadget\" monsters you control or in your GY with different names; Special Summon this card from your hand, then equip those targets to this card (regardless of their Type).",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 2,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["gadget"],
          race: "Machine",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Boot-Up Corporal - Command Dynamo" });
