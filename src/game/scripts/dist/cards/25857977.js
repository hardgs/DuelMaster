// GENERATED from 25857977.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(25857977, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target any number of \"Dark Contract\" cards you control; destroy them, and if you do, Special Summon this card from your Pendulum Zone, then you can increase or decrease its Level by the number destroyed.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 99,
          all: true,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["dark contract"],
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn: You can target 1 card on the field; shuffle 1 \"Dark Contract\" car"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "grave",
            filter: {
              names: ["dark contract"],
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "D/D/D Vice King Requiem" });
