// GENERATED from 11755663.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_pay } from '../kit.js';

export default defineCard(11755663, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "During damage calculation, when your \"Dinowrestler\" monster battles a monster with an equal or higher ATK (Quick Effect): You can send this card from your hand to the GY; your battling monster cannot be destroyed by that battle, also end the Battle Phase after the Damage Step.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the End Phase, if this card is in the GY because it was sent there to activate this effect this turn, and your opponent controls more monsters than you do: You can Special Summon this card.",
    condition: (g) => {
      return ((len(g.monsters(g.opponent)) > len(g.monsters(g.player))) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Dinowrestler Martial Anga" });
