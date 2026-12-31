// GENERATED from 63364266.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(63364266, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each EARTH Warrior-Type Synchro Monster on the field (other than this card).",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Warrior",
            attribute: "EARTH",
            kind: "monster",
            isSynchro: true,
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can Special Summon that monster to your side of the field, but its ATK becomes halved.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Goyo Chaser" });
