// GENERATED from 82257671.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82257671, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "The first time each Cyberse monster you control would be destroyed by a card effect each turn, it is not destroyed. You can only use each of the following effects of \"Gatchiri @Ignister\" once per turn.\n● You can target 1 Cyberse Effect Monster you control; negate its effects, and if you do, Special ",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Gatchiri @Ignister" });
