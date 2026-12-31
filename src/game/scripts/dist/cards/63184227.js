// GENERATED from 63184227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63184227, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a monster you control is Tributed (except during the Damage Step): You can Special Summon this card from your hand or GY, but banish it when it leaves the field.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a \"Warrior\", \"Synchron\", or \"Stardust\" Synchro Monster is Synchro Summoned using this card as material: You can Special Summon 1 \"Stardust Token\" (Dragon/LIGHT/Level 1/ATK 0/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Stardust",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "LIGHT",
      });
    },
  });
}, { name: "Stardust Trail" });
