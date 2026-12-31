// GENERATED from 93983867.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pick, kit_target } from '../kit.js';

export default defineCard(93983867, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If a face-up \"Performage\" monster(s) you control is destroyed by battle or card effect and sent to the Graveyard: Target 1 monster your opponent controls; take control of it until the End Phase, then Special Summon 1 \"Performage\" monster from your Graveyard to your opponent's field.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let $0;
      await kit_op(g, {
        op: "control",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
      let pick = await kit_pick(g, {
        t: "search",
        who: "me",
        where: "grave",
        filter: {
          names: ["performage"],
          kind: "monster",
        },
        n: {
          min: 1,
          max: 1,
        },
      }, "Choose a monster to Special Summon");
      $0 = pick;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const h = $0[$i3];
        if ((g.freeMonsterZones(g.opponent) > 0)) {
          g.specialSummon(h, {
            player: g.opponent,
            position: "attack",
          });
        }
      }
    },
  });
}, { name: "Trick Box" });
