// GENERATED from 43047672.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(43047672, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card has a \"Raidraptor\" Xyz Monster as Xyz Material, it is unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can detach 1 material from this card; return all your banished \"Raidraptor\" monsters to your GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "Up to twice per turn, when this attacking card destroys a monster by battle: You can banish 1 \"Raidraptor\" Xyz Monster from your GY; this card can attack again in a row.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["raidraptor"],
          kind: "monster",
          isXyz: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Raidraptor - Final Fortress Falcon" });
