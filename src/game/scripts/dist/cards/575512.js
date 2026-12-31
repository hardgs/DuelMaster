// GENERATED from 575512.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(575512, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If a \"PSY-Frame\" monster(s) is Special Summoned to your side of the field (except during the Damage Step), you can: Immediately after this effect resolves, Synchro Summon 1 Synchro Monster, using only \"PSY-Frame\" monsters you control. At the start of the Damage Step, if a \"PSY-Frame\" monster you con",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["psy-frame"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "PSY-Frame Circuit" });
