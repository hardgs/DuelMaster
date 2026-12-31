// GENERATED from 23331400.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23331400, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a Cyberse monster(s) is Normal or Special Summoned to your field while this monster is on the field (except during the Damage Step): You can Special Summon 1 \"Data Token\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Data",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "LIGHT",
      });
    },
  });
}, { name: "Link Streamer" });
